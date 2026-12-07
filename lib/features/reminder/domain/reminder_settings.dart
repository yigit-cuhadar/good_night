import 'package:forge_core/forge_core.dart';

/// Settings › Notifications › Bedtime reminder: whether it is on and how
/// long before the target bed time it comes.
class ReminderSettings extends Equatable {
  const ReminderSettings({this.on, this.lead = const Duration(minutes: 30)});

  static const leads = [
    Duration(minutes: 15),
    Duration(minutes: 30),
    Duration(minutes: 45),
    Duration(minutes: 60),
  ];

  /// Null until the user flips the switch: the reminder is then on
  /// exactly while notifications are allowed.
  final bool? on;
  final Duration lead;

  /// Whether the reminder is on, given whether notifications are allowed.
  bool onWhen({required bool allowed}) => on ?? allowed;

  ReminderSettings copyWith({bool? on, Duration? lead}) =>
      ReminderSettings(on: on ?? this.on, lead: lead ?? this.lead);

  @override
  List<Object?> get props => [on, lead];
}
