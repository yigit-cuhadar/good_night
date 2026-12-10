import 'package:forge_admin/forge_admin.dart';

/// The Dashboard's night numbers as `nightMetrics`
/// (`functions/src/dashboard/metrics.ts`) adds them to every report: two
/// tiles and the Nights section.
class NightMetrics implements DashboardMetrics {
  const NightMetrics();

  /// Each source a night can be kept with, as `night_kept` names it.
  static const sources = {
    'phone': 'From the phone',
    'health': 'From Health',
    'merged': 'Phone and Health merged',
    'manual': 'Entered by hand',
  };

  @override
  List<DashboardTile> get tiles => const [
    DashboardTile('nightsPerActiveUser', 'Nights kept per active user'),
    DashboardTile.share('nightsWithHealth', 'Nights with Health data'),
  ];

  @override
  List<FactSection> sections(Map<Object?, Object?> report) {
    final nights = _map(report['nights']);
    final bySource = _map(nights['sources']);
    return [
      FactSection('Nights', [
        ('Nights kept', countLabel(_count(nights['nightsKept']))),
        (
          'Per active user',
          _number(nights['nightsPerActiveUser'])?.toStringAsFixed(1) ??
              unknownLabel,
        ),
        for (final MapEntry(key: source, value: label) in sources.entries)
          (label, _sourceLabel(_map(bySource[source]))),
      ]),
    ];
  }

  /// "12 · 40%".
  static String _sourceLabel(Map<Object?, Object?> source) {
    final share = _number(source['share']);
    return '${countLabel(_count(source['nights']))} · '
        '${share == null ? unknownLabel : '${countLabel(share * 100)}%'}';
  }

  static Map<Object?, Object?> _map(Object? value) =>
      value is Map ? value : const {};

  static double? _number(Object? value) =>
      value is num && value.isFinite ? value.toDouble() : null;

  static int? _count(Object? value) =>
      value is num && value.isFinite ? value.round() : null;
}
