import 'package:good_night/core/design/design.dart';
import 'package:good_night/core/widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

Widget _padded(Widget child) => Padding(
  padding: const EdgeInsets.all(GnSpace.md),
  child: SizedBox(width: 354, child: child),
);

@widgetbook.UseCase(name: 'Success', type: GnSnackbar)
Widget successSnackbar(BuildContext context) => _padded(
  GnSnackbar(
    message: context.knobs.string(label: 'Message', initialValue: 'Mix saved.'),
    kind: GnSnackbarKind.success,
  ),
);

@widgetbook.UseCase(name: 'Information, two lines', type: GnSnackbar)
Widget infoSnackbar(BuildContext context) => _padded(
  const GnSnackbar(
    message: 'Waiting for approval. GoodNight opens once it is approved.',
    kind: GnSnackbarKind.info,
  ),
);

@widgetbook.UseCase(name: 'Error', type: GnSnackbar)
Widget errorSnackbar(BuildContext context) => _padded(
  GnSnackbar(
    message: 'Your mix could not be saved.',
    kind: GnSnackbarKind.error,
    actionLabel: 'Try again',
    onAction: () {},
  ),
);

@widgetbook.UseCase(name: 'Removal, time left', type: GnSnackbar)
Widget removalSnackbar(BuildContext context) => _padded(
  GnSnackbar(
    message: 'Mix deleted.',
    kind: GnSnackbarKind.removal,
    actionLabel: 'Undo',
    onAction: () {},
    remaining: AlwaysStoppedAnimation(
      context.knobs.double.slider(
        label: 'Time left',
        initialValue: .6,
        min: 0,
        max: 1,
      ),
    ),
  ),
);

@widgetbook.UseCase(name: 'Long action', type: GnSnackbar)
Widget longActionSnackbar(BuildContext context) => _padded(
  GnSnackbar(
    message: 'Der Klang konnte nicht geladen werden.',
    kind: GnSnackbarKind.error,
    actionLabel: 'Erneut versuchen',
    onAction: () {},
  ),
);

@widgetbook.UseCase(name: 'Arabic', type: GnSnackbar)
Widget arabicSnackbar(BuildContext context) => _padded(
  Directionality(
    textDirection: TextDirection.rtl,
    child: GnSnackbar(
      message: 'حُذف المزيج.',
      kind: GnSnackbarKind.removal,
      actionLabel: 'تراجع',
      onAction: () {},
    ),
  ),
);

@widgetbook.UseCase(name: "Shown above a page's controls", type: GnSnackbar)
Widget shownSnackbar(BuildContext context) => Scaffold(
  backgroundColor: Colors.transparent,
  body: Column(
    children: [
      const Spacer(),
      BottomActions(
        children: [
          GnButton(
            label: 'Delete the mix',
            onPressed: () => showGnSnackbar(
              context,
              'Mix deleted.',
              kind: GnSnackbarKind.removal,
              actionLabel: 'Undo',
              onAction: () {},
            ),
          ),
        ],
      ),
    ],
  ),
);
