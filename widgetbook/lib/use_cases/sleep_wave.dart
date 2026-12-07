import 'package:good_night/core/scene/sleep_wave.dart';
import 'package:good_night/core/scene/star_field.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

/// Smart wake's scene on the night sky at the phone's size; once the
/// films end, the choice loops 30 → 20 → Off every 3 s as the studio's
/// does, and a tap there plays the films again.
class _Films extends StatefulWidget {
  const _Films();

  @override
  State<_Films> createState() => _FilmsState();
}

class _FilmsState extends State<_Films> {
  static const _choices = [
    Duration(minutes: 30),
    Duration(minutes: 20),
    Duration.zero,
  ];

  var _run = 0;
  var _pick = 0;
  var _choosing = false;

  Future<void> _loop(int run) async {
    while (mounted && run == _run) {
      await Future<void>.delayed(const Duration(seconds: 3));
      if (!mounted || run != _run) return;
      setState(() => _pick = (_pick + 1) % _choices.length);
    }
  }

  @override
  Widget build(BuildContext context) => SizedBox(
    width: 390,
    height: 844,
    child: GestureDetector(
      onTap: _choosing
          ? () => setState(() {
              _run++;
              _pick = 0;
              _choosing = false;
            })
          : null,
      child: Stack(
        fit: StackFit.expand,
        children: [
          const StarField(),
          SleepWave(
            key: ValueKey(_run),
            wake: 7 * 60,
            window: _choices[_pick],
            onBeat: (_) {},
            onChoice: () {
              setState(() => _choosing = true);
              _loop(_run);
            },
          ),
        ],
      ),
    ),
  );
}

@widgetbook.UseCase(name: 'Two acts, then the choice', type: SleepWave)
Widget sleepWave(BuildContext context) => const _Films();
