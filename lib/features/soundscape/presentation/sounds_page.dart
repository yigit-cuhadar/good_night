import '../../analytics/domain/analytics.dart';

import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/router.dart';
import '../../../core/design/design.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/mascot/puff.dart';
import '../../../core/scene/top_bar_fade.dart';
import '../../../core/widgets/widgets.dart';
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
      child: BlocBuilder<SoundMixCubit, SoundMixState>(
        builder: (context, state) {
          final c = context.gn;
          final top = MediaQuery.paddingOf(context).top;
          return Stack(
            fit: StackFit.expand,
            children: [
              mixScene(state),
              const Positioned(left: 0, right: 0, top: 0, child: TopBarFade()),
              if (state.failed)
                Center(
                  child: GnStatusView.empty(
                    art: const Puff(state: PuffState.idle, size: 120),
                    title: context.l10n.soundscapePageFailedTitle,
                    message: context.l10n.soundscapePageFailedMessage,
                  ),
                )
              else ...[
                // The orbs end above the controls and their highest stays
                // under the chips: on a short screen they shrink instead.
                Positioned.fill(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      SizedBox(height: top + 34),
                      Expanded(
                        child: LayoutBuilder(
                          builder: (context, box) => Stack(
                            clipBehavior: Clip.none,
                            children: [
                              Positioned(
                                left: 0,
                                right: 0,
                                top: MixOrbs.topIn(
                                  box,
                                  SoundOrbsGeometry.headroom,
                                ),
                                bottom: 0,
                                child: const MixOrbs(),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const MixControls(onScene: true),
                    ],
                  ),
                ),
                // The chips follow the title, so large text pushes them
                // down instead of under it.
                Positioned(
                  left: 0,
                  right: 0,
                  top: top + 6,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Padding(
                        padding: const EdgeInsetsDirectional.only(
                          start: 22,
                          end: 18,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              context.l10n.soundscapePageLabel,
                              style: GnType.label.copyWith(
                                color: c.inkMuted,
                                letterSpacing: 1,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              state.title ?? '',
                              style: GnType.hero.copyWith(color: c.ink),
                            ),
                          ],
                        ),
                      ),
                      // The 38 high chips, in their 44 high targets, end
                      // above the orbs' highest.
                      const SizedBox(height: 12),
                      const ThemeChips(onScene: true),
                    ],
                  ),
                ),
              ],
            ],
          );
        },
      ),
    ),
  );
}
