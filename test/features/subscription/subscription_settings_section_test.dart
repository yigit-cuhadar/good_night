import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forge_purchases/forge_purchases.dart';
import 'package:good_night/core/widgets/widgets.dart';
import 'package:good_night/features/subscription/presentation/subscription_settings_cubit.dart';
import 'package:good_night/features/subscription/presentation/subscription_settings_section.dart';
import 'package:mocktail/mocktail.dart';

import '../../core/widgets/_harness.dart';

class _Entitlement extends Cubit<EntitlementState> implements EntitlementCubit {
  _Entitlement(super.initialState);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _MockSettings extends MockCubit<SubscriptionSettingsState>
    implements SubscriptionSettingsCubit {}

void main() {
  testWidgets('it stays while signed out, whatever the store says of nobody; '
      'signed in, it goes with the entitlement', (tester) async {
    final entitlement = _Entitlement(
      const EntitlementActive(Entitlement(isActive: true)),
    );
    final settings = _MockSettings();
    when(() => settings.state).thenReturn(const SubscriptionSettingsState());
    var signedIn = true;
    await tester.pumpWidget(
      gnHarness(
        MultiBlocProvider(
          providers: [
            BlocProvider<EntitlementCubit>.value(value: entitlement),
            BlocProvider<SubscriptionSettingsCubit>.value(value: settings),
          ],
          child: SubscriptionSettingsSection(signedIn: () => signedIn),
        ),
      ),
    );
    expect(find.byType(GnListCard), findsOneWidget);

    signedIn = false;
    entitlement
      ..emit(const EntitlementUnknown())
      ..emit(const EntitlementInactive());
    await tester.pumpAndSettle();
    expect(find.byType(GnListCard), findsOneWidget);

    signedIn = true;
    entitlement.emit(const EntitlementUnknown());
    await tester.pumpAndSettle();
    expect(find.byType(GnListCard), findsNothing);
  });
}
