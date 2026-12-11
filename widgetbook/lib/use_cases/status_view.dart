import 'package:material_ui/material_ui.dart';
import 'package:good_night/core/mascot/puff.dart';
import 'package:good_night/core/design/design.dart';
import 'package:good_night/core/widgets/widgets.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

const _art = Puff(state: PuffState.idle, size: 120);

Widget _padded(Widget child) => Padding(
  padding: const EdgeInsets.all(GnSpace.md),
  child: SizedBox(width: 358, child: child),
);

@widgetbook.UseCase(name: 'Empty', type: GnStatusView)
Widget emptyStatus(BuildContext context) => _padded(
  GnStatusView.empty(
    art: _art,
    title: context.knobs.string(label: 'Title', initialValue: 'No nights yet'),
    message: 'Start tonight and the first report is here in the morning.',
    actionLabel: 'Start sleep',
    onAction: () {},
  ),
);

@widgetbook.UseCase(name: 'Error', type: GnStatusView)
Widget errorStatus(BuildContext context) => _padded(
  GnStatusView.error(
    art: _art,
    title: context.knobs.string(label: 'Title', initialValue: 'Could not load'),
    message: 'Check the connection and try again.',
    actionLabel: 'Try again',
    onAction: () {},
  ),
);

@widgetbook.UseCase(name: 'Loading', type: GnStatusView)
Widget loadingStatus(BuildContext context) => _padded(const GnCard.loading());

@widgetbook.UseCase(name: 'Error · no art', type: GnStatusView)
Widget noArtStatus(BuildContext context) => _padded(
  GnStatusView.noArt(
    icon: GnIcons.offline,
    title: 'Sounds need a connection',
    message:
        'GoodNight brings in its night sounds once. Then they play offline.',
    actionLabel: 'Try again',
    onAction: () {},
  ),
);

@widgetbook.UseCase(name: 'Error · no art, could not load', type: GnStatusView)
Widget noArtNotLoadedStatus(BuildContext context) => _padded(
  GnStatusView.noArt(
    icon: GnIcons.info,
    title: 'The sounds could not load',
    message: 'GoodNight tries again by itself in a moment.',
    actionLabel: 'Try again',
    onAction: () {},
  ),
);

@widgetbook.UseCase(name: 'Error · busy', type: GnStatusView)
Widget busyStatus(BuildContext context) => _padded(
  GnStatusView.error(
    art: const Puff(state: PuffState.concerned, size: 120),
    title: 'Down for maintenance',
    message: 'Back by 06:00 UTC.',
    actionLabel: 'Checking',
    onAction: () {},
    busy: true,
  ),
);
