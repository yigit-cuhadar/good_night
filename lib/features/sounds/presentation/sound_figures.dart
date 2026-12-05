import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/widgets.dart';
import '../../night/domain/night.dart';
import '../../tracked_night/presentation/night_figures.dart';
import '../domain/sound_event.dart';

/// How a sound reads on the screens that show it.
extension SoundFigures on SoundEvent {
  GnSound get glyph => soundOf(kind);

  /// "Snoring · 11 s"; a loud noise adds "kind unknown".
  String get line {
    final seconds = (length.inMilliseconds / 1000).round().clamp(1, 999);
    return kind == SoundKind.noise
        ? '${kindName(kind)} · $seconds s · kind unknown'
        : '${kindName(kind)} · $seconds s';
  }

  /// When it began on the night's bed-side clock.
  DateTime localAt(Night night) => at.add(night.startOffset);

  /// Where in [night] it began, 0 at the start, 1 at the end.
  double placeIn(Night night) {
    final span = night.end.difference(night.start).inMilliseconds;
    return span <= 0 ? 0 : at.difference(night.start).inMilliseconds / span;
  }
}

GnSound soundOf(SoundKind kind) => switch (kind) {
  SoundKind.snoring => GnSound.snoring,
  SoundKind.cough => GnSound.cough,
  SoundKind.speech => GnSound.talking,
  SoundKind.noise => GnSound.noise,
};

String kindName(SoundKind kind) => switch (kind) {
  SoundKind.snoring => 'Snoring',
  SoundKind.cough => 'Cough',
  SoundKind.speech => 'Talking',
  SoundKind.noise => 'Loud noise',
};

/// The list's filter chip of [kind].
String chipName(SoundKind kind) =>
    kind == SoundKind.noise ? 'Noise' : kindName(kind);

/// "02:40" on the phone's clock.
String soundClock(BuildContext context, SoundEvent event, Night night) =>
    formatClock(context, event.localAt(night));
