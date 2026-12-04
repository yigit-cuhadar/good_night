import 'package:material_ui/material_ui.dart';

import '../design/design.dart';
import 'gn_tappable.dart';

/// A small pill. [GnChip.status] is amber-soft and not tappable;
/// [GnChip.tag] is outlined while off and amber while on; [GnChip.add] is the
/// outlined one with a plus.
class GnChip extends StatelessWidget {
  const GnChip.status(this.label, {super.key})
    : selected = false,
      onTap = null,
      _kind = _Kind.status;

  const GnChip.tag(
    this.label, {
    super.key,
    required this.selected,
    required this.onTap,
  }) : _kind = _Kind.tag;

  const GnChip.add(this.label, {super.key, required this.onTap})
    : selected = false,
      _kind = _Kind.add;

  final String label;
  final bool selected;
  final VoidCallback? onTap;
  final _Kind _kind;

  @override
  Widget build(BuildContext context) {
    final c = context.gn;
    final on = _kind == _Kind.tag && selected;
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
        padding: EdgeInsets.symmetric(
          vertical: line == null ? 4 : 3,
          horizontal: line == null ? 10 : 9,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (_kind == _Kind.add) ...[
              GnIcon(GnIcons.add, size: 14, color: foreground),
              const SizedBox(width: GnSpace.xs),
            ],
            Text(label, style: GnType.label.copyWith(color: foreground)),
          ],
        ),
      ),
    );
    if (_kind == _Kind.status) return chip;
    return GnTappable(
      onTap: onTap,
      selected: _kind == _Kind.tag ? selected : null,
      child: GnHitArea(child: chip),
    );
  }
}

enum _Kind { status, tag, add }
