import 'dart:async';

import 'package:forge_auth/forge_auth.dart' show GetCurrentUser;
import 'package:forge_core/forge_core.dart';

import '../../night/domain/night.dart';
import '../../night/domain/night_repository.dart';
import '../../onboarding/domain/onboarding_usecases.dart';
import '../../profile/domain/profile_usecases.dart';
import '../../sounds/domain/sound_usecases.dart';
import '../../tracked_night/domain/replaced_night.dart';
import 'backup_repositories.dart';
import 'night_that_stays.dart';

/// The users whose data this device must not send: an account being
/// deleted. One per app.
class BackupHold {
  final _held = <String>{};

  bool holds(String uid) => _held.contains(uid);

  void hold(String uid) => _held.add(uid);

  void release(String uid) => _held.remove(uid);
}

/// The signed-in user's id for what the device sends beside [SyncBackup];
/// null for a held one ([BackupHold]), as for nobody.
class GetBackupUser {
  const GetBackupUser(this._currentUser, this._hold);
  final GetCurrentUser _currentUser;
  final BackupHold _hold;

  String? call() => switch (_currentUser()?.id) {
    final uid? when !_hold.holds(uid) => uid,
    _ => null,
  };
}

/// One backup run for [uid]; [pull] reads the cloud first.
typedef BackupRun = ({String uid, bool pull});

/// Keeps the device's nights, synced settings and named mixes and the
/// user's cloud backup in step. Each night goes both ways, by
/// [nightThatStays], a tombstone included; a restored night brings its kept
/// clips, and a night of other sleep it takes the day of goes from the
/// device ([DropReplacedNight]). A setting or a named mix changed on the device
/// (a mix deleted included) is sent; one changed in the cloud is taken
/// unless the device changed it too.
///
/// The first run for a user who is not the one the device last backed
/// up (a new install, a sign-in to another account, a new guest after
/// signing out) always pulls: the account's settings replace the device's,
/// its profile gives the onboarding answers, and every night and kept clip
/// goes to the new user's backup. That first pull reads the server, never
/// the device's cache, and stays due until one has taken everything
/// ([CloudCopyRepository.firstPullDue]); a run whose pull failed sends
/// nothing, as it could send over what it did not read. Without
/// [BackupRun.pull], a later run only sends what changed. Another phone may
/// have sent its own night since, so a night goes only once the server's of
/// its day was read in the run and compared, whatever was agreed on before;
/// one kept after that waits for the next run. Nothing is sent for a held
/// user ([BackupHold]), nor before the user agreed to the health data
/// consent, nor over a night the app cannot read ([CloudNights]).
/// A run that sent all it had to notes when it ended ([WatchLastBackup]).
///
/// A deletion counts for the user who was signed in when it was made: for
/// another one ([CloudCopyRepository.othersDeletions]) the day is as if the
/// device had never held it, so their night comes back.
///
/// One run at a time: a call during a run makes it go round once more,
/// for the latest user, pulling if any call asked to; a round for another
/// user than that one ends at once. Fails with the first failure, after
/// trying every night and setting.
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
    this._dropReplaced,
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
  final DropReplacedNight _dropReplaced;
  final RestoreNightClips _restoreClips;
  final ForgetClipBackups _forgetClips;
  final GetStoredProfile _storedProfile;
  final RestoreOnboardingAnswers _restoreAnswers;
  final DateTime Function() _now;

  /// The users known to have agreed; a consent is never withdrawn.
  final _consented = <String>{};
  Future<Result<void>>? _running;
  BackupRun? _next;

  /// The days the owner's backup holds a night the app cannot read, as
  /// last fetched.
  final _unreadable = <DateTime>{};

  /// The user of the round under way, and what completes once a call asks
  /// for another one.
  String? _uid;
  var _userChanged = Completer<void>();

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
      if (params.uid != _uid && !_userChanged.isCompleted) {
        _userChanged.complete();
      }
      return running;
    }
    return _running = _rounds(params).whenComplete(() => _running = null);
  }

  Future<Result<void>> _rounds(BackupRun first) async {
    Result<void> result;
    BackupRun? run = first;
    do {
      _next = null;
      _uid = run!.uid;
      _userChanged = Completer();
      result = await _round(run);
      run = _next;
    } while (run != null);
    return result;
  }

  /// Whether the round for [uid] is to end: held, or the user changed. It
  /// then fails ([_cutShort]): not all was taken or sent.
  bool _stopped(String uid) => _hold.holds(uid) || _userChanged.isCompleted;

  static const _cutShort = Err<void>(AuthFailure('The backup was stopped'));

  /// [write], or a failure once the user changed: Firestore ends a write
  /// only when the server has it, so never once its user is signed out.
  Future<Result<void>> _sent(Future<Result<void>> write) => Future.any([
    write,
    _userChanged.future.then(
      (_) => const Err<void>(AuthFailure('The user changed')),
    ),
  ]);

  Future<Result<void>> _round(BackupRun run) async {
    final uid = run.uid;
    if (_hold.holds(uid)) return const Ok(null);
    final owner = await _copies.owner();
    if (owner case Err(:final failure)) return Err(failure);
    if (owner.valueOrNull != uid) {
      if (await _copies.adopt(uid) case Err(:final failure)) {
        return Err(failure);
      }
      if (await _forgetClips() case Err(:final failure)) {
        Log.e('backup', 'clip backups not forgotten: ${failure.message}');
      }
    }
    final firstDue = await _copies.firstPullDue();
    if (firstDue case Err(:final failure)) return Err(failure);
    final first = firstDue.valueOrNull!;
    if (first || !_consented.contains(uid)) {
      final stored = await _storedProfile(uid);
      if (stored case Err(:final failure)) return Err(failure);
      final (:consented, :profile) = stored.valueOrNull!;
      if (consented) _consented.add(uid);
      if (first && profile != null) {
        if (await _restoreAnswers(profile) case Err(:final failure)) {
          Log.e('backup', 'answers not restored: ${failure.message}');
        }
      }
    }
    final consented = _consented.contains(uid);
    final unsent = consented ? await _unsent() : const Ok<Set<DateTime>>({});
    if (unsent case Err(:final failure)) return Err(failure);
    final compared = <DateTime>{};
    final due = <DateTime>{};
    final pulled = _firstFailure([
      await _compareNights(
        uid,
        unsent.valueOrNull!,
        compared,
        due,
        first: first,
        pull: run.pull || first,
      ),
      if (run.pull || first) ...[
        await _syncSettings(uid, pull: true, fromServer: first),
        await _syncMixes(uid, pull: true, fromServer: first),
      ],
    ]);
    if (!pulled.isOk) return pulled;
    if (first) {
      final done = await _copies.firstPullDone();
      if (done case Err(:final failure)) return Err(failure);
    }
    if (!consented) return const Ok(null);
    final sent = _firstFailure([
      await _pushNights(uid, compared, due),
      await _syncSettings(uid, pull: false),
      await _syncMixes(uid, pull: false),
    ]);
    if (!sent.isOk) return sent;
    return _copies.backedUp(_now());
  }

  static Result<void> _firstFailure(List<Result<void>> results) =>
      results.firstWhere((r) => !r.isOk, orElse: () => const Ok(null));

  /// The device's nights and deletions, and apart from them the [others]'
  /// deletions, which are none of the owner's.
  Future<Result<({List<NightEntry> entries, Set<NightEntry> others})>>
  _onDevice() async {
    final entries = await _nights.entries();
    if (entries case Err(:final failure)) return Err(failure);
    final deleted = await _copies.othersDeletions(entries.valueOrNull!);
    if (deleted case Err(:final failure)) return Err(failure);
    final others = deleted.valueOrNull!;
    return Ok((
      entries: [
        for (final entry in entries.valueOrNull!)
          if (!others.contains(entry)) entry,
      ],
      others: others,
    ));
  }

  /// The days whose night or deletion here the backup does not hold as it
  /// is, as last agreed on.
  Future<Result<Set<DateTime>>> _unsent() async {
    final local = await _onDevice();
    if (local case Err(:final failure)) return Err(failure);
    final days = <DateTime>{};
    for (final entry in local.valueOrNull!.entries) {
      if (_unreadable.contains(entry.day)) continue;
      final agreed = await _copies.agreed(entry);
      if (agreed case Err(:final failure)) return Err(failure);
      if (!agreed.valueOrNull!) days.add(entry.day);
    }
    return Ok(days);
  }

  /// Settles every night of the cloud with [pull], else those of the
  /// [unsent] days, by [_pullNights], so that the server's of each day to
  /// send was read.
  Future<Result<void>> _compareNights(
    String uid,
    Set<DateTime> unsent,
    Set<DateTime> compared,
    Set<DateTime> due, {
    required bool first,
    required bool pull,
  }) async {
    if (!pull) {
      return unsent.isEmpty
          ? const Ok(null)
          : _pullNights(uid, compared, due, days: unsent);
    }
    final fromServer = first || unsent.isNotEmpty;
    final pulled = await _pullNights(
      uid,
      compared,
      due,
      fromServer: fromServer,
    );
    if (fromServer || due.isEmpty || !pulled.isOk) return pulled;
    return _pullNights(uid, compared, due, days: {...due});
  }

  /// Settles each day the cloud holds, or of [days] the server does, by
  /// [nightThatStays]; notes in [compared] the days the device held then,
  /// unless the cache may have answered, and in [due] its nights that stay
  /// as they are.
  Future<Result<void>> _pullNights(
    String uid,
    Set<DateTime> compared,
    Set<DateTime> due, {
    bool fromServer = true,
    Set<DateTime>? days,
  }) async {
    final fetched = days == null
        ? await _cloudNights.fetch(uid, fromServer: fromServer)
        : await _cloudNights.fetchDays(uid, days);
    if (fetched case Err(:final failure)) return Err(failure);
    final remote = fetched.valueOrNull!;
    if (days == null) _unreadable.clear();
    _unreadable.addAll(remote.unreadable);
    final agreed = await _copies.nights();
    if (agreed case Err(:final failure)) return Err(failure);
    final local = await _onDevice();
    if (local case Err(:final failure)) return Err(failure);
    final (:entries, :others) = local.valueOrNull!;
    final byDay = {for (final e in entries) e.day: e};
    if (fromServer) compared.addAll(days ?? byDay.keys);
    due.clear();
    Failure? first;
    for (final cloud in remote.nights) {
      if (_stopped(uid)) return _cutShort;
      final device = byDay[cloud.day];
      var known = agreed.valueOrNull!.contains(cloud.day);
      if (known && device != null) {
        final unchanged = await _copies.agreed(cloud);
        if (unchanged case Err(:final failure)) return Err(failure);
        // What changed here, if anything, is sent, whatever its clock says.
        if (unchanged.valueOrNull!) continue;
        final both = await _copies.bothChanged(device, cloud);
        if (both case Err(:final failure)) return Err(failure);
        known = !both.valueOrNull!;
      }
      final stays = device == null
          ? cloud
          : nightThatStays(device: device, cloud: cloud, agreed: known);
      if (identical(stays, device)) due.add(cloud.day);
      if (stays == null || identical(stays, device)) continue;
      final taken = await _take(stays, cloud, device, others, agreed: known);
      if (taken case Err(:final failure)) first ??= failure;
    }
    return first == null ? const Ok(null) : Err(first);
  }

  /// Writes [stays], what [nightThatStays] made of [device] and [cloud], on
  /// the device, over one of the [others]' deletions too.
  Future<Result<void>> _take(
    NightEntry stays,
    NightEntry cloud,
    NightEntry? device,
    Set<NightEntry> others, {
    required bool agreed,
  }) async {
    switch (stays) {
      case DeletedNight():
        return switch (device) {
          // Deleted here too: nothing to send back.
          DeletedNight() => _copies.agree(device),
          LiveNight(:final night) => switch (await _nights.get(cloud.day)) {
            Err(:final failure) => Err(failure),
            // Another one took the day since it was read.
            Ok(:final value) when value != night => const Ok(null),
            // Its tombstone, newer, goes back to the cloud once.
            Ok() => await _deleteNight(cloud.day),
          },
          null => const Ok(null),
        };
      case LiveNight(:final night):
        var restored = false;
        Night? replaced;
        final written = await _nights.upsert(night.day, (existing, deletion) {
          // Asked again: it may have been written since it was read.
          final current = switch ((existing, deletion)) {
            (final night?, _) => LiveNight(night),
            (_, final deletion?) => DeletedNight(cloud.day, deletion),
            _ => null,
          };
          final stays = current == null || others.contains(current)
              ? cloud
              : nightThatStays(
                  device: current,
                  cloud: cloud,
                  // Read then, only the cloud's had changed.
                  agreed: agreed && current == device,
                );
          if (stays is! LiveNight || identical(stays, current)) return null;
          final taken = stays.night.onDevice(existing);
          final other = existing != null && !existing.overlapsMostly(taken);
          replaced = other ? existing : null;
          restored =
              taken.restored && (other || !(existing?.restored ?? false));
          return taken;
        });
        if (written case Err(:final failure)) return Err(failure);
        final kept = written.valueOrNull;
        if (kept == null) return const Ok(null);
        if (replaced case final night?) await _dropReplaced(night);
        // The cloud's, so a night it does not hold like this is sent.
        if (await _copies.agree(cloud) case Err(:final failure)) {
          return Err(failure);
        }
        if (!restored || kept.sounds == null) return const Ok(null);
        return _restoreClips(kept);
    }
  }

  /// Sends every night the cloud did not agree on, and those in [due], of
  /// the days [compared] with the cloud's.
  Future<Result<void>> _pushNights(
    String uid,
    Set<DateTime> compared,
    Set<DateTime> due,
  ) async {
    final local = await _onDevice();
    if (local case Err(:final failure)) return Err(failure);
    final known = compared.difference(_unreadable);
    Failure? first;
    for (final entry in local.valueOrNull!.entries) {
      if (_stopped(uid)) return _cutShort;
      if (!known.contains(entry.day)) continue;
      if (!due.contains(entry.day)) {
        final agreed = await _copies.agreed(entry);
        if (agreed case Err(:final failure)) {
          first ??= failure;
          continue;
        }
        if (agreed.valueOrNull!) continue;
      }
      final sent = await _sent(_cloudNights.put(uid, entry));
      final done = sent.isOk ? await _copies.agree(entry) : sent;
      if (done case Err(:final failure)) first ??= failure;
    }
    return first == null ? const Ok(null) : Err(first);
  }

  /// With [pull], takes each setting the cloud changed and the device did
  /// not, or that the device never agreed on (the account's replace the
  /// device's); without, sends each one the device changed.
  Future<Result<void>> _syncSettings(
    String uid, {
    required bool pull,
    bool fromServer = false,
  }) async {
    final local = await _settings.read();
    if (local case Err(:final failure)) return Err(failure);
    final copies = await _copies.settings();
    if (copies case Err(:final failure)) return Err(failure);
    final Map<String, String> remote;
    if (pull) {
      final fetched = await _cloudSettings.fetch(uid, fromServer: fromServer);
      if (fetched case Err(:final failure)) return Err(failure);
      remote = fetched.valueOrNull!;
    } else {
      remote = const {};
    }
    final device = local.valueOrNull!;
    final agreed = copies.valueOrNull!;
    Failure? first;
    for (final group in {...remote.keys, ...device.keys}) {
      if (_stopped(uid)) return _cutShort;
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
      } else if (!pull && mine != null && mine != copy) {
        final sent = await _sent(_cloudSettings.put(uid, group, mine));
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
  /// not, or that the device never had; without, sends each one the device
  /// changed or deleted, and does not read the cloud, so a mix missing there
  /// is not taken as deleted; nor is one either side holds but cannot read,
  /// which is left as it is.
  Future<Result<void>> _syncMixes(
    String uid, {
    required bool pull,
    bool fromServer = false,
  }) async {
    final local = await _mixes.read();
    if (local case Err(:final failure)) return Err(failure);
    final copies = await _copies.mixes();
    if (copies case Err(:final failure)) return Err(failure);
    MixValues remote = (values: const {}, unreadable: const {});
    if (pull) {
      final fetched = await _cloudMixes.fetch(uid, fromServer: fromServer);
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
      if (_stopped(uid)) return _cutShort;
      final (cloud, mine, copy) = (remote.values[id], device[id], agreed[id]);
      final Result<void> done;
      if (pull && cloud == mine) {
        done = copy == mine ? const Ok(null) : await _copies.agreeMix(id, mine);
      } else if (pull && (mine == copy || (copy == null && cloud != null))) {
        final written = cloud == null
            ? await _mixes.delete(id)
            : await _mixes.write(id, cloud);
        done = written.isOk ? await _copies.agreeMix(id, cloud) : written;
      } else if (!pull && mine != copy) {
        final sent = await _sent(
          mine == null
              ? _cloudMixes.delete(uid, id)
              : _cloudMixes.put(uid, id, mine),
        );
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
