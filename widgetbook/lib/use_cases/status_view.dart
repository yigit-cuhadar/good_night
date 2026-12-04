import 'package:material_ui/material_ui.dart';
import 'package:good_night/core/design/design.dart';
import 'package:good_night/core/widgets/widgets_a.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

/// Stands in for Puff, which screens put in the art slot.
Widget _art(BuildContext context) => DecoratedBox(
  decoration: BoxDecoration(color: context.gn.surface, shape: BoxShape.circle),
  child: SizedBox.square(
    dimension: 96,
    child: Center(
      child: GnIcon(GnIcons.moon, size: 40, color: context.gn.inkMuted),
    ),
  ),
);

Widget _padded(Widget child) => Padding(
  padding: const EdgeInsets.all(GnSpace.md),
  child: SizedBox(width: 358, child: child),
);

@widgetbook.UseCase(name: 'Empty', type: GnStatusView)
Widget emptyStatus(BuildContext context) => _padded(
  GnStatusView.empty(
    art: _art(context),
    title: context.knobs.string(label: 'Title', initialValue: 'No nights yet'),
    message: 'Start tonight and the first report is here in the morning.',
    actionLabel: 'Start sleep',
    onAction: () {},
  ),
);

@widgetbook.UseCase(name: 'Error', type: GnStatusView)
Widget errorStatus(BuildContext context) => _padded(
  GnStatusView.error(
    art: _art(context),
    title: context.knobs.string(label: 'Title', initialValue: 'Could not load'),
    message: 'Check the connection and try again.',
    actionLabel: 'Try again',
    onAction: () {},
  ),
);

@widgetbook.UseCase(name: 'Loading', type: GnStatusView)
Widget loadingStatus(BuildContext context) => _padded(const GnCard.loading());
