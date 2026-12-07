import 'package:material_ui/material_ui.dart';

import 'stub_step.dart';

class BuildingPlanStep extends StatelessWidget {
  const BuildingPlanStep({super.key});

  @override
  Widget build(BuildContext context) => const StubStep(
    title: 'Putting your plan together',
    action: 'See my plan',
  );
}
