import 'package:material_ui/material_ui.dart';

import 'stub_step.dart';

class ConsentStep extends StatelessWidget {
  const ConsentStep({super.key});

  @override
  Widget build(BuildContext context) =>
      const StubStep(title: 'Your sleep data', action: 'Agree and continue');
}
