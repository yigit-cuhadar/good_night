import 'package:material_ui/material_ui.dart';

import '../design/design.dart';

/// A card-like row to pick: square mark when many can be picked, round when
/// one, with an optional muted [detail] before the mark (a lead time's
/// clock time), or a muted [subtitle] under the label (the language the
/// phone gives). Picked is an amber border, a soft amber fill and a filled
/// mark. A null [onTap] disables it. A [large] row, onboarding's answers,
/// is 60 high with larger text, icon and mark.
class GnChoice extends StatelessWidget {
  const GnChoice({
    super.key,
    required this.label,
    required this.picked,
    required this.onTap,
    this.multi = false,
    this.icon,
    this.detail,
    this.subtitle,
    this.large = false,
  });

  final String label;
  final String? detail;
  final String? subtitle;
  final bool picked;
  final VoidCallback? onTap;

  /// Many can be picked: the mark is square.
  final bool multi;
  final GnIconData? icon;
  final bool large;

  @override
  Widget build(BuildContext context) {
    final gn = context.gn;
    return Semantics(
      button: true,
      enabled: onTap != null,
      checked: picked,
      inMutuallyExclusiveGroup: !multi,
      label: [label, ?detail, ?subtitle].join(', '),
      excludeSemantics: true,
      onTap: onTap,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Opacity(
          opacity: onTap == null ? .45 : 1,
          child: AnimatedContainer(
            duration: GnMotion.quick,
            constraints: BoxConstraints(minHeight: large ? 60 : 52),
            padding: EdgeInsets.symmetric(
              horizontal: large ? 16 : 14,
              vertical: large ? 10 : 0,
            ),
            decoration: BoxDecoration(
              color: picked
                  ? Color.alphaBlend(
                      gn.accent.withValues(alpha: .1),
                      gn.surface,
                    )
                  : gn.surface,
              borderRadius: BorderRadius.circular(GnRadius.md),
              border: Border.all(
                color: picked ? gn.accent : gn.line,
                width: picked ? 1.5 : 1,
              ),
            ),
            child: Row(
              spacing: 12,
              children: [
                if (icon != null)
                  GnIcon(
                    icon!,
                    size: large ? 24 : 20,
                    color: picked ? gn.accent : gn.inkMuted,
                  ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    spacing: 1,
                    children: [
                      Text(
                        label,
                        style: GnType.body.copyWith(
                          fontSize: large ? 17 : null,
                          height: large ? 23 / 17 : null,
                          color: gn.ink,
                        ),
                      ),
                      if (subtitle != null)
                        Text(
                          subtitle!,
                          style: GnType.bodySm.copyWith(color: gn.inkMuted),
                        ),
                    ],
                  ),
                ),
                if (detail != null)
                  Text(
                    detail!,
                    style: GnType.body.copyWith(
                      fontSize: 14,
                      color: gn.inkMuted,
                    ),
                  ),
                _Mark(picked: picked, multi: multi, large: large),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Mark extends StatelessWidget {
  const _Mark({required this.picked, required this.multi, required this.large});

  final bool picked;
  final bool multi;
  final bool large;

  @override
  Widget build(BuildContext context) {
    final gn = context.gn;
    return AnimatedContainer(
      duration: GnMotion.quick,
      width: large ? 28 : 24,
      height: large ? 28 : 24,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: picked ? gn.accent : null,
        borderRadius: BorderRadius.circular(multi ? 8 : 99),
        border: Border.all(
          color: picked ? gn.accent : gn.lineStrong,
          width: 1.5,
        ),
      ),
      child: picked
          ? GnIcon(GnIcons.check, size: large ? 18 : 16, color: gn.onAccent)
          : null,
    );
  }
}

/// One option of a [GnChoiceList].
class GnChoiceOption<T> {
  const GnChoiceOption({
    required this.value,
    required this.label,
    this.icon,
    this.enabled = true,
  });

  final T value;
  final String label;
  final GnIconData? icon;
  final bool enabled;
}

/// A column of [GnChoice] rows with the selection logic: [GnChoiceList.single]
/// picks one (a picked row stays picked), [GnChoiceList.multi] toggles each.
/// [large] makes them [GnChoice.large].
class GnChoiceList<T> extends StatelessWidget {
  const GnChoiceList.single({
    super.key,
    required this.options,
    required T? value,
    required ValueChanged<T> onChanged,
    this.large = false,
  }) : multi = false,
       _picked = null,
       _single = value,
       _onSingle = onChanged,
       _onMulti = null;

  const GnChoiceList.multi({
    super.key,
    required this.options,
    required Set<T> values,
    required ValueChanged<Set<T>> onChanged,
    this.large = false,
  }) : multi = true,
       _picked = values,
       _single = null,
       _onSingle = null,
       _onMulti = onChanged;

  final List<GnChoiceOption<T>> options;
  final bool multi;
  final bool large;
  final Set<T>? _picked;
  final T? _single;
  final ValueChanged<T>? _onSingle;
  final ValueChanged<Set<T>>? _onMulti;

  bool _isPicked(T value) =>
      multi ? _picked!.contains(value) : _single == value;

  void _tap(T value) {
    if (!multi) {
      if (_single != value) _onSingle!(value);
      return;
    }
    _onMulti!(
      _picked!.contains(value)
          ? (Set<T>.of(_picked)..remove(value))
          : (Set<T>.of(_picked)..add(value)),
    );
  }

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    spacing: large ? 10 : 9,
    children: [
      for (final option in options)
        GnChoice(
          label: option.label,
          icon: option.icon,
          multi: multi,
          large: large,
          picked: _isPicked(option.value),
          onTap: option.enabled ? () => _tap(option.value) : null,
        ),
    ],
  );
}
