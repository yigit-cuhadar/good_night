import 'package:material_ui/material_ui.dart';

import '../design/design.dart';
import '../l10n/l10n.dart';
import 'gn_tappable.dart';

/// A quiet line under what cannot notify while notifications are refused:
/// a hairline, the bell, [message] and Turn on at its end (Studio › A9 A,
/// and Settings' bedtime reminder). A null [onTurnOn] ignores taps.
class GnNotificationsOffLine extends StatelessWidget {
  const GnNotificationsOffLine({
    super.key,
    required this.message,
    required this.onTurnOn,
  });

  final String message;
  final VoidCallback? onTurnOn;

  @override
  Widget build(BuildContext context) {
    final c = context.gn;
    final style = GnType.bodySm.copyWith(color: c.inkMuted);
    return DecoratedBox(
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: c.line)),
      ),
      child: Padding(
        padding: const EdgeInsets.only(top: 10),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 8,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 1),
              child: GnIcon(GnIcons.bell, size: 18, color: c.inkSubtle),
            ),
            Expanded(child: Text(message, style: style)),
            GnTappable(
              onTap: onTurnOn,
              child: Text(
                context.l10n.coreTurnOn,
                style: style.copyWith(
                  fontWeight: FontWeight.w800,
                  color: c.accent,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
