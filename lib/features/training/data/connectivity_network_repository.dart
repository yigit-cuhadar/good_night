import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:forge_core/forge_core.dart';

import '../domain/training_entities.dart';
import '../domain/training_repositories.dart';

/// [NetworkRepository] through `connectivity_plus`: Wi-Fi or Ethernet is
/// unmetered, a mobile connection alone is cellular.
class ConnectivityNetworkRepository implements NetworkRepository {
  const ConnectivityNetworkRepository(this._connectivity);

  final Connectivity _connectivity;

  @override
  Future<Result<NetworkKind>> kind() =>
      guard(() async => networkKind(await _connectivity.checkConnectivity()));

  @override
  Stream<NetworkKind> changes() =>
      _connectivity.onConnectivityChanged.map(networkKind);

  static NetworkKind networkKind(List<ConnectivityResult> results) =>
      results.contains(ConnectivityResult.wifi) ||
          results.contains(ConnectivityResult.ethernet)
      ? NetworkKind.unmetered
      : results.contains(ConnectivityResult.mobile)
      ? NetworkKind.cellular
      : NetworkKind.none;
}
