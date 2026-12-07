import 'package:forge_core/forge_core.dart';

/// What the app keeps of the health import: whether the user connected
/// the health store (iOS never says what they allowed), and the source and
/// time of the last read that found a night.
class HealthImportState extends Equatable {
  const HealthImportState({
    this.connected = false,
    this.lastSource,
    this.lastReadAt,
  });

  final bool connected;
  final String? lastSource;
  final DateTime? lastReadAt;

  @override
  List<Object?> get props => [connected, lastSource, lastReadAt];
}

abstract interface class HealthImportStateRepository {
  /// The default state when nothing was kept.
  Future<Result<HealthImportState>> get();

  Future<Result<void>> save(HealthImportState state);
}

/// Opens the health store's own app, where the user allows what the app
/// reads.
abstract interface class HealthAppRepository {
  Future<Result<void>> open();
}
