import 'package:forge_core/forge_core.dart';

/// A [Telemetry] that keeps what it is given, in order.
class RecordingTelemetry implements Telemetry {
  /// Each event logged: its name and parameters.
  final events = <(String, Map<String, Object>)>[];
  final screens = <String>[];
  final properties = <String, String?>{};

  /// The name of each user property set, in order.
  final propertiesSet = <String>[];

  /// The parameters of each event named [name] logged, in order.
  List<Map<String, Object>> of(String name) => [
    for (final (logged, parameters) in events)
      if (logged == name) parameters,
  ];

  @override
  Future<Result<void>> follow(String? uid) async => const Ok(null);

  @override
  Future<Result<void>> apply(String uid, bool? consent) async => const Ok(null);

  @override
  Future<Result<void>> forget(String uid) async => const Ok(null);

  @override
  Future<void> logEvent(
    String name, [
    Map<String, Object> parameters = const {},
  ]) async => events.add((name, parameters));

  @override
  Future<void> logScreen(String name) async => screens.add(name);

  @override
  Future<void> setUserProperty(String name, String? value) async {
    propertiesSet.add(name);
    properties[name] = value;
  }
}
