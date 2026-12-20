import '../../analytics/domain/analytics.dart';

import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/router.dart';
import 'mix_stage.dart';
import 'sound_mix_cubit.dart';
import 'sound_mix_widgets.dart';

/// The Sounds tab (GoodNight Studio › Sounds): the theme's scene, the
/// theme chips, the mix as orbs, and the timer, play or stop, and Save mix
/// under them.
///
/// With a [theme] (a catalog theme's id, `Routes.soundsTheme`, an
/// announcement's link) it picks that theme's chip once loaded, as a tap on
/// it would, then drops the id from the location, so the same link opens
/// it again later.
class SoundsPage extends StatefulWidget {
  const SoundsPage({super.key, this.theme});

  final String? theme;

  @override
  State<SoundsPage> createState() => _SoundsPageState();
}

class _SoundsPageState extends State<SoundsPage> {
  late final _cubit = sl<SoundMixCubit>(param1: SoundPlace.sounds);
  late final Future<void> _loaded;

  @override
  void initState() {
    super.initState();
    _loaded = _cubit.load();
    _pick(widget.theme);
  }

  @override
  void didUpdateWidget(SoundsPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.theme != oldWidget.theme) _pick(widget.theme);
  }

  void _pick(String? theme) {
    if (theme == null) return;
    unawaited(
      _loaded.then((_) {
        if (!mounted) return;
        _cubit.pickTheme(theme);
        final router = GoRouter.of(context);
        final location = router.routeInformationProvider.value.uri;
        if (location.queryParameters['theme'] == theme) {
          router.go(Routes.sounds);
        }
      }),
    );
  }

  @override
  void dispose() {
    unawaited(_cubit.close());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => BlocProvider.value(
    value: _cubit,
    child: MixNotices(
      child: MixStage(
        titleTop: MediaQuery.paddingOf(context).top + 6,
        topBarFade: true,
      ),
    ),
  );
}
