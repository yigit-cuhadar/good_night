import 'package:material_ui/material_ui.dart';

import 'stub_step.dart';

class ListeningStep extends StatelessWidget {
  const ListeningStep({super.key});

  @override
  Widget build(BuildContext context) => const StubStep(
    title: "Let's listen to your room",
    action: 'Done listening',
  );
}
