import 'package:material_ui/material_ui.dart';

import '../design/design.dart';

/// The small heading over a group of rows.
class GnSectionLabel extends StatelessWidget {
  const GnSectionLabel(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) => Semantics(
    header: true,
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: GnSpace.xs),
      child: Text(
        text,
        style: GnType.bodySm.copyWith(
          fontWeight: FontWeight.w800,
          color: context.gn.inkMuted,
        ),
      ),
    ),
  );
}
