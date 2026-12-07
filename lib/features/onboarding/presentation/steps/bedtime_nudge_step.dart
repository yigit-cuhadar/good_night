import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/design/design.dart';
import '../../../../core/widgets/widgets.dart';
import '../../domain/onboarding_moments.dart';
import '../bedtime_nudge_cubit.dart';
import '../onboarding_cubit.dart';

/// A nudge before bed (Studio › Onboarding · Bedtime nudge): the story of
/// the reminder at its real time, then the ask. Refused at Smart wake,
/// "Notifications are off" shows at once (R8 A), and coming back with
/// them allowed moves on. Refused here, the panel points to Settings.
class BedtimeNudgeStep extends StatelessWidget {
  const BedtimeNudgeStep({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => sl<BedtimeNudgeCubit>()..load(),
    child: const _NudgeView(),
  );
}

class _NudgeView extends StatefulWidget {
  const _NudgeView();

  @override
  State<_NudgeView> createState() => _NudgeViewState();
}

class _NudgeViewState extends State<_NudgeView> {
  late final AppLifecycleListener _lifecycle;
  var _told = false;

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(
      onResume: context.read<BedtimeNudgeCubit>().resumed,
    );
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    super.dispose();
  }

  /// The story is told: the ask slides up, unless it showed at once.
  void _tell() {
    if (context.read<BedtimeNudgeCubit>().state.ask == NudgeAsk.allow) {
      context.read<OnboardingMoments>().play(OnboardingMoment.askPanel);
    }
    setState(() => _told = true);
  }

  @override
  Widget build(BuildContext context) {
    final gn = context.gn;
    return BlocConsumer<BedtimeNudgeCubit, BedtimeNudgeState>(
      listenWhen: (before, now) => !before.done && now.done,
      listener: (context, _) => context.read<OnboardingCubit>().next(),
      builder: (context, state) {
        final plan = state.plan;
        final ask = state.ask;
        if (plan == null || ask == null) return const SizedBox.shrink();
        String clock(int minute) => gnFormatTime(
          TimeOfDay(hour: minute ~/ 60, minute: minute % 60),
          use24h: gnUse24h(context),
        );
        final at = clock(plan.reminderAt);
        final cubit = context.read<BedtimeNudgeCubit>();
        return Stack(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                GnSpace.gutter,
                GnSpace.md,
                GnSpace.gutter,
                GnSpace.md,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  PermissionVignette(
                    PermissionPicture.bedtimeNudge,
                    time: at,
                    refused: ask == NudgeAsk.declined
                        ? 'Bedtime nudge off'
                        : null,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'A nudge before bed',
                    textAlign: TextAlign.center,
                    style: GnType.heading.copyWith(color: gn.ink),
                  ),
                  const SizedBox(height: 12),
                  StoryRows(
                    rows: [
                      StoryRow(
                        icon: GnIcons.bell,
                        title: 'A quiet note at $at',
                        body:
                            '${leadBefore(plan.lead)} before your '
                            '${clock(plan.bedTime)} bed time.',
                      ),
                      const StoryRow(
                        icon: GnIcons.moon,
                        title: 'Only this one',
                        body: 'No news and no offers. Just the nudge you set.',
                      ),
                      const StoryRow(
                        icon: GnIcons.timer,
                        title: 'Yours to change',
                        body: 'Move it or turn it off any time in Settings.',
                      ),
                    ],
                    onTold: _tell,
                  ),
                ],
              ),
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: AskPanel(
                shown: _told || ask != NudgeAsk.allow,
                children: switch (ask) {
                  NudgeAsk.allow => [
                    GnButton(
                      label: 'Allow notifications',
                      fullWidth: true,
                      busy: state.asking,
                      onPressed: cubit.allow,
                    ),
                    Text(
                      '${_system()} asks next.',
                      textAlign: TextAlign.center,
                      style: GnType.bodySm.copyWith(color: gn.inkMuted),
                    ),
                  ],
                  NudgeAsk.declined => [
                    const GnBanner.info(
                      message:
                          'No nudge for now. Turn it on any time in '
                          'Settings › Notifications.',
                    ),
                    GnButton(
                      label: 'Continue',
                      fullWidth: true,
                      onPressed: cubit.notNow,
                    ),
                  ],
                  NudgeAsk.refusedAtAlarm => [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(4, 0, 4, 6),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        spacing: 4,
                        children: [
                          Text(
                            'Notifications are off',
                            style: GnType.title.copyWith(
                              fontSize: 20,
                              height: 26 / 20,
                              color: gn.ink,
                            ),
                          ),
                          Text(
                            'You turned them off at the alarm. Turn them on '
                            'in ${_system()} Settings and the nudge comes at '
                            '$at.',
                            style: GnType.bodySm.copyWith(
                              fontSize: 14,
                              height: 20 / 14,
                              color: gn.inkMuted,
                            ),
                          ),
                        ],
                      ),
                    ),
                    GnButton(
                      label: 'Turn on',
                      fullWidth: true,
                      onPressed: cubit.openSettings,
                    ),
                    Center(
                      child: GnButton(
                        label: 'Not now',
                        kind: GnButtonKind.text,
                        onPressed: cubit.notNow,
                      ),
                    ),
                  ],
                },
              ),
            ),
          ],
        );
      },
    );
  }

  static String _system() =>
      defaultTargetPlatform == TargetPlatform.iOS ? 'iOS' : 'Android';
}

/// How long before the bed the reminder comes, as the story says it:
/// "Half an hour", "An hour", or the minutes.
@visibleForTesting
String leadBefore(Duration lead) => switch (lead.inMinutes) {
  30 => 'Half an hour',
  60 => 'An hour',
  final minutes => '$minutes minutes',
};
