import 'package:forge_core/forge_core.dart';
import 'package:forge_sleep/forge_sleep.dart';

import '../../alarm/domain/alarm_plan.dart';
import 'reminder_settings.dart';

/// The reminders own the notification ids from [bedtimeReminderBaseId],
/// one per planned evening.
const bedtimeReminderBaseId = 100;

/// Evenings planned ahead.
const bedtimeReminderEvenings = 14;

const _minutesPerDay = 24 * 60;

/// The target bed time, minutes after midnight: the wake target less the
/// smart [window] and the sleep goal, which counts to the window's start.
int targetBedTime(SleepTargets targets, Duration window) =>
    (targets.wakeTime - window.inMinutes - targets.goalMinutes) %
    _minutesPerDay;

/// The reminder's clock time, minutes after midnight, [lead] before
/// [bedTime].
int reminderTime(int bedTime, Duration lead) =>
    (bedTime - lead.inMinutes) % _minutesPerDay;

/// One evening's reminder.
class BedtimeNotice extends Equatable {
  const BedtimeNotice(this.id, this.at, {required this.bed});

  final int id;
  final DateTime at;

  /// The bed time it reminds of.
  final DateTime bed;

  @override
  List<Object?> get props => [id, at, bed];
}

/// The reminders of the next [bedtimeReminderEvenings] evenings still to
/// come after [now], earliest first; none unless notifications are
/// [allowed] and the reminder is on.
///
/// An evening's bed falls on that day from noon on, else on the next day
/// (00:30 after the evening of the 11th is the 12th). The reminder of an
/// evening keeps its id, `bedtimeReminderBaseId + day % 14`, whenever it
/// is planned. With a night running since [nightStartedAt], the reminders
/// before that night could end itself ([longestNight]) are left out:
/// tonight's, once a night is running.
List<BedtimeNotice> planBedtimeReminders({
  required ReminderSettings settings,
  required bool allowed,
  required SleepTargets targets,
  required Duration window,
  required DateTime? nightStartedAt,
  required DateTime now,
}) {
  if (!allowed || !settings.onWhen(allowed: allowed)) return const [];
  final bed = targetBedTime(targets, window);
  final nextDay = bed < _minutesPerDay ~/ 2 ? 1 : 0;
  final nightEnds = nightStartedAt?.add(longestNight);
  final notices = <BedtimeNotice>[];
  var planned = 0;
  // From yesterday's evening, whose bed after midnight may still be ahead.
  for (var day = -1; planned < bedtimeReminderEvenings; day++) {
    final evening = DateTime(now.year, now.month, now.day + day);
    final bedAt = DateTime(
      evening.year,
      evening.month,
      evening.day + nextDay,
      bed ~/ 60,
      bed % 60,
    );
    final at = bedAt.subtract(settings.lead);
    if (!at.isAfter(now)) continue;
    planned++;
    if (nightEnds != null && at.isBefore(nightEnds)) continue;
    notices.add(BedtimeNotice(_id(evening), at, bed: bedAt));
  }
  return notices;
}

int _id(DateTime evening) {
  final day =
      DateTime.utc(
        evening.year,
        evening.month,
        evening.day,
      ).millisecondsSinceEpoch ~/
      Duration.millisecondsPerDay;
  return bedtimeReminderBaseId + day % bedtimeReminderEvenings;
}
