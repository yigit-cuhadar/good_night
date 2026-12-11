import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../design/design.dart';
import '../l10n/l10n.dart';
import 'gn_tappable.dart';

/// The four tabs on the deep ground with a hairline above: Tonight, Journal,
/// Insights, Sounds. The current one is amber, the rest ink-subtle. 84 px,
/// taller where the device's bottom inset is.
class GnTabBar extends StatelessWidget {
  const GnTabBar({super.key, required this.currentIndex, required this.onTap});

  final int currentIndex;
  final ValueChanged<int> onTap;

  static List<(GnIconData, String)> _tabs(AppLocalizations l10n) => [
    (GnIcons.moon, l10n.coreTabTonight),
    (GnIcons.journal, l10n.coreTabJournal),
    (GnIcons.insights, l10n.coreTabInsights),
    (GnIcons.sounds, l10n.coreTabSounds),
  ];

  @override
  Widget build(BuildContext context) {
    final c = context.gn;
    final inset = MediaQuery.viewPaddingOf(context).bottom;
    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 84),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: c.groundDeep,
          border: Border(top: BorderSide(color: c.line)),
        ),
        // Each tab takes taps over its whole quarter of the bar.
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final (i, (icon, label)) in _tabs(context.l10n).indexed)
                Expanded(
                  child: _Tab(
                    icon: icon,
                    label: label,
                    current: i == currentIndex,
                    bottom: math.max(24, inset),
                    onTap: () => onTap(i),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Tab extends StatelessWidget {
  const _Tab({
    required this.icon,
    required this.label,
    required this.current,
    required this.bottom,
    required this.onTap,
  });

  final GnIconData icon;
  final String label;
  final bool current;
  final double bottom;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.gn;
    final color = current ? c.accent : c.inkSubtle;
    return GnTappable(
      onTap: onTap,
      selected: current,
      child: Padding(
        padding: EdgeInsets.fromLTRB(4, 8, 4, bottom),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            GnIcon(icon, size: 24, color: color),
            const SizedBox(height: 3),
            Text(
              label,
              style: GnType.label.copyWith(
                fontSize: 11,
                height: 14 / 11,
                color: color,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
