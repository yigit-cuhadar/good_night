import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../design/design.dart';
import '../l10n/l10n.dart';
import 'gn_bottom_sheet.dart';
import 'gn_button.dart';
import 'gn_icon_button.dart';
import 'gn_tappable.dart';
import 'sound_glyph.dart';
import 'text_field.dart';

/// The face of a clip playing in a bottom sheet: the sound's glyph, its
/// name and a line ("02:40 · 3 of 20"), a close button, the clip's
/// waveform filling amber as it plays with the time played and the
/// length under it, previous, play or pause and next, then Delete (or
/// [deleteLabel]). A null [onPrevious] or [onNext] is the first or last
/// clip. A clip that cannot play shows [error] as a field's error line in
/// place of its times.
class GnClipSheet extends StatelessWidget {
  const GnClipSheet({
    super.key,
    required this.sound,
    required this.title,
    required this.subtitle,
    required this.levels,
    required this.position,
    required this.length,
    required this.playing,
    required this.onPlayPause,
    required this.onPrevious,
    required this.onNext,
    required this.onDelete,
    required this.onClose,
    this.deleteLabel,
    this.error,
  });

  /// How many bars the waveform has.
  static const bars = 46;

  final GnSound sound;
  final String title;
  final String subtitle;

  /// [bars] levels, 0-1; empty while unknown.
  final List<double> levels;
  final Duration position;
  final Duration length;
  final bool playing;

  /// Why the clip cannot play; null while it can.
  final String? error;
  final VoidCallback onPlayPause;
  final VoidCallback? onPrevious;
  final VoidCallback? onNext;
  final VoidCallback onDelete;

  /// What Delete says, such as how many sounds it deletes; Delete by
  /// default.
  final String? deleteLabel;
  final VoidCallback onClose;

  static String _clock(Duration d) =>
      '${d.inMinutes}:${(d.inSeconds % 60).toString().padLeft(2, '0')}';

  @override
  Widget build(BuildContext context) {
    final c = context.gn;
    final played = length == Duration.zero
        ? 0.0
        : (position.inMilliseconds / length.inMilliseconds).clamp(0.0, 1.0);
    final small = GnType.bodySm.copyWith(fontSize: 12, color: c.inkMuted);
    return GnBottomSheet(
      art: GnSoundGlyph(sound, size: 40),
      title: title,
      message: subtitle,
      onClose: onClose,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Semantics(
            label: context.l10n.coreClipPlayed(
              _clock(position),
              _clock(length),
            ),
            excludeSemantics: true,
            child: CustomPaint(
              size: const Size.fromHeight(56),
              painter: _WavePainter(
                levels: levels,
                played: played,
                on: c.accent,
                off: c.lineStrong,
              ),
            ),
          ),
          if (error case final error?)
            GnFieldError(error)
          else
            // Played at the left, the length at the right, in every
            // language: the waveform fills from the left.
            Directionality(
              textDirection: TextDirection.ltr,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(_clock(position), style: small),
                  Text(_clock(length), style: small),
                ],
              ),
            ),
          const SizedBox(height: 14),
          // Previous at the left and next at the right in every language,
          // as their icons point and the waveform runs.
          Directionality(
            textDirection: TextDirection.ltr,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 28,
              children: [
                GnIconButton(
                  icon: GnIcons.previous,
                  semanticLabel: context.l10n.coreClipPrevious,
                  onPressed: onPrevious,
                ),
                _PlayButton(playing: playing, onTap: onPlayPause),
                GnIconButton(
                  icon: GnIcons.next,
                  semanticLabel: context.l10n.coreClipNext,
                  onPressed: onNext,
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          GnButton(
            label: deleteLabel ?? context.l10n.coreClipDelete,
            icon: GnIcons.trash,
            kind: GnButtonKind.danger,
            fullWidth: true,
            onPressed: onDelete,
          ),
        ],
      ),
    );
  }
}

/// The 64 px amber play or pause button.
class _PlayButton extends StatelessWidget {
  const _PlayButton({required this.playing, required this.onTap});

  final bool playing;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.gn;
    return GnTappable(
      onTap: onTap,
      semanticLabel: playing ? context.l10n.corePause : context.l10n.corePlay,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: c.accent,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: c.accent.withValues(alpha: .35),
              blurRadius: 24,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: SizedBox.square(
          dimension: 64,
          child: Center(
            child: GnIcon(
              playing ? GnIcons.pause : GnIcons.play,
              size: 28,
              color: c.onAccent,
            ),
          ),
        ),
      ),
    );
  }
}

class _WavePainter extends CustomPainter {
  const _WavePainter({
    required this.levels,
    required this.played,
    required this.on,
    required this.off,
  });

  final List<double> levels;
  final double played;
  final Color on;
  final Color off;

  @override
  void paint(Canvas canvas, Size size) {
    const count = GnClipSheet.bars;
    final step = size.width / count;
    final width = step * .69;
    final lit = (played * count).ceil();
    for (var i = 0; i < count; i++) {
      final level = i < levels.length ? levels[i].clamp(0.0, 1.0) : 0.0;
      final height = math.max(4.0, level * (size.height - 4));
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromCenter(
            center: Offset(i * step + width / 2, size.height / 2),
            width: width,
            height: height,
          ),
          const Radius.circular(1.6),
        ),
        Paint()..color = i < lit ? on : off,
      );
    }
  }

  @override
  bool shouldRepaint(_WavePainter old) =>
      old.played != played ||
      old.levels != levels ||
      old.on != on ||
      old.off != off;
}
