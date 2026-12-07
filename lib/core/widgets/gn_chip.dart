import 'package:material_ui/material_ui.dart';

import '../design/design.dart';
import 'gn_tappable.dart';

/// A small pill. [GnChip.status] is amber-soft and not tappable, with an
/// optional [icon] before its label; [GnChip.tag] is outlined while off and
/// amber while on; [GnChip.picked] is a tag shown on and not tappable;
/// [GnChip.add] is the outlined one with a plus. A [wide] tag fills its
/// width with the label centred, as the alarm's window chips do in a row of
/// equal chips.
class GnChip extends StatelessWidget {
  const GnChip.status(this.label, {super.key, this.icon})
    : selected = false,
      onTap = null,
      wide = false,
      _kind = _Kind.status;

  const GnChip.picked(this.label, {super.key})
    : selected = true,
      onTap = null,
      wide = false,
      icon = null,
      _kind = _Kind.picked;

  const GnChip.tag(
    this.label, {
    super.key,
    required this.selected,
    required this.onTap,
    this.wide = false,
  }) : icon = null,
       _kind = _Kind.tag;

  const GnChip.add(this.label, {super.key, required this.onTap})
    : selected = false,
      wide = false,
      icon = null,
      _kind = _Kind.add;

  final String label;
  final bool selected;
  final VoidCallback? onTap;
  final bool wide;
  final GnIconData? icon;
  final _Kind _kind;

  @override
  Widget build(BuildContext context) {
    final c = context.gn;
    final on = _kind != _Kind.status && selected;
    final (Color? fill, Color foreground, Color? line) = switch (_kind) {
      _Kind.status => (c.accentSoft, c.onAccentSoft, null),
      _ when on => (c.accent, c.onAccent, c.accent),
      _ => (null, c.ink, c.lineStrong),
    };
    final chip = DecoratedBox(
      decoration: BoxDecoration(
        color: fill,
        border: line == null ? null : Border.all(color: line),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Padding(
        padding: wide
            ? const EdgeInsets.symmetric(vertical: 7)
            : EdgeInsets.symmetric(
                vertical: line == null ? 4 : 3,
                horizontal: line == null ? 10 : 9,
              ),
        child: Row(
          mainAxisSize: wide ? MainAxisSize.max : MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (_kind == _Kind.add ? GnIcons.add : icon case final icon?) ...[
              GnIcon(icon, size: 14, color: foreground),
              const SizedBox(width: GnSpace.xs),
            ],
            Text(
              label,
              style: GnType.label.copyWith(
                color: foreground,
                fontSize: wide ? 13 : null,
                height: wide ? 18 / 13 : null,
              ),
            ),
          ],
        ),
      ),
    );
    if (_kind == _Kind.status || _kind == _Kind.picked) return chip;
    return GnTappable(
      onTap: onTap,
      selected: _kind == _Kind.tag ? selected : null,
      child: GnHitArea(child: chip),
    );
  }
}

enum _Kind { status, tag, picked, add }
