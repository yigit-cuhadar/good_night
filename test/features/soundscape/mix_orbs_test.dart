import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:good_night/core/widgets/widgets.dart';
import 'package:good_night/features/soundscape/domain/soundscape.dart';
import 'package:good_night/features/soundscape/presentation/sound_mix_cubit.dart';
import 'package:good_night/features/soundscape/presentation/sound_mix_widgets.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/widgets/_harness.dart';
import 'fakes.dart';

class _MockCubit extends MockCubit<SoundMixState> implements SoundMixCubit {}

typedef G = SoundOrbsGeometry;

const _garden = SoundMix(
  theme: 'night_garden',
  layers: [
    SoundMixLayer(id: 'garden_pad', volume: .8),
    SoundMixLayer(id: 'crickets', volume: .4),
  ],
);

void main() {
  late _MockCubit cubit;
  late StreamController<SoundMixState> states;

  /// [MixOrbs] on [_garden] with its pad tapped, so its bar is open.
  Future<void> selectPad(WidgetTester tester) async {
    cubit = _MockCubit();
    states = StreamController<SoundMixState>();
    addTearDown(states.close);
    whenListen(
      cubit,
      states.stream,
      initialState: const SoundMixState(library: testLibrary, mix: _garden),
    );
    await tester.binding.setSurfaceSize(const Size(400, 700));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(
      gnHarness(
        BlocProvider<SoundMixCubit>.value(
          value: cubit,
          child: SizedBox.fromSize(size: G.size, child: const MixOrbs()),
        ),
        width: G.size.width,
      ),
    );
    final origin = tester.getTopLeft(find.byType(SoundOrbs));
    await tester.tapAt(origin + G.ringAt(0, 2));
    await _settle(tester);
    expect(find.byType(SoundLevelBar), findsOneWidget);
    expect(find.text('Garden pad'), findsNWidgets(2));
  }

  Future<void> emit(WidgetTester tester, SoundMixState state) async {
    states.add(state);
    await _settle(tester);
  }

  testWidgets('a volume change keeps the bar open', (tester) async {
    await selectPad(tester);
    await emit(
      tester,
      SoundMixState(
        library: testLibrary,
        mix: _garden.withVolume('garden_pad', .5),
      ),
    );
    expect(find.text('50%'), findsOneWidget);
  });

  testWidgets('another theme closes the bar', (tester) async {
    await selectPad(tester);
    await emit(
      tester,
      const SoundMixState(
        library: testLibrary,
        mix: SoundMix(
          theme: 'storm',
          layers: [SoundMixLayer(id: 'garden_pad', volume: .8)],
        ),
      ),
    );
    expect(find.byType(SoundLevelBar), findsNothing);
  });

  testWidgets('the layer leaving the ring closes the bar', (tester) async {
    await selectPad(tester);
    await emit(
      tester,
      const SoundMixState(
        library: testLibrary,
        mix: SoundMix(
          theme: 'night_garden',
          layers: [SoundMixLayer(id: 'crickets', volume: .4)],
        ),
      ),
    );
    expect(find.byType(SoundLevelBar), findsNothing);
  });

  testWidgets('no mix clears the selection for good', (tester) async {
    await selectPad(tester);
    await emit(tester, const SoundMixState(library: testLibrary));
    await emit(tester, const SoundMixState(library: testLibrary, mix: _garden));
    expect(find.byType(SoundLevelBar), findsNothing);
  });
}

/// The orbs float for ever, so the bar's switch is pumped through instead
/// of settled.
Future<void> _settle(WidgetTester tester) async {
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 400));
}
