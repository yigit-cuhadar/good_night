import 'package:forge_haptics/forge_haptics.dart';
import 'package:good_night/core/design/design.dart';
import 'package:good_night/core/l10n/l10n.dart';
import 'package:good_night/features/haptics/presentation/haptics.dart';
import 'package:material_ui/material_ui.dart';

/// [child] under the Night Garden theme and the app's strings, 24-hour clock unless [use24h] is
/// false, its haptics played on [haptics] (a new fake by default).
Widget gnHarness(
  Widget child, {
  bool use24h = true,
  double width = 358,
  FakeHapticPlayer? haptics,
}) => HapticsScope(
  haptics: Haptics(haptics ?? FakeHapticPlayer()),
  child: MaterialApp(
    theme: gnTheme(),
    localizationsDelegates: const [
      AppLocalizations.delegate,
      ...GlobalMaterialLocalizations.delegates,
    ],
    supportedLocales: AppLocalizations.supportedLocales,
    builder: (context, app) => MediaQuery(
      data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: use24h),
      child: app!,
    ),
    home: Scaffold(
      body: Align(
        alignment: Alignment.topCenter,
        child: SizedBox(width: width, child: child),
      ),
    ),
  ),
);
