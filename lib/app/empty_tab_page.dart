import 'package:material_ui/material_ui.dart';

import '../core/design/design.dart';
import '../core/mascot/puff.dart';
import '../core/widgets/widgets.dart';

/// A tab whose feature is still to come: its title and its empty state
/// (GoodNight Studio › Journal · empty).
class EmptyTabPage extends StatelessWidget {
  const EmptyTabPage({
    super.key,
    required this.title,
    required this.empty,
    required this.message,
  });

  final String title;
  final String empty;
  final String message;

  @override
  Widget build(BuildContext context) => SafeArea(
    bottom: false,
    child: Column(
      children: [
        GnTopBar(title: title),
        Expanded(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(GnSpace.md),
              child: GnStatusView.empty(
                art: const Puff(state: PuffState.idle, size: 120),
                title: empty,
                message: message,
              ),
            ),
          ),
        ),
      ],
    ),
  );
}
