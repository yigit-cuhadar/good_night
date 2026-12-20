import 'dart:async';

import 'package:forge_core/forge_core.dart';

import '../../night/domain/night_repository.dart';
import '../../onboarding/domain/onboarding_usecases.dart';
import '../../profile/domain/profile_usecases.dart';
import '../../sounds/domain/sound_usecases.dart';
import 'backup_repositories.dart';

/// The users whose data this device must not send: an account being
/// deleted. One per app.
class BackupHold {
  final _held = <String>{};

  bool holds(String uid) => _held.contains(uid);

  void hold(String uid) => _held.add(uid);

  void release(String uid) => _held.remove(uid);
}

/// One backup run for [uid]; [pull] reads the cloud first.
typedef BackupRun = ({String uid, bool pull});

/// Keeps the device's nights, synced settings and named mixes and the
/// user's cloud backup in step. Each night goes both ways, the later write
/// winning ([NightEntry.updatedAt]), a tombstone included; a restored night
/// brings its kept clips. A setting or a named mix changed on the device
/// (a mix deleted included) is sent; one changed in the cloud is taken
/// unless the device changed it too.
///
/// The first run for a user who is not the one the device last backed
/// up (a new install, a sign-in to another account, a new guest after
/// signing out) always pulls: the account's settings replace the device's,
/// its profile gives the onboarding answers, and every night and kept clip
/// goes to the new user's backup. Without [BackupRun.pull], a run only
/// sends what changed. Nothing is sent for a held user ([BackupHold]), nor
/// before the user agreed to the health data consent.
/// A run that sent all it had to notes when it ended ([WatchLastBackup]).
///
/// One run at a time: a call during a run makes it go round once more,
/// for the latest user, pulling if any call asked to. Fails with the first
/// failure, after trying every night and setting.
class SyncBackup implements UseCase<void, BackupRun> {
  SyncBackup(
    this._nights,
    this._cloudNights,
    this._settings,
    this._cloudSettings,
    this._mixes,
    this._cloudMixes,
    this._copies,
    this._hold,
    this._deleteNight,
    this._restoreClips,
    this._forgetClips,
    this._storedProfile,
    this._restoreAnswers, {
    this._now = DateTime.now,
  });

  final NightRepository _nights;
  final CloudNightRepository _cloudNights;
  final SyncedSettingsRepository _settings;
  final CloudSettingsRepository _cloudSettings;
  final SyncedMixRepository _mixes;
  final CloudMixRepository _cloudMixes;
  final CloudCopyRepository _copies;
  final BackupHold _hold;
  final DeleteNightAndSounds _deleteNight;
  final RestoreNightClips _restoreClips;
  final ForgetClipBackups _forgetClips;
  final GetStoredProfile _storedProfile;
  final RestoreOnboardingAnswers _restoreAnswers;
  final DateTime Function() _now;

  /// The users known to have agreed; a consent is never withdrawn.
  final _consented = <String>{};
  Future<Result<void>>? _running;
  BackupRun? _next;

  /// Completes once no run is under way.
  Future<void> get idle async {
    for (var running = _running; running != null; running = _running) {
      await running;
    }
  }

  @override
  Future<Result<void>> call(BackupRun params) {
    if (_running case final running?) {
      _next = (uid: params.uid, pull: params.pull || (_next?.pull ?? false));
      return running;
    }
    return _running = _rounds(params).whenComplete(() => _running = null);
  }

  Future<Result<void>> _rounds(BackupRun first) async {
    Result<void> result;
    BackupRun? run = first;
    do {
      _next = null;
      result = await _round(run!);
      run = _next;
    } while (run != null);
    return result;
  }

  Future<Result<void>> _round(BackupRun run) async {
    final uid = run.uid;
    if (_hold.holds(uid)) return const Ok(null);
    final owner = await _copies.owner();
    if (owner case Err(:final failure)) return Err(failure);
    final fresh = owner.valueOrNull != uid;
    if (fresh) {
      if (await _copies.adopt(uid) case Err(:final failure)) {
        return Err(failure);
      }
      if (await _forgetClips() case Err(:final failure)) {
        Log.e('backup', 'clip backups not forgotten: ${failure.message}');
      }
    }
    if (fresh || !_consented.contains(uid)) {
      final stored = await _storedProfile(uid);
      if (stored case Err(:final failure)) return Err(failure);
      final (:consented, :profile) = stored.valueOrNull!;
      if (consented) _consented.add(uid);
      if (fresh && profile != null) {
        if (await _restoreAnswers(profile) case Err(:final failure)) {
          Log.e('backup', 'answers not restored: ${failure.message}');
        }
      }
    }
    final send = _consented.contains(uid);
    final pull = run.pull || fresh;
    final due = <DateTime>{};
    final results = [
      if (pull) await _pullNights(uid, due),
      if (send) await _pushNights(uid, due),
      await _syncSettings(uid, pull: pull, send: send),
      await _syncMixes(uid, pull: pull, send: send),
    ];
    final failed = results.where((r) => !r.isOk).firstOrNull;
    if (failed != null) return failed;
    if (!send || _hold.holds(uid)) return const Ok(null);
    return _copies.backedUp(_now());
  }

  /// Takes each cloud night later than the device's; notes in [due] the
  /// device's nights that are later than the cloud's.
  Future<Result<void>> _pullNights(String uid, Set<DateTime> due) async {
    final remote = await _cloudNights.fetch(uid);
    if (remote case Err(:final failure)) return Err(failure);
    final local = await _nights.entries();
    if (local case Err(:final failure)) return Err(failure);
    final byDay = {for (final e in local.valueOrNull!) e.day: e};
    Failure? first;
    for (final cloud in remote.valueOrNull!) {
      if (_hold.holds(uid)) break;
      final device = byDay[cloud.day];
      if (device != null && !_later(cloud.updatedAt, device.updatedAt)) {
        if (_later(device.updatedAt, cloud.updatedAt)) due.add(device.day);
        continue;
      }
      final taken = await _take(cloud, device);
      if (taken case Err(:final failure)) first ??= failure;
    }
    return first == null ? const Ok(null) : Err(first);
  }

  /// Writes [cloud], later than [device], on the device.
  Future<Result<void>> _take(NightEntry cloud, NightEntry? device) async {
    switch (cloud) {
      case DeletedNight():
        return switch (device) {
          // Deleted here too: nothing to send back.
          DeletedNight() => _copies.agree(device),
          // Its tombstone, newer, goes back to the cloud once.
          LiveNight() => _deleteNight(cloud.day),
          null => const Ok(null),
        };
      case LiveNight(:final night):
        var restored = false;
        final written = await _nights.upsert(night.day, (existing, deletion) {
          final current = existing?.updatedAt ?? deletion?.at;
          // Written on the device since it was read: that one is later.
          if (current != null && !_later(night.updatedAt, current)) {
            return null;
          }
          restored = existing == null;
          return night.onDevice(existing);
        });
        if (written case Err(:final failure)) return Err(failure);
        final kept = written.valueOrNull;
        if (kept == null) return const Ok(null);
        final agreed = await _copies.agree(LiveNight(kept));
        if (agreed case Err(:final failure)) return Err(failure);
        if (!restored || kept.sounds == null) return const Ok(null);
        return _restoreClips(kept.day);
    }
  }

  /// Whether [a] is after [b] to the millisecond, as the cloud keeps
  /// times.
  static bool _later(DateTime a, DateTime b) =>
      a.millisecondsSinceEpoch > b.millisecondsSinceEpoch;

  /// Sends every night the cloud did not agree on, and those in [due].
  Future<Result<void>> _pushNights(String uid, Set<DateTime> due) async {
    final local = await _nights.entries();
    if (local case Err(:final failure)) return Err(failure);
    Failure? first;
    for (final entry in local.valueOrNull!) {
      if (_hold.holds(uid)) break;
      if (!due.contains(entry.day)) {
        final agreed = await _copies.agreed(entry);
        if (agreed case Err(:final failure)) {
          first ??= failure;
          continue;
        }
        if (agreed.valueOrNull!) continue;
      }
      final sent = await _cloudNights.put(uid, entry);
      final done = sent.isOk ? await _copies.agree(entry) : sent;
      if (done case Err(:final failure)) first ??= failure;
    }
    return first == null ? const Ok(null) : Err(first);
  }

  /// With [pull], takes each setting the cloud changed and the device did
  /// not, or that the device never agreed on (the account's replace the
  /// device's); then, with [send], sends each one the device changed.
  Future<Result<void>> _syncSettings(
    String uid, {
    required bool pull,
    required bool send,
  }) async {
    final local = await _settings.read();
    if (local case Err(:final failure)) return Err(failure);
    final copies = await _copies.settings();
    if (copies case Err(:final failure)) return Err(failure);
    final Map<String, String> remote;
    if (pull) {
      final fetched = await _cloudSettings.fetch(uid);
      if (fetched case Err(:final failure)) return Err(failure);
      remote = fetched.valueOrNull!;
    } else {
      remote = const {};
    }
    final device = local.valueOrNull!;
    final agreed = copies.valueOrNull!;
    Failure? first;
    for (final group in {...remote.keys, ...device.keys}) {
      if (_hold.holds(uid)) break;
      final (cloud, mine, copy) = (remote[group], device[group], agreed[group]);
      final Result<void> done;
      if (cloud != null && cloud == mine) {
        done = copy == mine
            ? const Ok(null)
            : await _copies.agreeSetting(group, cloud);
      } else if (cloud != null && (copy == null || mine == copy)) {
        final written = await _settings.write(group, cloud);
        done = written.isOk
            ? await _copies.agreeSetting(group, cloud)
            : written;
      } else if (send && mine != null && mine != copy) {
        final sent = await _cloudSettings.put(uid, group, mine);
        done = sent.isOk ? await _copies.agreeSetting(group, mine) : sent;
      } else {
        done = const Ok(null);
      }
      if (done case Err(:final failure)) first ??= failure;
    }
    return first == null ? const Ok(null) : Err(first);
  }

  /// As [_syncSettings], for the named mixes, a missing one deleted: with
  /// [pull], takes each mix the cloud changed or deleted and the device did
  /// not, or that the device never had; then, with [send], sends each one
  /// the device changed or deleted. Without [pull] the cloud is not read,
  /// so a mix missing there is not taken as deleted; nor is one either side
  /// holds but cannot read, which is left as it is.
  Future<Result<void>> _syncMixes(
    String uid, {
    required bool pull,
    required bool send,
  }) async {
    final local = await _mixes.read();
    if (local case Err(:final failure)) return Err(failure);
    final copies = await _copies.mixes();
    if (copies case Err(:final failure)) return Err(failure);
    MixValues remote = (values: const {}, unreadable: const {});
    if (pull) {
      final fetched = await _cloudMixes.fetch(uid);
      if (fetched case Err(:final failure)) return Err(failure);
      remote = fetched.valueOrNull!;
    }
    final (values: device, unreadable: unreadHere) = local.valueOrNull!;
    final agreed = copies.valueOrNull!;
    final unread = {...unreadHere, ...remote.unreadable};
    Failure? first;
    for (final id in {
      ...remote.values.keys,
      ...device.keys,
      ...agreed.keys,
    }.difference(unread)) {
      if (_hold.holds(uid)) break;
      final (cloud, mine, copy) = (remote.values[id], device[id], agreed[id]);
      final Result<void> done;
      if (pull && cloud == mine) {
        done = copy == mine ? const Ok(null) : await _copies.agreeMix(id, mine);
      } else if (pull && (mine == copy || (copy == null && cloud != null))) {
        final written = cloud == null
            ? await _mixes.delete(id)
            : await _mixes.write(id, cloud);
        done = written.isOk ? await _copies.agreeMix(id, cloud) : written;
      } else if (send && mine != copy) {
        final sent = mine == null
            ? await _cloudMixes.delete(uid, id)
            : await _cloudMixes.put(uid, id, mine);
        done = sent.isOk ? await _copies.agreeMix(id, mine) : sent;
      } else {
        done = const Ok(null);
      }
      if (done case Err(:final failure)) first ??= failure;
    }
    return first == null ? const Ok(null) : Err(first);
  }
}

/// Deletes every night on the device, with its sounds and clips
/// ([DeleteNightAndSounds]); their tombstones then reach the backup, and
/// the clips' backup goes. The account and the settings stay. Fails with
/// the first failure, after trying every night.
class DeleteAllNights implements UseCase<void, NoParams> {
  const DeleteAllNights(this._nights, this._deleteNight);
  final NightRepository _nights;
  final DeleteNightAndSounds _deleteNight;

  @override
  Future<Result<void>> call([NoParams params = const NoParams()]) async {
    final entries = await _nights.entries();
    if (entries case Err(:final failure)) return Err(failure);
    Failure? first;
    for (final entry in entries.valueOrNull!) {
      if (entry is! LiveNight) continue;
      final deleted = await _deleteNight(entry.day);
      if (deleted case Err(:final failure)) first ??= failure;
    }
    return first == null ? const Ok(null) : Err(first);
  }
}

/// Shares every night on the device with its vitals, oldest first
/// ([NightExportRepository]).
class ExportNights implements UseCase<void, NoParams> {
  const ExportNights(this._nights, this._export);
  final NightRepository _nights;
  final NightExportRepository _export;

  @override
  Future<Result<void>> call([NoParams params = const NoParams()]) async {
    final entries = await _nights.entries();
    if (entries case Err(:final failure)) return Err(failure);
    final nights = <ExportedNight>[];
    for (final entry in entries.valueOrNull!) {
      if (entry is! LiveNight) continue;
      final vitals = await _nights.vitals(entry.day);
      if (vitals case Err(:final failure)) return Err(failure);
      nights.add((night: entry.night, vitals: vitals.valueOrNull));
    }
    return _export.share(nights);
  }
}

/// When the last backup run that sent all it had to ended for the device's
/// user; null before the first.
class WatchLastBackup {
  const WatchLastBackup(this._copies);
  final CloudCopyRepository _copies;

  Stream<DateTime?> call() => _copies.watchBackedUp();
}

/// Fires whenever a night, a synced setting or a named mix is written on
/// the device.
class WatchBackupChanges {
  const WatchBackupChanges(this._nights, this._settings, this._mixes);
  final NightRepository _nights;
  final SyncedSettingsRepository _settings;
  final SyncedMixRepository _mixes;

  Stream<void> call() {
    late final StreamController<void> controller;
    final subscriptions = <StreamSubscription<void>>[];
    controller = StreamController<void>(
      onListen: () => subscriptions.addAll([
        for (final changes in [
          _nights.watchChanges(),
          _settings.watchChanges(),
          _mixes.watchChanges(),
        ])
          changes.listen(controller.add, onError: controller.addError),
      ]),
      onCancel: () => Future.wait([for (final s in subscriptions) s.cancel()]),
    );
    return controller.stream;
  }
}
