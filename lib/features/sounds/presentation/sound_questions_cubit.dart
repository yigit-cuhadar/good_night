import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';

import '../domain/sound_event.dart';
import '../domain/sound_usecases.dart';

class SoundQuestionsState extends Equatable {
  const SoundQuestionsState({this.questions = const [], this.failed = false});

  /// The sounds still to ask about, least sure first; none when they
  /// cannot be read.
  final List<SoundEvent> questions;

  /// The last answer was not saved; the question stays.
  final bool failed;

  @override
  List<Object?> get props => [questions, failed];
}

/// The report's question about the sounds of the night of [day] the
/// classifier was least sure of, and the user's answers.
class SoundQuestionsCubit extends Cubit<SoundQuestionsState> {
  SoundQuestionsCubit(this.day, this._watchQuestions, this._labelSound)
    : super(const SoundQuestionsState());

  final DateTime day;
  final WatchSoundQuestions _watchQuestions;
  final LabelSound _labelSound;
  StreamSubscription<List<SoundEvent>>? _subscription;

  void start() {
    _subscription = _watchQuestions(day).listen(
      (questions) => emit(SoundQuestionsState(questions: questions)),
      onError: (Object _) => emit(const SoundQuestionsState()),
    );
  }

  /// Saves what [event] was; once saved, the next question follows.
  Future<void> answer(SoundEvent event, SoundKind label) async {
    final saved = await _labelSound((event: event, label: label));
    if (!saved.isOk && !isClosed) {
      emit(SoundQuestionsState(questions: state.questions, failed: true));
    }
  }

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    return super.close();
  }
}
