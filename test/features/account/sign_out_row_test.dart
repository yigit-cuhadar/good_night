import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forge_auth/forge_auth.dart';
import 'package:forge_core/forge_core.dart';
import 'package:good_night/core/widgets/widgets.dart';
import 'package:good_night/features/account/presentation/account_sheet.dart';
import 'package:good_night/features/analytics/domain/analytics.dart';
import 'package:good_night/features/backup/presentation/last_backup_cubit.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

import '../../core/widgets/_harness.dart';
import '../analytics/recording_telemetry.dart';

class _MockAuth extends MockCubit<AuthState> implements AuthCubit {}

class _MockLastBackup extends MockCubit<LastBackupState>
    implements LastBackupCubit {}

void main() {
  const account = AuthUser(id: 'account', email: 'a@b.co');
  late _MockAuth auth;
  late RecordingTelemetry telemetry;
  late Completer<Result<void>> signedOut;

  setUp(() {
    auth = _MockAuth();
    telemetry = RecordingTelemetry();
    when(() => auth.state).thenReturn(const Authenticated(account));
    when(() => auth.user).thenReturn(account);
    when(auth.signOut).thenAnswer((_) => signedOut.future);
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

  Future<void> tapTwice(WidgetTester tester) async {
    // Made here: in setUp it would complete outside the test's zone.
    signedOut = Completer();
    await tester.pumpWidget(
      gnHarness(
        RepositoryProvider(
          create: (_) => Analytics(telemetry),
          child: BlocProvider<AuthCubit>.value(
            value: auth,
            child: const SignedInAccountCard(),
          ),
        ),
      ),
    );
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
    verify(auth.signOut).called(1);
    expect(telemetry.of('sign_out'), hasLength(1));
    semantics.dispose();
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
    verify(auth.signOut).called(2);
    semantics.dispose();
  });
}
