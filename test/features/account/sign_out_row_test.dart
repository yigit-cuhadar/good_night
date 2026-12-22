import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forge_auth/forge_auth.dart';
import 'package:forge_core/forge_core.dart';
import 'package:good_night/core/widgets/widgets.dart';
import 'package:good_night/features/account/presentation/account_sheet.dart';
import 'package:good_night/features/account/presentation/sign_out_cubit.dart';
import 'package:good_night/features/analytics/domain/analytics.dart';
import 'package:good_night/features/backup/presentation/last_backup_cubit.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

import '../../core/widgets/_harness.dart';
import '../analytics/recording_telemetry.dart';

class _MockAuth extends MockCubit<AuthState> implements AuthCubit {}

class _MockSignOut extends Mock implements SignOut {}

class _MockCurrentUser extends Mock implements GetCurrentUser {}

class _MockWatchUser extends Mock implements WatchAuthUser {}

class _MockLastBackup extends MockCubit<LastBackupState>
    implements LastBackupCubit {}

void main() {
  const account = AuthUser(id: 'account', email: 'a@b.co');
  late _MockAuth auth;
  late RecordingTelemetry telemetry;
  late _MockSignOut signOut;
  late StreamController<AuthUser?> users;
  late Completer<Result<void>> signedOut;

  setUp(() {
    auth = _MockAuth();
    telemetry = RecordingTelemetry();
    when(() => auth.state).thenReturn(const Authenticated(account));
    when(() => auth.user).thenReturn(account);
    signOut = _MockSignOut();
    when(() => signOut()).thenAnswer((_) => signedOut.future);
    final currentUser = _MockCurrentUser();
    when(() => currentUser()).thenReturn(account);
    users = StreamController.broadcast();
    final watchUser = _MockWatchUser();
    when(() => watchUser()).thenAnswer((_) => users.stream);
    sl.registerLazySingleton(
      () => SignOutCubit(signOut, currentUser, watchUser, Analytics(telemetry)),
    );
    sl.registerFactory<LastBackupCubit>(() {
      final backup = _MockLastBackup();
      when(() => backup.state)
          .thenReturn(LastBackupState(now: DateTime(2026, 12, 22)));
      return backup;
    });
  });

  tearDown(sl.reset);

  final row = find.widgetWithText(GnListRow, 'Sign out');
  final button = find.descendant(
    of: row,
    matching: find.byWidgetPredicate(
      (widget) => widget is Semantics && widget.properties.button == true,
    ),
  );

  Future<void> open(WidgetTester tester) => tester.pumpWidget(
    gnHarness(
      BlocProvider<AuthCubit>.value(
        value: auth,
        child: const SignedInAccountCard(),
      ),
    ),
  );

  Future<void> tapTwice(WidgetTester tester) async {
    // Made here: in setUp it would complete outside the test's zone.
    signedOut = Completer();
    await open(tester);
    await tester.tap(row);
    await tester.pump();
    await tester.tap(row);
    await tester.pump();
  }

  Matcher announced({required bool enabled}) =>
      isSemantics(isButton: true, hasEnabledState: true, isEnabled: enabled);

  testWidgets('signing out disables it, also for a screen reader, and a '
      'second tap does nothing', (tester) async {
    final semantics = tester.ensureSemantics();
    await tapTwice(tester);
    signedOut.complete(const Ok(null));
    // Still so once signed out, until the new guest is there.
    await tester.pumpAndSettle();

    expect(tester.widget<GnListRow>(row).enabled, isFalse);
    expect(tester.getSemantics(button), announced(enabled: false));
    verify(() => signOut()).called(1);
    expect(telemetry.of('sign_out'), hasLength(1));
    semantics.dispose();
  });

  testWidgets('it is disabled while nobody is signed in, however they left', (
    tester,
  ) async {
    signedOut = Completer();
    await open(tester);
    users.add(null);
    await tester.pumpAndSettle();
    expect(tester.widget<GnListRow>(row).enabled, isFalse);
    // An email change signs the same account back in.
    users.add(account);
    await tester.pumpAndSettle();
    expect(tester.widget<GnListRow>(row).enabled, isTrue);
  });

  testWidgets('leaving Settings and coming back finds it disabled until the '
      'next guest is there', (tester) async {
    await tapTwice(tester);
    signedOut.complete(const Ok(null));
    await tester.pumpWidget(const SizedBox());
    await open(tester);
    expect(tester.widget<GnListRow>(row).enabled, isFalse);

    // The account told again, or nobody, is not the next guest.
    for (final user in [account, null]) {
      users.add(user);
      await tester.pumpAndSettle();
      expect(tester.widget<GnListRow>(row).enabled, isFalse);
    }
    users.add(const AuthUser(id: 'guest', isAnonymous: true));
    await tester.pumpAndSettle();
    expect(tester.widget<GnListRow>(row).enabled, isTrue);
  });

  testWidgets('failed, the account stays and it can be tried again', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    await tapTwice(tester);
    signedOut.complete(const Err(NetworkFailure()));
    await tester.pumpAndSettle();

    expect(tester.getSemantics(button), announced(enabled: true));
    await tester.tap(row);
    verify(() => signOut()).called(2);
    semantics.dispose();
  });
}
