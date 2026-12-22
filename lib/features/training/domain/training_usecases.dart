import 'dart:async';

import 'package:forge_core/forge_core.dart';

import '../../night/domain/night.dart';
import '../../night/domain/night_repository.dart';
import '../../onboarding/domain/onboarding.dart';
import '../../onboarding/domain/onboarding_repository.dart';
import '../../sounds/domain/night_sounds_lock.dart';
import 'training_entities.dart';
import 'training_manifest.dart';
import 'training_repositories.dart';

/// Keeps a tracked night's sound segments for the training store before
/// anything can delete them: called while the night is kept, before its
/// sounds are (Save clips off deletes their files at once). The segments
/// stay hidden on the phone until uploaded, whatever happens to the night
/// or its clips after (`spec/training-store.md`).
class NightTrainingHold {
  NightTrainingHold(this._queue, this._files, {this._now = DateTime.now});

  final TrainingQueueRepository _queue;
  final TrainingFilesRepository _files;
  final DateTime Function() _now;

  /// Packs the segments of the log at [path] for [day], unless the day's
  /// wait already: the store takes one set per day, so once one went up
  /// only the log is kept, for the manifest. A failure is logged, never the
  /// night's.
  Future<void> hold(DateTime day, String path) async {
    switch (await _queue.get(day)) {
      case Ok(value: TrainingUpload(audio: TrainingAudio.pending)):
        return;
      case Err(:final failure):
        Log.d('training', 'Not held: ${failure.message}');
        return;
      case Ok():
        break;
    }
    if (await _files.take(day, path) case Err(:final failure)) {
      Log.d('training', 'Segments not packed: ${failure.message}');
      await _files.deleteSegments(day);
      return;
    }
    final queued = await _queue.queue(day, audio: true, at: _now().toUtc());
    if (queued case Err(:final failure)) {
      Log.d('training', 'Not queued: ${failure.message}');
    }
    if (queued case Ok(value: true)) return;
    await _files.deleteSegments(day);
  }

  /// Takes back [hold] for a night that was not kept after all.
  Future<void> release(DateTime day) async {
    await _queue.dropAudio(day);
    await _files.deleteSegments(day);
  }

  /// Drops all that waits of the night of [day], which a night of other
  /// sleep replaces: it is not to go up.
  Future<void> drop(DateTime day) async {
    await _queue.dropAudio(day);
    await _files.delete(day);
  }
}

/// Whether onboarding's consent, which covers the training store, was
/// given: the flow is past its step.
bool trainingConsented(Onboarding onboarding) =>
    onboarding.progress.stage != OnboardingStage.steps ||
    onboarding.progress.step.index > OnboardingStep.consent.index;

/// Uploads the queued nights to the training store, once someone is
/// signed in and the consent is given: first it queues every night of the
/// last [days] not queued yet (a wearable's or a manual one has no
/// segments).
/// A night goes up over Wi-Fi, or over cellular once it waited
/// [TrainingUpload.wifiWait]. Its manifest is built again from the night
/// as it is now, and written again while the store lets it
/// ([TrainingUpload.manifestOpen]) when it changed (a label, a wearable's
/// night merged in); a deleted night keeps its last one, or gets one of
/// its log alone. Its segments go
/// once, and their file is deleted. Once a night is done, the next run
/// deletes what the phone held of it, as it does a day held with no night
/// queued (one left by a failure). Runs one at a time; a call during one gets a
/// single run after it. The number of files uploaded.
class UploadTrainingNights implements UseCase<int, NoParams> {
  UploadTrainingNights(
    this._queue,
    this._files,
    this._store,
    this._network,
    this._sounds,
    this._nights,
    this._onboarding,
    this._lock, {
    this._now = DateTime.now,
  });

  static const days = 30;

  final TrainingQueueRepository _queue;
  final TrainingFilesRepository _files;
  final TrainingStoreRepository _store;
  final NetworkRepository _network;
  final TrainingSoundsReader _sounds;
  final NightRepository _nights;
  final OnboardingRepository _onboarding;

  /// Held while a night is kept, so a day packed but not yet queued
  /// ([NightTrainingHold.hold]) is not taken for one left behind.
  final NightSoundsLock _lock;
  final DateTime Function() _now;
  Future<Result<int>>? _running;
  Future<Result<int>>? _next;

  @override
  Future<Result<int>> call([NoParams params = const NoParams()]) {
    final running = _running;
    if (running != null) {
      return _next ??= running.then((_) {
        _next = null;
        return call();
      });
    }
    return _running = _run().whenComplete(() => _running = null);
  }

  /// Ends the run under way, its upload cut short, for an account whose
  /// uploads are held; what was not sent waits.
  Future<void> stop() async {
    _store.cancelUpload();
    await _running;
  }

  Future<Result<int>> _run() async {
    if (!_store.signedIn) return const Ok(0);
    final onboarding = await _onboarding.get();
    if (onboarding case Err(:final failure)) return Err(failure);
    if (!trainingConsented(onboarding.valueOrNull!)) return const Ok(0);
    final now = _now().toUtc();
    if (await _queueNights(now) case Err(:final failure)) return Err(failure);
    if (await _lock.hold(_dropUnqueued) case Err(:final failure)) {
      Log.d('training', 'Leftovers not deleted: ${failure.message}');
    }
    final rows = await _queue.all();
    if (rows case Err(:final failure)) return Err(failure);
    final network = (await _network.kind()).valueOrNull ?? NetworkKind.none;
    var uploaded = 0;
    for (final row in rows.valueOrNull!) {
      if (row.doneAt(now)) {
        // Done since the last run, by time alone.
        await _files.delete(row.day);
        continue;
      }
      final result = await _upload(row, network, now);
      switch (result) {
        case Ok(:final value):
          uploaded += value;
        case Err(failure: NetworkFailure()):
          // Offline after all: the next run tries again.
          return Ok(uploaded);
        case Err(:final failure):
          Log.d('training', '${trainingDay(row.day)}: ${failure.message}');
      }
    }
    return Ok(uploaded);
  }

  Future<Result<void>> _queueNights(DateTime now) async {
    final since = DateTime.utc(now.year, now.month, now.day - days);
    final List<Night> nights;
    try {
      nights = await _nights.watchSince(since).first;
    } on Object catch (error) {
      return Err(UnknownFailure('Nights not read', error));
    }
    for (final night in nights) {
      final queued = await _queue.queue(night.day, audio: false, at: now);
      if (queued case Err(:final failure)) return Err(failure);
    }
    return const Ok(null);
  }

  /// Deletes what the phone holds for days not queued.
  Future<Result<void>> _dropUnqueued() async {
    final held = await _files.days();
    if (held case Err(:final failure)) return Err(failure);
    final rows = await _queue.all();
    if (rows case Err(:final failure)) return Err(failure);
    final queued = {for (final row in rows.valueOrNull!) row.day};
    for (final day in held.valueOrNull!) {
      if (queued.contains(day)) continue;
      if (await _files.delete(day) case Err(:final failure)) {
        return Err(failure);
      }
    }
    return const Ok(null);
  }

  /// The files [row] uploaded.
  Future<Result<int>> _upload(
    TrainingUpload row,
    NetworkKind network,
    DateTime now,
  ) async {
    final day = row.day;
    final manifest = await _manifest(day);
    if (manifest case Err(:final failure)) return Err(failure);
    final built = manifest.valueOrNull;
    if (built == null && row.audio != TrainingAudio.pending) {
      // A night not kept after all: nothing of it goes.
      await _files.delete(day);
      return (await _queue.removeEmpty(day)).map((_) => 0);
    }
    if (!row.mayUploadOver(network, now)) return const Ok(0);
    var uploaded = 0;
    if (built != null &&
        built.hash != row.manifestHash &&
        row.manifestOpenAt(now)) {
      final sent = await _store.uploadManifest(day, built.file);
      switch (sent) {
        case Ok():
          uploaded++;
        case Err(failure: PermissionFailure(:final message)):
          // Closed or refused: writing it again changes nothing.
          Log.d('training', '${trainingDay(day)} manifest refused: $message');
        case Err(:final failure):
          return Err(failure);
      }
      final noted = await _queue.setManifest(
        day,
        built.hash,
        row.manifestUploadedAt ?? now,
      );
      if (noted case Err(:final failure)) return Err(failure);
    }
    if (row.audio == TrainingAudio.pending) {
      final file = await _files.segments(day);
      if (file case Err(:final failure)) return Err(failure);
      final path = file.valueOrNull;
      if (path == null) {
        final noted = await _queue.setAudio(day, TrainingAudio.none);
        return noted.map((_) => uploaded);
      }
      switch (await _store.uploadSegments(day, path)) {
        case Ok():
          uploaded++;
        case Err(failure: PermissionFailure(:final message)):
          // Written once already (its note was lost), or refused: neither
          // changes by trying again.
          Log.d('training', '${trainingDay(day)} segments refused: $message');
        case Err(:final failure):
          return Err(failure);
      }
      final noted = await _queue.setAudio(day, TrainingAudio.uploaded);
      if (noted case Err(:final failure)) return Err(failure);
      if (await _files.deleteSegments(day) case Err(:final failure)) {
        Log.d('training', 'Segments not deleted: ${failure.message}');
      }
    }
    return Ok(uploaded);
  }

  /// The day's manifest, built again from its night when the night is
  /// there; for a deleted night the one last built, or else one of its
  /// held log alone; null when there is none of these.
  Future<Result<TrainingManifestFile?>> _manifest(DateTime day) async {
    final night = await _nights.get(day);
    if (night case Err(:final failure) when failure is! NotFoundFailure) {
      return Err(failure);
    }
    if (night case Err()) {
      final last = await _files.manifest(day);
      if (last case Ok(value: null)) {
        final log = await _files.log(day);
        if (log case Err(:final failure)) return Err(failure);
        if (log.valueOrNull == null) return const Ok(null);
        return _files.writeManifest(
          day,
          trainingManifest(
            day: day,
            night: null,
            vitals: null,
            sounds: const [],
            log: log.valueOrNull,
          ),
        );
      }
      return last;
    }
    final vitals = (await _nights.vitals(day)).valueOrNull;
    final sounds = await _sounds.sounds(day);
    if (sounds case Err(:final failure)) return Err(failure);
    final log = await _files.log(day);
    if (log case Err(:final failure)) return Err(failure);
    return _files.writeManifest(
      day,
      trainingManifest(
        day: day,
        night: night.valueOrNull,
        vitals: vitals,
        sounds: sounds.valueOrNull!,
        log: log.valueOrNull,
      ),
    );
  }
}
