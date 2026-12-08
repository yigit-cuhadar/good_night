import 'package:material_ui/material_ui.dart';

import '../design/design.dart';
import 'gn_tappable.dart';

/// A small pill. [GnChip.status] is amber-soft and not tappable, with an
/// optional [icon] before its label (a source, a workout's heart);
/// [GnChip.tag] is outlined while off and amber while on, outlined in
/// white [onScene]; [GnChip.picked] is a tag shown on and not tappable;
/// [GnChip.add] is the outlined one with a plus, [GnChip.action] with
/// another icon (the Sounds page's timer and Save mix), outlined in white
/// [onScene] too. A [wide] tag
/// fills its width with the label centred, as the alarm's window chips do
/// in a row of equal chips. A [large] tag, onboarding's answers, is 44
/// high with body-sized text.
class GnChip extends StatelessWidget {
  const GnChip.status(this.label, {super.key, this.icon})
    : selected = false,
      onTap = null,
      wide = false,
      large = false,
      onScene = false,
      _kind = _Kind.status;

  const GnChip.picked(this.label, {super.key})
    : selected = true,
      onTap = null,
      wide = false,
      large = false,
      icon = null,
      onScene = false,
      _kind = _Kind.picked;

  const GnChip.tag(
    this.label, {
    super.key,
    required this.selected,
    required this.onTap,
    this.wide = false,
    this.large = false,
    this.onScene = false,
  }) : icon = null,
       _kind = _Kind.tag;

  const GnChip.add(this.label, {super.key, required this.onTap})
    : selected = false,
      icon = GnIcons.add,
      wide = false,
      large = false,
      onScene = false,
      _kind = _Kind.add;

  const GnChip.action(
    this.label, {
    super.key,
    required GnIconData this.icon,
    required this.onTap,
    this.onScene = false,
  }) : selected = false,
       wide = false,
       large = false,
       _kind = _Kind.add;

  final String label;
  final GnIconData? icon;
  final bool selected;
  final VoidCallback? onTap;
  final bool wide;
  final bool large;
  final bool onScene;
  final _Kind _kind;

  @override
  Widget build(BuildContext context) {
    final c = context.gn;
    final on = _kind != _Kind.status && selected;
    final (Color? fill, Color foreground, Color? line) = switch (_kind) {
      _Kind.status => (c.accentSoft, c.onAccentSoft, null),
      _ when on => (c.accent, c.onAccent, c.accent),
      _ when onScene => (null, _white, _white.withValues(alpha: .35)),
      _ => (null, c.ink, c.lineStrong),
    };
    final chip = DecoratedBox(
      decoration: BoxDecoration(
        color: fill,
        border: line == null ? null : Border.all(color: line),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Padding(
        padding: switch ((large, wide)) {
          (true, true) => const EdgeInsets.symmetric(vertical: 11),
          (true, false) => const EdgeInsets.symmetric(
            vertical: 11,
            horizontal: 16,
          ),
          (false, true) => const EdgeInsets.symmetric(vertical: 7),
          _ => EdgeInsets.symmetric(
            vertical: line == null ? 4 : 3,
            horizontal: line == null ? 10 : 9,
          ),
        },
        child: Row(
          mainAxisSize: wide ? MainAxisSize.max : MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon case final icon?) ...[
              GnIcon(
                icon,
                size: _kind == _Kind.add ? 14 : 13,
                color: foreground,
              ),
              SizedBox(width: _kind == _Kind.add ? GnSpace.xs : 5),
            ],
            Text(
              label,
              style: GnType.label.copyWith(
                color: foreground,
                fontSize: large
                    ? 16
                    : wide
                    ? 13
                    : null,
                height: large
                    ? 20 / 16
                    : wide
                    ? 18 / 13
                    : null,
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

const _white = Color(0xFFFFFFFF);

enum _Kind { status, tag, picked, add }
