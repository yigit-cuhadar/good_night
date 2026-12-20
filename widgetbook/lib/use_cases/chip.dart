import 'package:material_ui/material_ui.dart';
import 'package:good_night/core/design/design.dart';
import 'package:good_night/core/scene/theme_scene.dart';
import 'package:good_night/core/widgets/widgets.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

Widget _wrap(List<Widget> chips) => Padding(
  padding: const EdgeInsets.all(GnSpace.md),
  child: Wrap(spacing: GnSpace.sm, runSpacing: GnSpace.sm, children: chips),
);

@widgetbook.UseCase(name: 'Status', type: GnChip)
Widget statusChips(BuildContext context) => _wrap([
  const GnChip.status('Last night 82'),
  const GnChip.status('Estimated'),
  const GnChip.status('Apple Health · Apple Watch', icon: GnIcons.heart),
]);

@widgetbook.UseCase(name: 'Tags, off and on', type: GnChip)
Widget tagChips(BuildContext context) => _wrap([
  GnChip.tag('Coffee', selected: false, onTap: () {}),
  GnChip.tag('Workout', selected: true, onTap: () {}),
  GnChip.tag('Late meal', selected: false, onTap: () {}),
  GnChip.tag('Alcohol', selected: true, onTap: () {}),
]);

@widgetbook.UseCase(name: 'Wide tags in a row', type: GnChip)
Widget wideChips(BuildContext context) => Row(
  spacing: 6,
  children: [
    for (final (label, on) in [
      ('Off', false),
      ('10 min', false),
      ('30 min', true),
      ('45 min', false),
    ])
      Expanded(
        child: GnChip.tag(label, selected: on, onTap: () {}, wide: true),
      ),
  ],
);

@widgetbook.UseCase(name: 'Large tags (onboarding)', type: GnChip)
Widget largeChips(BuildContext context) => Column(
  mainAxisSize: MainAxisSize.min,
  children: [
    _wrap([
      for (final (label, on) in [
        ('Stress', true),
        ('Late screens', false),
        ('Racing thoughts', false),
        ('Caffeine', true),
      ])
        GnChip.tag(label, selected: on, onTap: () {}, large: true),
    ]),
    Padding(
      padding: const EdgeInsets.symmetric(horizontal: GnSpace.md),
      child: Row(
        spacing: 6,
        children: [
          for (final (label, on) in [
            ('Off', false),
            ('10 min', false),
            ('20 min', false),
            ('30 min', true),
            ('45 min', false),
          ])
            Expanded(
              child: GnChip.tag(
                label,
                selected: on,
                onTap: () {},
                wide: true,
                large: true,
              ),
            ),
        ],
      ),
    ),
  ],
);

@widgetbook.UseCase(name: 'Add', type: GnChip)
Widget addChip(BuildContext context) =>
    _wrap([GnChip.add('Add tag', onTap: () {})]);

@widgetbook.UseCase(name: 'Picked tags and a workout', type: GnChip)
Widget pickedChips(BuildContext context) => _wrap(const [
  GnChip.picked('Alcohol'),
  GnChip.picked('Stress'),
  GnChip.status('Workout 18:30', icon: GnIcons.heart),
]);

@widgetbook.UseCase(name: 'Themes and actions over a scene', type: GnChip)
Widget sceneChips(BuildContext context) => SizedBox(
  width: 390,
  height: 160,
  child: Stack(
    fit: StackFit.expand,
    children: [
      const ThemeScene(theme: SceneTheme.rainyCabin),
      _wrap([
        GnChip.tag(
          'Night garden',
          selected: false,
          onScene: true,
          onTap: () {},
        ),
        GnChip.tag('Rainy cabin', selected: true, onScene: true, onTap: () {}),
        GnChip.action(
          '45 min',
          icon: GnIcons.timer,
          onScene: true,
          onTap: () {},
        ),
        GnChip.action(
          'Save mix',
          icon: GnIcons.heart,
          onScene: true,
          onTap: () {},
        ),
      ]),
    ],
  ),
);

@widgetbook.UseCase(
  name: 'Themes · not on the device, one downloading',
  type: GnChip,
)
Widget downloadChips(BuildContext context) => _sceneRow([
  GnChip.tag('Night garden', selected: true, onScene: true, onTap: () {}),
  GnChip.tag(
    'Forest night',
    selected: false,
    onScene: true,
    download: true,
    filling: .45,
    onTap: () {},
  ),
  GnChip.tag(
    'Storm',
    selected: false,
    onScene: true,
    download: true,
    onTap: () {},
  ),
]);

@widgetbook.UseCase(name: 'themes · named mixes first', type: GnChip)
Widget namedMixChips(BuildContext context) => _sceneRow([
  GnChip.tag('Rain and owls', selected: true, onScene: true, onTap: () {}),
  GnChip.tag('Deep sleep', selected: false, onScene: true, onTap: () {}),
  for (final theme in ['Night garden', 'Rainy cabin', 'Still room'])
    GnChip.tag(theme, selected: false, onScene: true, onTap: () {}),
]);

Widget _sceneRow(List<Widget> chips) => SizedBox(
  width: 390,
  height: 120,
  child: Stack(
    fit: StackFit.expand,
    children: [
      const ThemeScene(theme: SceneTheme.rainyCabin),
      _wrap(chips),
    ],
  ),
);

@widgetbook.UseCase(name: 'Equal chips', type: GnChipRow)
Widget chipRow(BuildContext context) => Padding(
  padding: const EdgeInsets.all(GnSpace.md),
  child: SizedBox(
    width: 334,
    child: GnChipRow(
      labels: const ['Off', '10 min', '20 min', '30 min', '45 min'],
      selected: 3,
      onTap: (_) {},
    ),
  ),
);

@widgetbook.UseCase(name: 'A long label', type: GnChipRow)
Widget chipRowLong(BuildContext context) => Padding(
  padding: const EdgeInsets.all(GnSpace.md),
  child: SizedBox(
    width: 334,
    child: GnChipRow(
      labels: const ['Désactivée', '10 min', '20 min', '30 min', '45 min'],
      selected: 3,
      onTap: (_) {},
    ),
  ),
);
