import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_health/forge_health.dart' show SleepVitals;
import 'package:forge_review/forge_review.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/router.dart';
import '../../../core/design/design.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/mascot/puff.dart';
import '../../../core/scene/night_scene.dart';
import '../../../core/scene/replay_sky.dart';
import '../../../core/widgets/delete_night_dialog.dart';
import '../../../core/widgets/widgets.dart';
import '../../night/domain/night.dart';
import '../../night/domain/night_tag.dart';
import '../../onboarding/domain/onboarding.dart';
import '../../onboarding/presentation/onboarding_gate.dart';
import '../../review/presentation/review_prompt.dart';
import '../../sounds/domain/sound_event.dart';
import '../../sounds/presentation/sound_figures.dart';
import '../../sounds/presentation/sound_questions_card.dart';
import '../../sounds/presentation/sound_questions_cubit.dart';
import '../../sounds/presentation/sounds_card.dart';
import '../../sounds/presentation/sounds_card_cubit.dart';
import '../../sun/presentation/sun_cubit.dart';
import '../domain/ended_night.dart';
import 'night_figures.dart';
import 'night_report_cubit.dart';
import 'night_tags.dart';

/// Night report: the score and Puff on the dawn scene, where the night came
/// from, its stages, sounds and metrics (or only its times and sounds), and
/// the check-in, and Delete night. Its first opening replays the night,
/// then may ask for a review (`spec/review-prompt.md`).
/// [ended] carries a night that was not kept.
class NightReportPage extends StatelessWidget {
  const NightReportPage({super.key, required this.day, this.ended});

  final DateTime day;
  final EndedNight? ended;

  /// In the store, so it can be checked in again and deleted.
  bool get _kept => ended?.saved ?? true;

  @override
  Widget build(BuildContext context) => MultiBlocProvider(
    providers: [
      BlocProvider(
        create: (_) => NightReportCubit(
          day,
          ended,
          sl(),
          sl(),
          sl(),
          sl(),
          sl(),
          sl(),
          sl(),
          sl(),
          sl(),
        )..start(),
      ),
      BlocProvider(create: (_) => sl<ReviewPromptCubit>()),
      if (_kept)
        BlocProvider(create: (_) => SoundsCardCubit(day, sl())..start()),
      if (_kept)
        BlocProvider(
          create: (_) =>
              SoundQuestionsCubit(day, sl(), sl(), sl(), sl(), sl(), sl())
                ..start(),
        ),
    ],
    child: MultiBlocListener(
      listeners: [
        BlocListener<NightReportCubit, NightReportState>(
          listenWhen: (before, now) =>
              now.status == NightReportStatus.deleted &&
              before.status != NightReportStatus.deleted,
          listener: (context, _) => _back(context),
        ),
        BlocListener<NightReportCubit, NightReportState>(
          listenWhen: (before, now) => now.failedDeletes > before.failedDeletes,
          listener: (context, _) => showGnSnackbar(
            context,
            context.l10n.trackedNightDeleteFailed,
            error: true,
          ),
        ),
        if (_kept)
          BlocListener<SoundQuestionsCubit, SoundQuestionsState>(
            listenWhen: (before, now) =>
                now.failedAnswers > before.failedAnswers,
            listener: (context, _) => showGnSnackbar(
              context,
              context.l10n.trackedNightAnswerSaveFailed,
              error: true,
            ),
          ),
        BlocListener<NightReportCubit, NightReportState>(
          listenWhen: (before, now) =>
              before.reviewMoment == null && now.reviewMoment != null,
          listener: (context, state) {
            final moment = state.reviewMoment!;
            unawaited(
              context.read<ReviewPromptCubit>().moment(
                id: moment.id,
                highlight: moment.highlight,
                // Never before onboarding is done: a night that ran at
                // launch opens its report before.
                canAsk:
                    sl<OnboardingGate>().value == OnboardingStage.done &&
                    reviewCanAsk(context),
              ),
            );
          },
        ),
        BlocListener<NightReportCubit, NightReportState>(
          listenWhen: (before, now) =>
              now.failedTagSaves > before.failedTagSaves,
          listener: (context, _) => showGnSnackbar(
            context,
            context.l10n.trackedNightTagsSaveFailed,
            error: true,
          ),
        ),
      ],
      child: ReviewPromptListener(
        child: Scaffold(
          body: Builder(
            builder: (context) {
              final state = context.watch<NightReportCubit>().state;
              return switch (state) {
                NightReportState(
                  status: NightReportStatus.ready ||
                      NightReportStatus.deleting ||
                      NightReportStatus.deleted,
                  night: final night?,
                ) =>
                  _Report(
                    night: night,
                    kept: _kept,
                    replay: state.replay,
                    vitals: state.vitals,
                    deletable: state.status == NightReportStatus.ready,
                    tagOrder: state.tagOrder,
                    workouts: state.eveningWorkouts,
                  ),
                NightReportState(status: NightReportStatus.missing) => Center(
                  child: Padding(
                    padding: const EdgeInsets.all(GnSpace.lg),
                    child: GnStatusView.empty(
                      art: const Puff(state: PuffState.concerned, size: 120),
                      title: context.l10n.trackedNightGoneTitle,
                      message: context.l10n.trackedNightGoneMessage,
                      actionLabel: context.l10n.trackedNightBack,
                      onAction: () => _back(context),
                    ),
                  ),
                ),
                _ => ColoredBox(color: context.gn.ground),
              };
            },
          ),
        ),
      ),
    ),
  );
}

/// Back where the report came from, or home after the end of a night.
void _back(BuildContext context) =>
    context.canPop() ? context.pop() : context.go(Routes.home);

class _Report extends StatefulWidget {
  const _Report({
    required this.night,
    required this.kept,
    required this.replay,
    required this.vitals,
    required this.deletable,
    required this.tagOrder,
    required this.workouts,
  });

  final Night night;
  final SleepVitals vitals;
  final List<NightTag> tagOrder;

  /// When the health store's workouts of the evening began, local.
  final List<DateTime> workouts;

  /// In the store, so it can be checked in again and deleted.
  final bool kept;
  final bool replay;

  /// No delete is under way.
  final bool deletable;

  @override
  State<_Report> createState() => _ReportState();
}

class _ReportState extends State<_Report> {
  final _ring = GlobalKey();
  final _chart = GlobalKey();

  @override
  Widget build(BuildContext context) {
    final night = widget.night;
    final report = _content(context, night);
    if (!widget.replay) return report;
    final events = widget.kept
        ? context.watch<SoundsCardCubit>().state ?? const <SoundEvent>[]
        : const <SoundEvent>[];
    return ReplaySky(
      title: night.title,
      bed: night.localStart,
      wake: night.localEnd,
      moon: SceneMoon.of(
        context.watch<SunCubit>().state.moonAt(
          night.start.add(night.end.difference(night.start) ~/ 2),
        ),
      ),
      segments: night.hasStages ? night.segments : const [],
      sounds: [
        for (final event in events)
          ReplaySound(
            soundOf(event.kind),
            event.at.difference(night.start),
            event.length,
          ),
      ],
      score: night.scored ? night.score.total : null,
      ringKey: _ring,
      chartKey: _chart,
      onDone: context.read<NightReportCubit>().replayed,
      child: report,
    );
  }

  Future<void> _editTags(BuildContext context, Night night) async {
    final cubit = context.read<NightReportCubit>();
    final tags = await showTagsSheet(
      context,
      title: night.title,
      order: widget.tagOrder,
      tags: night.tags,
      workouts: widget.workouts,
    );
    if (tags != null) await cubit.setTags(tags);
  }

  Future<void> _delete(BuildContext context, Night night) async {
    final cubit = context.read<NightReportCubit>();
    if (await confirmDeleteNight(context, night)) await cubit.delete();
  }

  Widget _content(BuildContext context, Night night) {
    final c = context.gn;
    final l10n = context.l10n;
    final stopped = formatClock(context, night.localEnd);
    final inBed = gnFormatDuration(night.end.difference(night.start));
    final mood = night.mood;
    return ColoredBox(
      color: c.ground,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SceneHeader.page(
              phase: ScenePhase.dawn,
              title: night.title,
              onBack: () => _back(context),
              ring: KeyedSubtree(
                key: _ring,
                child: night.ring(GnScoreRingSize.scene),
              ),
              puff: night.puff,
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(
                GnSpace.gutter,
                GnSpace.md,
                GnSpace.gutter,
                GnSpace.lg + MediaQuery.paddingOf(context).bottom,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: 12,
                children: [
                  GnSourceNote(
                    icon: GnIcons.info,
                    text: night.interrupted
                        ? l10n.trackedNightStoppedPartial(stopped)
                        : night.sourceNote,
                    link: night.interrupted
                        ? l10n.trackedNightWhy
                        : night.fromWearable
                        ? l10n.trackedNightSources
                        : l10n.trackedNightHowWeMeasure,
                    onLink: () => night.fromWearable
                        ? showNightSources(context, night)
                        : showHowWeMeasure(context),
                    interrupted: night.interrupted,
                  ),
                  if (night.interrupted)
                    GnBanner.info(
                      message: l10n.trackedNightInterruptedBanner(stopped),
                    )
                  else if (night.lowSignal)
                    GnBanner(
                      icon: GnIcons.movement,
                      title: l10n.trackedNightNoMovementTitle,
                      message: l10n.trackedNightNoMovementMessage,
                    ),
                  if (night.hasStages) ...[
                    GnCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        spacing: 10,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  l10n.trackedNightStages,
                                  style: GnType.title.copyWith(color: c.ink),
                                ),
                              ),
                              Text(
                                night.interrupted
                                    ? l10n.trackedNightMeasuredSpan(
                                        formatClock(context, night.localStart),
                                        stopped,
                                      )
                                    : l10n.trackedNightInBed(inBed),
                                style: GnType.bodySm.copyWith(
                                  color: c.inkMuted,
                                ),
                              ),
                            ],
                          ),
                          KeyedSubtree(
                            key: _chart,
                            child: GnStageChart(
                              segments: night.segments,
                              start: clockOf(night.localStart),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SoundsCard(night: night, kept: widget.kept),
                    if (widget.kept) SoundQuestionsCard(night: night),
                    _Metrics(
                      night: night,
                      stopped: stopped,
                      vitals: widget.vitals,
                    ),
                  ] else ...[
                    GnCard(
                      child: GnNightTimes(
                        bed: clockOf(night.localStart),
                        wake: clockOf(night.localEnd),
                        wakeNote: l10n.trackedNightInBed(inBed),
                      ),
                    ),
                    SoundsCard(night: night, kept: widget.kept),
                    if (widget.kept) SoundQuestionsCard(night: night),
                  ],
                  NightTagsCard(
                    order: widget.tagOrder,
                    tags: night.tags,
                    workouts: widget.workouts,
                    onEdit: widget.kept && widget.deletable
                        ? () => _editTags(context, night)
                        : null,
                  ),
                  if (mood != null)
                    GnListCard(
                      children: [
                        GnListRow(
                          leading: Puff(
                            state: MoodSlider.puffs[mood - 1],
                            size: 40,
                          ),
                          title: _felt(l10n, mood),
                          subtitle: night.note,
                          onTap: widget.kept
                              ? () => context.push(
                                  Routes.checkIn(night.day, fromReport: true),
                                )
                              : null,
                        ),
                      ],
                    ),
                  if (widget.kept)
                    Center(
                      child: GnButton(
                        label: l10n.trackedNightDeleteNight,
                        kind: GnButtonKind.textDanger,
                        onPressed: widget.deletable
                            ? () => _delete(context, night)
                            : null,
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// "You felt okay", for the check-in's [mood] of 1 to 5.
  static String _felt(AppLocalizations l10n, int mood) => switch (mood) {
    1 => l10n.trackedNightFeltAwful,
    2 => l10n.trackedNightFeltPoor,
    3 => l10n.trackedNightFeltOkay,
    4 => l10n.trackedNightFeltGood,
    _ => l10n.trackedNightFeltGreat,
  };
}

/// Time asleep, time to fall asleep, efficiency and awakenings, then a
/// wearable's lowest heart rate and heart rate variability, two by two.
class _Metrics extends StatelessWidget {
  const _Metrics({
    required this.night,
    required this.stopped,
    required this.vitals,
  });

  final Night night;
  final String stopped;
  final SleepVitals vitals;

  @override
  Widget build(BuildContext context) {
    final latency = night.latencyMinutes;
    final efficiency = night.efficiency;
    final awakenings = night.awakenings;
    final l10n = context.l10n;
    final tiles = [
      GnMetric(
        label: night.interrupted
            ? l10n.trackedNightAsleepUntil(stopped)
            : l10n.trackedNightTimeAsleep,
        value: gnFormatDuration(Duration(minutes: night.minutesAsleep)),
      ),
      GnMetric(
        label: l10n.trackedNightFellAsleepIn,
        value: latency == null
            ? null
            : gnFormatDuration(Duration(minutes: latency)),
        // A wearable without in-bed time does not say when bed began.
        missingReason: night.fromWearable
            ? l10n.trackedNightNotRecorded
            : l10n.trackedNightNeverSettled,
      ),
      GnMetric(
        label: l10n.trackedNightEfficiency,
        value: efficiency == null
            ? null
            : l10n.trackedNightEfficiencyValue((efficiency * 100).round()),
      ),
      GnMetric(
        label: l10n.trackedNightWokeUp,
        value: awakenings == null
            ? null
            : l10n.trackedNightAwakenings(awakenings),
      ),
      if (vitals.lowestHeartRate case final rate?)
        GnMetric(
          label: l10n.trackedNightLowestHeartRate,
          value: l10n.trackedNightHeartRateValue(rate),
        ),
      // iOS records SDNN, Health Connect RMSSD; a night has one of them.
      if (vitals.hrvSdnn ?? vitals.hrvRmssd case final hrv?)
        GnMetric(
          label: l10n.trackedNightHeartRateVariability,
          value: l10n.trackedNightHrvValue(hrv.round()),
        ),
    ];
    return Column(
      spacing: 10,
      children: [
        for (var i = 0; i < tiles.length; i += 2)
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 10,
              children: [
                Expanded(child: tiles[i]),
                Expanded(
                  child: i + 1 < tiles.length
                      ? tiles[i + 1]
                      : const SizedBox.shrink(),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

/// How the phone measures: movement, sound, and an estimate rather than a
/// diagnosis.
Future<void> showHowWeMeasure(BuildContext context) => presentGnSheet<void>(
  context,
  builder: (sheetContext) {
    void close() => Navigator.pop(sheetContext);
    final l10n = sheetContext.l10n;
    return GnBottomSheet(
      art: const Puff(state: PuffState.idle, size: 56),
      title: l10n.trackedNightHowWeMeasure,
      message: l10n.trackedNightHowWeMeasureMessage,
      onClose: close,
      actionLabel: l10n.trackedNightGotIt,
      onAction: close,
      child: GnListCard(
        children: [
          GnListRow(
            icon: GnIcons.movement,
            title: l10n.trackedNightMovementTitle,
            subtitle: l10n.trackedNightMovementBody,
          ),
          GnListRow(
            icon: GnIcons.mic,
            title: l10n.trackedNightSoundTitle,
            subtitle: l10n.trackedNightSoundBody,
          ),
          GnListRow(
            icon: GnIcons.info,
            title: l10n.trackedNightEstimateTitle,
            subtitle: l10n.trackedNightEstimateBody,
          ),
        ],
      ),
    );
  },
);

/// Where a wearable's night came from: what the watch measured through the
/// health store and, for a merged night, what the phone heard.
Future<void> showNightSources(BuildContext context, Night night) =>
    presentGnSheet<void>(
      context,
      builder: (sheetContext) {
        void close() => Navigator.pop(sheetContext);
        final watch = night.wearableName;
        final l10n = sheetContext.l10n;
        return GnBottomSheet(
          art: const Puff(state: PuffState.idle, size: 56),
          title: l10n.trackedNightSources,
          message: l10n.trackedNightSourcesMessage(watch, healthSourceName),
          onClose: close,
          actionLabel: l10n.trackedNightGotIt,
          onAction: close,
          child: GnListCard(
            children: [
              GnListRow(
                icon: GnIcons.moon,
                title: l10n.trackedNightStages,
                subtitle: night.hasStages
                    ? l10n.trackedNightSourcesStages(watch)
                    : l10n.trackedNightSourcesTimesOnly(watch),
              ),
              GnListRow(
                icon: GnIcons.heart,
                title: l10n.trackedNightSourcesHeartRateTitle,
                subtitle: l10n.trackedNightSourcesHeartRate(
                  watch,
                  healthSourceName,
                ),
              ),
              if (night.source == NightSource.merged)
                GnListRow(
                  icon: GnIcons.mic,
                  title: l10n.trackedNightSourcesSoundsTitle,
                  subtitle: l10n.trackedNightSourcesSoundsPhone,
                )
              else
                GnListRow(
                  icon: GnIcons.mic,
                  title: l10n.trackedNightSourcesSoundsTitle,
                  subtitle: l10n.trackedNightSourcesSoundsNone,
                ),
            ],
          ),
        );
      },
    );
