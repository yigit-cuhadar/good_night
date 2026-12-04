import 'dart:async';

import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/router.dart';
import '../../../core/design/design.dart';
import '../../../core/widgets/widgets.dart';
import 'tonight_moment.dart';

/// The Tonight tab: the scene and Puff for the time of day. Until the night
/// can be tracked (feature 7) its body is the empty state.
class TonightPage extends StatefulWidget {
  const TonightPage({super.key});

  @override
  State<TonightPage> createState() => _TonightPageState();
}

class _TonightPageState extends State<TonightPage> {
  late TonightMoment _moment = TonightMoment.at(DateTime.now());
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _scheduleNextMinute();
  }

  void _scheduleNextMinute() {
    final now = DateTime.now();
    _timer = Timer(Duration(seconds: 60 - now.second), () {
      setState(() => _moment = TonightMoment.at(DateTime.now()));
      _scheduleNextMinute();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SceneHeader.home(
          phase: _moment.phase,
          eyebrow: _moment.weekday,
          title: _moment.greeting,
          puff: _moment.puff,
          onSettings: () => context.push(Routes.settings),
        ),
        // Scrolls when large text leaves too little room under the scene.
        Expanded(
          child: LayoutBuilder(
            builder: (context, box) => SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: box.maxHeight),
                child: const Center(
                  child: Padding(
                    padding: EdgeInsets.all(GnSpace.md),
                    child: GnStatusView.empty(
                      title: 'No nights yet',
                      message: 'Start tonight and the first report is here in the morning.',
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
