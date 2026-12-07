import 'package:material_ui/material_ui.dart';

import 'stub_step.dart';

class SmartWakeStep extends StatelessWidget {
  const SmartWakeStep({super.key});

  @override
  Widget build(BuildContext context) =>
      const StubStep(title: 'Smart wake', action: 'Set alarm');
}
