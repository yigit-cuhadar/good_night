import 'package:forge_core/forge_core.dart';

import '../../soundscape/domain/soundscape.dart';

/// A mix's name as the Sounds page titles it: My mix when [custom], else
/// its [theme]'s name; nothing when the library cannot tell.
class SoundMixName extends Equatable {
  const SoundMixName({this.theme, this.custom = false});

  final SoundTheme? theme;
  final bool custom;

  @override
  List<Object?> get props => [theme, custom];
}

enum SoundsActivityPhase { playing, paused }

/// The sounds as the lock screen shows them while they play, or after
/// Pause was pressed there.
class SoundsActivity extends Equatable {
  const SoundsActivity.playing({required this.name, this.endsAt})
    : phase = SoundsActivityPhase.playing,
      left = null;

  const SoundsActivity.paused({required this.name, this.left})
    : phase = SoundsActivityPhase.paused,
      endsAt = null;

  final SoundsActivityPhase phase;
  final SoundMixName name;

  /// Playing: when the timer ends them; null plays all night.
  final DateTime? endsAt;

  /// Paused: the time the timer had left; null plays all night.
  final Duration? left;

  @override
  List<Object?> get props => [phase, name, endsAt, left];
}

/// A button of the sounds on the lock screen.
enum SoundsActivityAction { pause, play, stop }

/// A button pressed on the lock screen. The app may have been woken for
/// it alone, so [handled] is called once it is applied (or dropped).
final class SoundsActivityPress {
  SoundsActivityPress(this.action, {this._onHandled});

  final SoundsActivityAction action;
  final void Function()? _onHandled;

  void handled() => _onHandled?.call();
}

/// The sounds playing on the lock screen and in the Dynamic Island (iOS's
/// Live Activity), beside the night's; nothing elsewhere.
abstract interface class SoundsLockScreen {
  /// Shows [activity], replacing what is shown; starts it again when it
  /// was swiped away or ended by the system, which only works in front.
  Future<Result<void>> show(SoundsActivity activity);

  /// Removes what is shown, if anything.
  Future<Result<void>> clear();

  /// Its Pause, Play and Stop pressed, including those pressed shortly
  /// before the app listened; for one listener.
  Stream<SoundsActivityPress> presses();

  /// Taps that opened the app through it; for one listener.
  Stream<void> taps();
}
