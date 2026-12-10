import 'package:forge_admin/forge_admin.dart';

/// A user's activity as `adminListUsers` and `adminGetUser`
/// (`functions/src/users/extras.ts`) pass it: the nights kept in the cloud
/// backup, the last one and its source.
class NightActivity implements UserActivity {
  const NightActivity();

  @override
  String get columnLabel => 'Last night';

  @override
  String columnValue(Map<Object?, Object?> data) =>
      userDateLabel(_date(data['lastNightMillis']));

  @override
  List<(String, String)> facts(Map<Object?, Object?> activity) => [
    ('Last night', columnValue(activity)),
    ('Nights kept', '${(activity['nights'] as num? ?? 0).toInt()}'),
    ('Last night from', _source(activity['lastNightSource'])),
  ];

  @override
  String deletes(String who) =>
      'This deletes $who and all of their data: nights, sounds, settings, '
      'messages and the nights kept for training.';

  static String _source(Object? source) => switch (source) {
    'phone' => 'Phone',
    'health' => 'Health',
    'merged' => 'Phone and Health',
    'manual' => 'Added by hand',
    _ => '—',
  };

  static DateTime? _date(Object? millis) => millis is num
      ? DateTime.fromMillisecondsSinceEpoch(millis.toInt(), isUtc: true)
      : null;
}
