import 'package:flutter_test/flutter_test.dart';
import 'package:forge_sleep/forge_sleep.dart';
import 'package:good_night/features/reminder/domain/bedtime_reminder_plan.dart';
import 'package:good_night/features/reminder/domain/reminder_settings.dart';

void main() {
  // Wake 07:00, goal 8 h: with a 30-minute window, bed 22:30.
  const targets = SleepTargets(
    goalMinutes: 8 * 60,
    bedTime: 23 * 60,
    wakeTime: 7 * 60,
  );
  const window = Duration(minutes: 30);
  final now = DateTime(2026, 12, 7, 18);

  List<BedtimeNotice> plan({
    ReminderSettings settings = const ReminderSettings(),
    bool allowed = true,
    SleepTargets targets = targets,
    Duration window = window,
    DateTime? nightStartedAt,
    DateTime? at,
  }) => planBedtimeReminders(
    settings: settings,
    allowed: allowed,
    targets: targets,
    window: window,
    nightStartedAt: nightStartedAt,
    now: at ?? now,
  );

  group('targetBedTime', () {
    test('is the wake target less the window and the goal', () {
      expect(targetBedTime(targets, window), 22 * 60 + 30);
      expect(targetBedTime(targets, const Duration(minutes: 10)), 22 * 60 + 50);
    });

    test('wraps past midnight', () {
      const late = SleepTargets(
        goalMinutes: 7 * 60,
        bedTime: 0,
        wakeTime: 8 * 60,
      );
      expect(targetBedTime(late, const Duration(minutes: 30)), 30);
      expect(targetBedTime(late, const Duration(minutes: 45)), 15);
    });

    test('the reminder time wraps before midnight', () {
      expect(reminderTime(22 * 60 + 30, const Duration(minutes: 30)), 22 * 60);
      expect(reminderTime(15, const Duration(minutes: 60)), 23 * 60 + 15);
    });
  });

  test('on by default: 14 evenings at 22:00, bed 22:30', () {
    final notices = plan();
    expect(notices, hasLength(bedtimeReminderEvenings));
    expect(notices.first.at, DateTime(2026, 12, 7, 22));
    expect(notices.first.bed, DateTime(2026, 12, 7, 22, 30));
    expect(notices.last.at, DateTime(2026, 12, 20, 22));
    for (final (i, notice) in notices.indexed) {
      expect(notice.at, DateTime(2026, 12, 7 + i, 22));
    }
  });

  test('nothing unless notifications are allowed, even when turned on', () {
    expect(plan(allowed: false), isEmpty);
    expect(
      plan(allowed: false, settings: const ReminderSettings(on: true)),
      isEmpty,
    );
  });

  test('nothing when turned off, though notifications are allowed', () {
    expect(plan(settings: const ReminderSettings(on: false)), isEmpty);
  });

  test('only times still ahead: after 22:00 tonight starts tomorrow', () {
    final notices = plan(at: DateTime(2026, 12, 7, 22));
    expect(notices, hasLength(bedtimeReminderEvenings));
    expect(notices.first.at, DateTime(2026, 12, 8, 22));
  });

  test('the lead time moves every reminder', () {
    final notices = plan(
      settings: const ReminderSettings(lead: Duration(minutes: 60)),
    );
    expect(notices.first.at, DateTime(2026, 12, 7, 21, 30));
    expect(notices.first.bed, DateTime(2026, 12, 7, 22, 30));
  });

  test('a wider window moves bed and reminder earlier', () {
    final notices = plan(window: const Duration(minutes: 45));
    expect(notices.first.bed, DateTime(2026, 12, 7, 22, 15));
    expect(notices.first.at, DateTime(2026, 12, 7, 21, 45));
  });

  group('a bed after midnight', () {
    // Wake 08:00, goal 7 h, window 30: bed 00:30.
    const late = SleepTargets(
      goalMinutes: 7 * 60,
      bedTime: 0,
      wakeTime: 8 * 60,
    );

    test("belongs to the evening before, its reminder that evening's", () {
      final notices = plan(
        targets: late,
        settings: const ReminderSettings(lead: Duration(minutes: 60)),
      );
      expect(notices.first.bed, DateTime(2026, 12, 8, 0, 30));
      expect(notices.first.at, DateTime(2026, 12, 7, 23, 30));
    });

    test("yesterday evening's reminder after midnight is still ahead", () {
      final notices = plan(
        targets: late,
        settings: const ReminderSettings(lead: Duration(minutes: 15)),
        at: DateTime(2026, 12, 8, 0, 5),
      );
      expect(notices, hasLength(bedtimeReminderEvenings));
      expect(notices.first.at, DateTime(2026, 12, 8, 0, 15));
      expect(notices.first.bed, DateTime(2026, 12, 8, 0, 30));
      // It is the evening of the 7th's, as planned the evening before.
      final before = plan(
        targets: late,
        settings: const ReminderSettings(lead: Duration(minutes: 15)),
      );
      expect(before.first.id, notices.first.id);
    });
  });

  group('a running night', () {
    test("leaves out tonight's reminder", () {
      final notices = plan(nightStartedAt: DateTime(2026, 12, 7, 17, 30));
      expect(notices, hasLength(bedtimeReminderEvenings - 1));
      expect(notices.first.at, DateTime(2026, 12, 8, 22));
    });

    test("from last night leaves tonight's in place", () {
      final notices = plan(
        at: DateTime(2026, 12, 7, 7),
        nightStartedAt: DateTime(2026, 12, 6, 22, 40),
      );
      expect(notices, hasLength(bedtimeReminderEvenings));
      expect(notices.first.at, DateTime(2026, 12, 7, 22));
    });
  });

  group('ids', () {
    test('lie in the 14 ids from the base, each once', () {
      final ids = plan().map((n) => n.id).toSet();
      expect(ids, hasLength(bedtimeReminderEvenings));
      for (final id in ids) {
        expect(id, inInclusiveRange(bedtimeReminderBaseId, 113));
      }
    });

    test("keep each evening's id from one day to the next", () {
      final today = plan();
      final tomorrow = plan(at: DateTime(2026, 12, 8, 18));
      expect(tomorrow.first.id, today[1].id);
      expect(tomorrow[12].id, today.last.id);
      // The evening that leaves frees its id for the one that comes.
      expect(tomorrow.last.id, today.first.id);
    });

    test('stay with a new lead time, so each evening is replaced', () {
      final before = plan();
      final after = plan(
        settings: const ReminderSettings(lead: Duration(minutes: 45)),
      );
      expect(after.map((n) => n.id), before.map((n) => n.id));
    });
  });

  test('a summer time change keeps the wall-clock time', () {
    // Holds where the test runs; checked in any time zone.
    final notices = plan(at: DateTime(2026, 3, 20, 12));
    for (final notice in notices) {
      expect((notice.at.hour, notice.at.minute), (22, 0));
    }
  });
}
