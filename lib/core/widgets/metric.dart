import 'package:material_ui/material_ui.dart';

import '../design/design.dart';

/// A tile with a name, a figure and an optional change against the user's own
/// average: green when [better], red when worse (the caller decides which). A
/// null [value] shows a dash and [missingReason].
class GnMetric extends StatelessWidget {
  const GnMetric({
    super.key,
    required this.label,
    required this.value,
    this.change,
    this.better = true,
    this.missingReason,
  });

  final String label;
  final String? value;

  /// "+24 min"; shown under the figure.
  final String? change;

  /// Whether [change] is for the better.
  final bool better;

  /// Why there is no value, such as "No wearable".
  final String? missingReason;

  @override
  Widget build(BuildContext context) {
    final gn = context.gn;
    final note = value == null ? missingReason : null;
    return Semantics(
      label: [
        label,
        value ?? 'no value',
        if (change != null) '$change, ${better ? 'better' : 'worse'}',
        ?note,
      ].join(', '),
      excludeSemantics: true,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: gn.surface,
          borderRadius: BorderRadius.circular(GnRadius.md),
          border: Border.all(color: gn.line),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          spacing: 2,
          children: [
            Text(
              label,
              style: GnType.label.copyWith(
                fontWeight: FontWeight.w400,
                color: gn.inkMuted,
              ),
            ),
            Text(
              value ?? '–',
              style: GnType.dataLg.copyWith(
                fontSize: 20,
                height: 26 / 20,
                color: gn.ink,
              ),
            ),
            if (value != null && change != null)
              Text(
                change!,
                style: GnType.label.copyWith(
                  color: better ? gn.success : gn.danger,
                ),
              ),
            if (note != null)
              Text(
                note,
                style: GnType.label.copyWith(
                  fontWeight: FontWeight.w400,
                  color: gn.inkMuted,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
