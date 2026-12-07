import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_purchases/forge_purchases.dart';

import '../domain/subscription_usecases.dart';

class SubscriptionSettingsState extends Equatable {
  const SubscriptionSettingsState({
    this.plans = const [],
    this.manageFailed = 0,
  });

  /// The store's plans, to name the subscribed one and its price; empty
  /// while unknown or when the store cannot be reached.
  final List<Plan> plans;

  /// How many times opening the store's management failed; each failure
  /// says so once.
  final int manageFailed;

  /// The plan of [productId], when the store's plans name it.
  Plan? planOf(String? productId) =>
      plans.where((plan) => plan.id == productId).firstOrNull;

  @override
  List<Object?> get props => [plans, manageFailed];
}

/// Settings' Subscription section and the subscription check before
/// deleting the account: the plans behind the status line, and Manage.
/// Call [load] after creating it.
class SubscriptionSettingsCubit extends Cubit<SubscriptionSettingsState> {
  SubscriptionSettingsCubit(this._getOffering, this._manage)
    : super(const SubscriptionSettingsState());

  final GetPaywallOffering _getOffering;
  final ManageSubscription _manage;

  Future<void> load() async {
    switch (await _getOffering()) {
      case Ok(:final value):
        if (!isClosed) {
          emit(
            SubscriptionSettingsState(
              plans: value.plans,
              manageFailed: state.manageFailed,
            ),
          );
        }
      case Err(:final failure):
        Log.d('purchases', 'Plans not loaded for Settings: $failure');
    }
  }

  Future<void> manage() async {
    if (await _manage() case Err(:final failure)) {
      Log.e('purchases', 'Subscription management not opened', failure);
      if (!isClosed) {
        emit(
          SubscriptionSettingsState(
            plans: state.plans,
            manageFailed: state.manageFailed + 1,
          ),
        );
      }
    }
  }
}
