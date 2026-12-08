import 'package:forge_core/forge_core.dart';

import '../../sounds/domain/sound_repositories.dart';
import '../domain/training_entities.dart';
import '../domain/training_repositories.dart';

/// [TrainingSoundsReader] over the night's sound events. Their models and
/// the user's labels come with feature 20, which keeps them on the events.
class EventTrainingSoundsReader implements TrainingSoundsReader {
  const EventTrainingSoundsReader(this._events);

  final SoundEventRepository _events;

  @override
  Future<Result<List<TrainingSound>>> sounds(DateTime day) => guard(
    () async => [
      for (final event in await _events.watchNight(day).first)
        TrainingSound(event: event),
    ],
  );
}
