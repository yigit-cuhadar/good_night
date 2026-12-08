import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';

import '../domain/sound_event.dart';
import '../domain/sound_usecases.dart';

enum SoundQuestionStep {
  /// Yes or No.
  asking,

  /// No was picked: which of the other kinds, or something else.
  whatWasIt,

  /// Answered while the report is open; the row says thanks.
  thanked,
}

class SoundQuestion extends Equatable {
  const SoundQuestion(this.event, [this.step = SoundQuestionStep.asking]);

  final SoundEvent event;
  final SoundQuestionStep step;

  /// What No offers: the other kinds, then [SoundKind.noise] for
  /// something else.
  List<SoundKind> get otherKinds => [
    for (final kind in SoundKind.values)
      if (kind != SoundKind.noise && kind != event.kind) kind,
    SoundKind.noise,
  ];

  @override
  List<Object?> get props => [event, step];
}

class SoundQuestionsState extends Equatable {
  const SoundQuestionsState({
    this.questions = const [],
    this.playing,
    this.failedAnswers = 0,
  });

  /// The card's rows, least sure first, the ones answered here among them;
  /// none: no card.
  final List<SoundQuestion> questions;

  /// The id of the sound whose clip plays.
  final String? playing;

  /// Answers not saved so far; each one leaves its row asking.
  final int failedAnswers;

  SoundQuestionsState copyWith({
    List<SoundQuestion>? questions,
    String? Function()? playing,
    int? failedAnswers,
  }) => SoundQuestionsState(
    questions: questions ?? this.questions,
    playing: playing == null ? this.playing : playing(),
    failedAnswers: failedAnswers ?? this.failedAnswers,
  );

  @override
  List<Object?> get props => [questions, playing, failedAnswers];
}

/// The report's Help Puff learn card for the night of [day]: the sounds
/// the classifier was least sure of ([WatchSoundQuestions]), each answered
/// in its row and saved as the sound's label. Not answering skips it, so
/// it is asked again the next time. Once every row shown is answered the
/// card thanks for [thanksFor], then goes.
class SoundQuestionsCubit extends Cubit<SoundQuestionsState> {
  SoundQuestionsCubit(
    this.day,
    this._watchQuestions,
    this._labelSound,
    this._clipFile,
    this._play,
    this._stop,
    this._watchPlayback,
  ) : super(const SoundQuestionsState());

  static const thanksFor = Duration(seconds: 2);

  final DateTime day;
  final WatchSoundQuestions _watchQuestions;
  final LabelSound _labelSound;
  final GetClipFile _clipFile;
  final PlayClip _play;
  final StopClip _stop;
  final WatchClipPlayback _watchPlayback;
  StreamSubscription<List<SoundEvent>>? _questions;
  StreamSubscription<ClipPlayback>? _playback;
  Timer? _goodbye;

  void start() {
    _questions = _watchQuestions(day).listen(
      _merge,
      onError: (Object _) => emit(state.copyWith(questions: const [])),
    );
    _playback = _watchPlayback().listen((playback) {
      if (!playback.playing && state.playing != null) {
        emit(state.copyWith(playing: () => null));
      }
    });
  }

  /// The rows answered here stay, thanked; the others follow [open].
  void _merge(List<SoundEvent> open) {
    final fresh = {for (final e in open) e.id: e};
    final kept = [
      for (final q in state.questions)
        if (q.step == SoundQuestionStep.thanked)
          q
        else if (fresh[q.event.id] case final event?)
          SoundQuestion(event, q.step),
    ];
    final shown = {for (final q in kept) q.event.id};
    emit(
      state.copyWith(
        questions: [
          ...kept,
          for (final e in open)
            if (!shown.contains(e.id)) SoundQuestion(e),
        ],
      ),
    );
    _goodbyeIfDone();
  }

  Future<void> yes(SoundQuestion question) =>
      _answer(question, question.event.kind);

  void no(SoundQuestion question) =>
      _step(question.event.id, SoundQuestionStep.whatWasIt);

  /// [kind] is one of [SoundQuestion.otherKinds].
  Future<void> wasIt(SoundQuestion question, SoundKind kind) =>
      _answer(question, kind);

  Future<void> _answer(SoundQuestion question, SoundKind label) async {
    final before = question.step;
    _step(question.event.id, SoundQuestionStep.thanked);
    final saved = await _labelSound((event: question.event, label: label));
    if (isClosed) return;
    if (saved.isOk) return _goodbyeIfDone();
    _step(question.event.id, before);
    emit(state.copyWith(failedAnswers: state.failedAnswers + 1));
  }

  void _step(String id, SoundQuestionStep step) => emit(
    state.copyWith(
      questions: [
        for (final q in state.questions)
          q.event.id == id ? SoundQuestion(q.event, step) : q,
      ],
    ),
  );

  void _goodbyeIfDone() {
    final done =
        state.questions.isNotEmpty &&
        state.questions.every((q) => q.step == SoundQuestionStep.thanked);
    if (!done || _goodbye != null) return;
    _goodbye = Timer(thanksFor, () {
      if (!isClosed) emit(state.copyWith(questions: const []));
    });
  }

  /// Plays the clip of [question] from its start, or stops it if it plays.
  Future<void> play(SoundQuestion question) async {
    final id = question.event.id;
    final again = state.playing == id;
    await _stop();
    if (isClosed) return;
    emit(state.copyWith(playing: () => null));
    if (again) return;
    final file = await _clipFile(question.event);
    if (isClosed) return;
    switch (file) {
      case Ok(:final value):
        emit(state.copyWith(playing: () => id));
        final played = await _play(value);
        if (!played.isOk && !isClosed) {
          emit(state.copyWith(playing: () => null));
        }
      case Err(:final failure):
        Log.e('sound questions', 'clip not played: ${failure.message}');
    }
  }

  @override
  Future<void> close() async {
    _goodbye?.cancel();
    await _questions?.cancel();
    await _playback?.cancel();
    if (state.playing != null) await _stop();
    return super.close();
  }
}
