import 'package:forge_firebase/forge_firebase.dart';

/// Starts collection at launch for [uid], the user still signed in from
/// the last run. Nothing collects until their stored answer is read
/// (`ConsentCubit`), so a no given on another device wins over the answer
/// saved here; what is logged meanwhile (a night ended or recovered at
/// launch, before the auth stream's first user) is held for that answer
/// instead of dropped.
Future<void> startTelemetry(FirebaseTelemetry telemetry, String? uid) async {
  await telemetry.restore(null);
  await telemetry.follow(uid);
}
