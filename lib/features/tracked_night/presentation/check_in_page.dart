import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/design/design.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/mascot/puff.dart';
import '../../../core/widgets/widgets.dart';
import '../../night/domain/night_usecases.dart';
import '../domain/ended_night.dart';
import 'check_in_cubit.dart';
import 'check_in_view.dart';
import 'night_figures.dart';

/// Morning check-in for a stored night, from Tonight or from its report;
/// it starts from the night's own answers.
class CheckInPage extends StatelessWidget {
  const CheckInPage({
    super.key,
    required this.day,
    required this.onDone,
    required this.onBack,
  });

  final DateTime day;
  final ValueChanged<EndedNight> onDone;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    final getNight = sl<GetNight>();
    return Scaffold(
      body: BlocProvider(
        create: (_) => CheckInCubit(
          () async =>
              (await getNight(day))
                  .map((night) => EndedNight(night, saved: true)),
          sl(),
          sl(),
          prefill: true,
        )..start(),
        child: Builder(
          builder: (context) {
            final state = context.watch<CheckInCubit>().state;
            final night = state.ended?.night;
            if (night != null) {
              return CheckInView(
                title: night.title,
                start: night.localStart,
                end: night.localEnd,
                onDone: onDone,
              );
            }
            if (state.status == CheckInStatus.failed) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(GnSpace.lg),
                  child: GnStatusView.error(
                    art: const Puff(state: PuffState.concerned, size: 120),
                    title: context.l10n.trackedNightCheckInOpenFailedTitle,
                    message: context.l10n.trackedNightCheckInOpenFailedMessage,
                    actionLabel: context.l10n.trackedNightBack,
                    onAction: onBack,
                  ),
                ),
              );
            }
            return ColoredBox(color: context.gn.ground);
          },
        ),
      ),
    );
  }
}
