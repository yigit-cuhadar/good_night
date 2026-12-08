import 'package:good_night/core/widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import 'frame.dart';

@widgetbook.UseCase(name: 'Empty', type: GnTextField)
Widget textFieldEmpty(BuildContext context) =>
    frame(const GnTextField(label: 'Email', hint: 'you@example.com'));

class _Typing extends StatefulWidget {
  const _Typing();

  @override
  State<_Typing> createState() => _TypingState();
}

class _TypingState extends State<_Typing> {
  final _controller = TextEditingController(text: 'sam@exam');

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) =>
      GnTextField(label: 'Email', controller: _controller);
}

@widgetbook.UseCase(name: 'Typing', type: GnTextField)
Widget textFieldTyping(BuildContext context) => frame(const _Typing());

@widgetbook.UseCase(name: 'Error', type: GnTextField)
Widget textFieldError(BuildContext context) => frame(
  GnTextField(
    label: 'Email',
    controller: TextEditingController(text: 'sam@'),
    errorText: 'Enter a full email address.',
  ),
);

@widgetbook.UseCase(name: 'Disabled', type: GnTextField)
Widget textFieldDisabled(BuildContext context) => frame(
  GnTextField(
    label: 'Email',
    controller: TextEditingController(text: 'sam@example.com'),
    enabled: false,
    message: 'Linked to Apple.',
  ),
);

@widgetbook.UseCase(name: 'Message, several lines', type: GnTextField)
Widget textFieldLines(BuildContext context) => frame(
  const GnTextField(
    label: 'Message',
    hint: 'Tell us what happened or what you would like…',
    lines: 7,
  ),
);

@widgetbook.UseCase(name: 'Error line', type: GnFieldError)
Widget fieldError(BuildContext context) => frame(
  Column(
    spacing: 14,
    children: [
      const GnFieldError('Wake time must be after bed time'),
      GnFieldError(
        'You already have a night on Tue 8 Dec',
        action: GnButton(
          label: 'Open it',
          kind: GnButtonKind.text,
          small: true,
          onPressed: () {},
        ),
      ),
    ],
  ),
);
