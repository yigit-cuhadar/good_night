import 'package:material_ui/material_ui.dart';
import 'package:good_night/core/design/design.dart';
import 'package:good_night/core/widgets/widgets.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

Widget _padded(Widget child) =>
    Padding(padding: const EdgeInsets.all(GnSpace.md), child: child);

Widget _button(
  BuildContext context, {
  GnButtonKind kind = GnButtonKind.primary,
  String label = 'Start sleep',
  bool enabled = true,
  bool busy = false,
  bool small = false,
  bool fullWidth = false,
  GnIconData? icon,
}) => _padded(
  GnButton(
    label: context.knobs.string(label: 'Label', initialValue: label),
    kind: kind,
    busy: busy,
    small: small,
    fullWidth: fullWidth,
    icon: icon,
    onPressed:
        enabled && context.knobs.boolean(label: 'Enabled', initialValue: true)
        ? () {}
        : null,
  ),
);

@widgetbook.UseCase(name: 'Primary', type: GnButton)
Widget primaryButton(BuildContext context) =>
    _button(context, label: 'Start sleep');

@widgetbook.UseCase(name: 'Secondary', type: GnButton)
Widget secondaryButton(BuildContext context) =>
    _button(context, kind: GnButtonKind.secondary, label: 'Not now');

@widgetbook.UseCase(name: 'Text', type: GnButton)
Widget textButton(BuildContext context) =>
    _button(context, kind: GnButtonKind.text, label: 'How we measure');

@widgetbook.UseCase(name: 'Danger', type: GnButton)
Widget dangerButton(BuildContext context) =>
    _button(context, kind: GnButtonKind.danger, label: 'Delete account');

@widgetbook.UseCase(name: 'Text, danger', type: GnButton)
Widget textDangerButton(BuildContext context) =>
    _button(context, kind: GnButtonKind.textDanger, label: 'Delete night');

@widgetbook.UseCase(name: 'Ink, Sign in with Apple', type: GnButton)
Widget inkButton(BuildContext context) => _button(
  context,
  kind: GnButtonKind.ink,
  label: 'Sign in with Apple',
  icon: GnIcons.apple,
);

@widgetbook.UseCase(name: 'Secondary, Continue with Google', type: GnButton)
Widget googleButton(BuildContext context) => _button(
  context,
  kind: GnButtonKind.secondary,
  label: 'Continue with Google',
  icon: GnIcons.google,
);

@widgetbook.UseCase(name: 'Primary, disabled', type: GnButton)
Widget disabledButton(BuildContext context) =>
    _button(context, label: 'Continue', enabled: false);

@widgetbook.UseCase(name: 'Primary, busy', type: GnButton)
Widget busyButton(BuildContext context) =>
    _button(context, label: 'Saving', busy: true);

@widgetbook.UseCase(name: 'Small, with icon', type: GnButton)
Widget smallButtons(BuildContext context) => _padded(
  Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      GnButton(
        label: 'Add tag',
        kind: GnButtonKind.secondary,
        small: true,
        icon: GnIcons.add,
        onPressed: () {},
      ),
      const SizedBox(width: 10),
      GnButton(
        label: 'Play',
        small: true,
        icon: GnIcons.play,
        onPressed: () {},
      ),
    ],
  ),
);

@widgetbook.UseCase(name: 'Full width', type: GnButton)
Widget fullWidthButton(BuildContext context) => SizedBox(
  width: 390,
  child: _button(context, label: 'Start sleep', fullWidth: true),
);
