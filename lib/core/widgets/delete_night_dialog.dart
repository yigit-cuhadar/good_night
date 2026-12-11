import 'package:material_ui/material_ui.dart';

import '../../features/night/domain/night.dart';
import '../l10n/l10n.dart';
import '../mascot/puff.dart';
import 'gn_button.dart';
import 'gn_dialog.dart';
import 'gn_time_format.dart';

/// "23:30 – 06:40" on the phone's clock.
String nightTimes(BuildContext context, Night night) {
  final use24h = gnUse24h(context);
  String at(DateTime time) => gnFormatTime(
    TimeOfDay(hour: time.hour, minute: time.minute),
    use24h: use24h,
  );
  return context.l10n.coreTimeRange(at(night.localStart), at(night.localEnd));
}

/// Asks once before [night] is deleted, wherever it is deleted from; true
/// when the user confirms.
Future<bool> confirmDeleteNight(BuildContext context, Night night) async =>
    await showGnDialog<bool>(
      context,
      art: const Puff(state: PuffState.concerned, size: 72),
      title: context.l10n.coreDeleteNightTitle,
      message: context.l10n.coreDeleteNightMessage(
        gnFormatDay(night.day),
        nightTimes(context, night),
      ),
      actionsBuilder: (dialogContext) => [
        GnButton(
          label: context.l10n.coreDeleteNight,
          kind: GnButtonKind.danger,
          fullWidth: true,
          onPressed: () => Navigator.pop(dialogContext, true),
        ),
        GnButton(
          label: context.l10n.coreKeepIt,
          kind: GnButtonKind.text,
          onPressed: () => Navigator.pop(dialogContext, false),
        ),
      ],
    ) ??
    false;
