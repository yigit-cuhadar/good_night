import 'package:material_ui/material_ui.dart';
import 'package:good_night/core/design/design.dart';
import 'package:good_night/core/widgets/widgets_a.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

Widget _padded(Widget child) => Padding(
  padding: const EdgeInsets.all(GnSpace.md),
  child: SizedBox(width: 358, child: child),
);

@widgetbook.UseCase(name: 'With action', type: GnSnackbar)
Widget actionSnackbar(BuildContext context) => _padded(
  GnSnackbar(
    message: context.knobs.string(
      label: 'Message',
      initialValue: 'Night deleted',
    ),
    actionLabel: 'Undo',
    onAction: () {},
  ),
);

@widgetbook.UseCase(name: 'Error', type: GnSnackbar)
Widget errorSnackbar(BuildContext context) => _padded(
  GnSnackbar(
    message: 'Could not save. Check the connection.',
    actionLabel: 'Retry',
    onAction: () {},
    error: true,
  ),
);

@widgetbook.UseCase(name: 'Shown from a button', type: GnSnackbar)
Widget shownSnackbar(BuildContext context) => Scaffold(
  backgroundColor: Colors.transparent,
  body: Center(
    child: GnButton(
      label: 'Delete the night',
      onPressed: () => showGnSnackbar(
        context,
        'Night deleted',
        actionLabel: 'Undo',
        onAction: () {},
      ),
    ),
  ),
);
