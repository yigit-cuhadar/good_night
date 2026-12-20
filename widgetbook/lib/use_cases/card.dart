import 'package:material_ui/material_ui.dart';
import 'package:good_night/core/scene/night_scene.dart';
import 'package:good_night/core/design/design.dart';
import 'package:good_night/core/widgets/widgets.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

Widget _inCard(BuildContext context) => Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  spacing: 10,
  children: [
    Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text('Tonight', style: GnType.title.copyWith(color: context.gn.ink)),
        const GnChip.status('Last night 82'),
      ],
    ),
    Text(
      'The plain card: a title row, then the page’s own content.',
      style: GnType.bodySm.copyWith(color: context.gn.inkMuted),
    ),
  ],
);

@widgetbook.UseCase(name: 'Plain', type: GnCard)
Widget plainCard(BuildContext context) => Padding(
  padding: const EdgeInsets.all(GnSpace.md),
  child: SizedBox(width: 358, child: GnCard(child: _inCard(context))),
);

@widgetbook.UseCase(name: 'Glass, on the scene', type: GnCard)
Widget glassCard(BuildContext context) => Padding(
  padding: const EdgeInsets.all(GnSpace.md),
  child: ClipRRect(
    borderRadius: BorderRadius.circular(22),
    child: Stack(
      children: [
        const Positioned.fill(child: NightScene(phase: ScenePhase.dusk)),
        Padding(
          padding: const EdgeInsets.all(16),
          child: SizedBox(
            width: 358,
            child: GnCard(
              glass: true,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Sleeping since 23:14',
                    style: GnType.title.copyWith(color: context.gn.ink),
                  ),
                  Text(
                    'Glass: over the scene only, the scene shows through.',
                    style: GnType.bodySm.copyWith(
                      color: const Color(0xFFE6DFFF),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    ),
  ),
);

@widgetbook.UseCase(name: 'Loading', type: GnCard)
Widget loadingCard(BuildContext context) => const Padding(
  padding: EdgeInsets.all(GnSpace.md),
  child: SizedBox(width: 358, child: GnCard.loading()),
);

@widgetbook.UseCase(name: 'Title and note', type: GnCardHead)
Widget cardHead(BuildContext context) => const Padding(
  padding: EdgeInsets.all(GnSpace.md),
  child: SizedBox(
    width: 334,
    child: GnCardHead(
      title: 'Bed, wake and the sun',
      note: 'Daylight 9 h 19 min',
    ),
  ),
);

@widgetbook.UseCase(name: 'A title of two lines', type: GnCardHead)
Widget cardHeadLong(BuildContext context) => const Padding(
  padding: EdgeInsets.all(GnSpace.md),
  child: SizedBox(
    width: 334,
    child: GnCardHead(
      title: 'Läggdags, uppvaknande och solen',
      note: 'Dagsljus 9 h 19 min',
    ),
  ),
);
