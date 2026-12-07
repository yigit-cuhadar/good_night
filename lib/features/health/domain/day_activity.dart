import 'package:forge_core/forge_core.dart';

class Workout extends Equatable {
  const Workout({required this.start, required this.end});

  final DateTime start;
  final DateTime end;

  @override
  List<Object?> get props => [start, end];
}

/// The steps and workouts of one local [day] (a UTC midnight). It is the
/// day before the night that wakes on the next day.
class DayActivity extends Equatable {
  const DayActivity({
    required this.day,
    required this.steps,
    this.workouts = const [],
  });

  final DateTime day;
  final int steps;
  final List<Workout> workouts;

  @override
  List<Object?> get props => [day, steps, workouts];
}
