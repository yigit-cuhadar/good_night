import '../../health/domain/health_usecases.dart';
import '../../night/domain/night.dart';
import '../../night/domain/night_repository.dart';

/// Which of a day's two entries a sync keeps, [device] or [cloud], or the
/// night made of them; null when they are the same write. The later write
/// stays, to the millisecond as the cloud keeps times, a tombstone
/// included.
///
/// But when the two never [agreed] on the day, the later one is no newer
/// version of the other: a new phone's health import writes nights the
/// account holds already, now. Then the entry of more [_worth] stays, with
/// what the user said of the other ([Night.withSaidOf]); of two worth the
/// same the later, but the cloud's of a wearable's one measurement, which
/// was scored with the targets of its time, and the longer asleep of two
/// the phone measured of other sleep: one is a nap or a mistaken Start. A
/// tombstone that would have kept a health import away ([importOver]) stays
/// over it. The next import merges into the night that stays, as it does on
/// one phone.
///
/// What the cloud does not hold as it stays is written after both, so
/// another phone of the account takes it instead of sending its own again.
NightEntry? nightThatStays({
  required NightEntry device,
  required NightEntry cloud,
  required bool agreed,
}) {
  final apart =
      device.updatedAt.millisecondsSinceEpoch -
      cloud.updatedAt.millisecondsSinceEpoch;
  if (apart == 0) return null;
  final later = apart > 0 ? device : cloud;
  if (agreed) return later;
  final same = sameSleep(_times(device), _times(cloud));
  final mine = _worth(device, sameSleep: same);
  final theirs = _worth(cloud, sameSleep: same);
  final measured = mine == _measuredHere && theirs == _measuredHere;
  if (measured && same) return later;
  final after = later.updatedAt.add(const Duration(milliseconds: 1));
  switch ((device, cloud)) {
    case (LiveNight(night: final here), LiveNight(night: final there))
        when measured:
      // Whole: what was said of the nap says nothing of the night.
      if (there.minutesAsleep >= here.minutesAsleep) return cloud;
    case (LiveNight(night: final here), LiveNight(night: final there)):
      final cloudStays = mine == theirs
          ? identical(later, cloud) ||
                mine != _manual && here.sameMeasurement(there)
          : theirs > mine;
      if (cloudStays) {
        final kept = there.withSaidOf(here, updatedAt: after);
        return identical(kept, there) ? cloud : LiveNight(kept);
      }
      final kept = here.withSaidOf(there, updatedAt: after);
      if (!identical(kept, here)) return LiveNight(kept);
    case (LiveNight(:final night), DeletedNight(:final deletion))
        when mine == _imported &&
            theirs != _otherSleep &&
            importOver(night, null, deletion, night.updatedAt) == null:
      return cloud;
    case (LiveNight(), DeletedNight()) when mine > theirs:
      break;
    case (DeletedNight(), LiveNight()) when theirs > mine:
      return cloud;
    case _:
      return later;
  }
  if (identical(later, device)) return device;
  final night = (device as LiveNight).night;
  return LiveNight(night.withTags(night.tags, updatedAt: after));
}

/// How much of [entry] would be lost with it: what the phone measured or
/// the user edited, a wearable's night the user said something of, a
/// wearable's night, which the health store gives again, and a manual
/// night, which any of them replaces. A tombstone counts as the night it
/// deleted, but one of a night the phone measured only against the
/// [sameSleep]: a deleted nap says nothing of its day's night.
int _worth(NightEntry entry, {required bool sameSleep}) => switch (entry) {
  LiveNight(:final night) when night.edited || _phone(night.source) =>
    _measuredHere,
  LiveNight(:final night) when night.source == NightSource.manual => _manual,
  LiveNight(:final night) when night.mood != null || night.tags.isNotEmpty =>
    _saidOf,
  LiveNight() => _imported,
  DeletedNight(:final deletion) when _phone(deletion.source) =>
    sameSleep ? _measuredHere : _otherSleep,
  DeletedNight(:final deletion) when deletion.source == NightSource.manual =>
    _manual,
  DeletedNight() => _imported,
};

(DateTime, DateTime) _times(NightEntry entry) => switch (entry) {
  LiveNight(:final night) => (night.start, night.end),
  DeletedNight(:final deletion) => (deletion.start, deletion.end),
};

bool _phone(NightSource source) =>
    source == NightSource.phone || source == NightSource.merged;

const _otherSleep = -1;
const _manual = 0;
const _imported = 1;
const _saidOf = 2;
const _measuredHere = 3;
