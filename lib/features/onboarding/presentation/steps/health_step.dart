import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

import 'stub_step.dart';

class HealthStep extends StatelessWidget {
  const HealthStep({super.key});

  @override
  Widget build(BuildContext context) => StubStep(
    title: defaultTargetPlatform == TargetPlatform.iOS
        ? 'Apple Health'
        : 'Health Connect',
  );
}
