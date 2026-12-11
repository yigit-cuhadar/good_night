import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/widgets/widgets.dart';
import '../../night/domain/night.dart';
import '../../tracked_night/presentation/night_figures.dart';
import '../domain/sound_event.dart';
import '../domain/sound_groups.dart';

/// How a sound reads on the screens that show it.
extension SoundFigures on SoundEvent {
  GnSound get glyph => soundOf(kind);

  /// When it began on the night's bed-side clock.
  DateTime localAt(Night night) => at.add(night.startOffset);

  /// Where in [night] it began, 0 at the start, 1 at the end.
  double placeIn(Night night) {
    final span = night.end.difference(night.start).inMilliseconds;
    return span <= 0 ? 0 : at.difference(night.start).inMilliseconds / span;
  }
}

/// How a row of the sounds list reads.
extension SoundGroupFigures on SoundGroup {
  GnSound get glyph => soundOf(kind);

  /// "Snoring · 4 min", in whole minutes and at least one, as the night's
  /// summary counts snoring; "Cough · 2 s" for the others, and a loud noise
  /// adds "kind unknown".
  String line(AppLocalizations l10n) {
    final ms = length.inMilliseconds;
    final amount = kind == SoundKind.snoring
        ? l10n.formatMinutes(math.max(1, (ms / 60000).round()))
        : l10n.soundsSeconds((ms / 1000).round().clamp(1, 9999));
    return kind == SoundKind.noise
        ? l10n.soundsGroupLineUnknown(kindName(l10n, kind), amount)
        : l10n.soundsGroupLine(kindName(l10n, kind), amount);
  }
}

GnSound soundOf(SoundKind kind) => switch (kind) {
  SoundKind.snoring => GnSound.snoring,
  SoundKind.cough => GnSound.cough,
  SoundKind.speech => GnSound.talking,
  SoundKind.noise => GnSound.noise,
};

String kindName(AppLocalizations l10n, SoundKind kind) => switch (kind) {
  SoundKind.snoring => l10n.soundsKindSnoring,
  SoundKind.cough => l10n.soundsKindCough,
  SoundKind.speech => l10n.soundsKindSpeech,
  SoundKind.noise => l10n.soundsKindNoise,
};

/// The list's filter chip of [kind].
String chipName(AppLocalizations l10n, SoundKind kind) =>
    kind == SoundKind.noise ? l10n.soundsChipNoise : kindName(l10n, kind);

/// What the list says when its chip of [kind] lists no row: none
/// [heard], in the words of the quiet night's card, or none with a clip
/// left.
String noRowsOf(AppLocalizations l10n, SoundKind kind, {required bool heard}) =>
    heard
    ? switch (kind) {
        SoundKind.snoring => l10n.soundsNoClipsSnoring,
        SoundKind.cough => l10n.soundsNoClipsCough,
        SoundKind.speech => l10n.soundsNoClipsSpeech,
        SoundKind.noise => l10n.soundsNoClipsNoise,
      }
    : switch (kind) {
        SoundKind.snoring => l10n.soundsNoneSnoring,
        SoundKind.cough => l10n.soundsNoneCough,
        SoundKind.speech => l10n.soundsNoneSpeech,
        SoundKind.noise => l10n.soundsNoneNoise,
      };

/// "02:40" on the phone's clock.
String soundClock(BuildContext context, SoundEvent event, Night night) =>
    formatClock(context, event.localAt(night));

/// "02:40–02:52" on the phone's clock, from its first sound's start to its
/// last one's end; one time when both read the same.
String soundSpan(BuildContext context, SoundGroup group, Night night) {
  final from = formatClock(context, group.at.add(night.startOffset));
  final to = formatClock(context, group.end.add(night.startOffset));
  return from == to ? from : context.l10n.soundsSpan(from, to);
}
