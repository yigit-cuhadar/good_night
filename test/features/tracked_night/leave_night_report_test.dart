import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:forge_haptics/forge_haptics.dart';
import 'package:go_router/go_router.dart';
import 'package:good_night/app/router.dart';
import 'package:good_night/core/design/design.dart';
import 'package:good_night/core/l10n/l10n.dart';
import 'package:good_night/core/widgets/gn_snackbar.dart';
import 'package:good_night/features/haptics/presentation/haptics.dart';
import 'package:good_night/features/night/domain/night.dart';
import 'package:good_night/features/tracked_night/domain/ended_night.dart';
import 'package:good_night/features/tracked_night/presentation/night_report_page.dart';
import 'package:material_ui/material_ui.dart';

import 'night_logs.dart';

void main() {
  final Night night = phoneNight();

  /// Home, then the report as the end of a night opens it, or [pushed] over
  /// home as a list does.
  Future<void> open(
    WidgetTester tester,
    EndedNight? ended, {
    bool pushed = false,
  }) async {
    final router = GoRouter(
      initialLocation: Routes.home,
      routes: [
        GoRoute(
          path: Routes.home,
          builder: (_, _) => const Scaffold(body: Text('home')),
        ),
        GoRoute(
          path: '/report',
          builder: (context, state) => Scaffold(
            body: TextButton(
              onPressed: () =>
                  leaveNightReport(context, state.extra as EndedNight?),
              child: const Text('back'),
            ),
          ),
        ),
      ],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(
      HapticsScope(
        haptics: Haptics(FakeHapticPlayer()),
        child: MaterialApp.router(
          theme: gnTheme(),
          localizationsDelegates: const [
            AppLocalizations.delegate,
            ...GlobalMaterialLocalizations.delegates,
          ],
          supportedLocales: AppLocalizations.supportedLocales,
          routerConfig: router,
        ),
      ),
    );
    if (pushed) {
      unawaited(router.push('/report', extra: ended));
    } else {
      router.go('/report', extra: ended);
    }
    await tester.pumpAndSettle();
  }

  Future<void> leave(WidgetTester tester) async {
    await tester.tap(find.text('back'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('home'), findsOneWidget);
  }

  testWidgets('a night not kept is told once, at home', (tester) async {
    await open(tester, EndedNight(night, saved: false));
    expect(find.byType(GnSnackbar), findsNothing);
    await leave(tester);
    expect(
      find.text('Not kept: Sun 6 Dec already has a longer night'),
      findsOneWidget,
    );
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();
    expect(find.byType(GnSnackbar), findsNothing);
  });

  testWidgets('nothing is told of a night kept, one replaced or '
      'not', (tester) async {
    await open(tester, EndedNight(night, saved: true));
    await leave(tester);
    expect(find.byType(GnSnackbar), findsNothing);
  });

  testWidgets('nor of a night opened from a list', (tester) async {
    await open(tester, null, pushed: true);
    await leave(tester);
    expect(find.byType(GnSnackbar), findsNothing);
  });
}
