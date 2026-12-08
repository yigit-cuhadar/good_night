import 'package:good_night/core/mascot/puff.dart';
import 'package:good_night/core/widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import 'frame.dart';

Widget _ring(ListeningRing ring, {bool kinds = true}) => frame(
  Center(child: ring),
  width: kinds ? ListeningRingGeometry.kindsWidth : ListeningRingGeometry.size,
);

@widgetbook.UseCase(name: 'Listening', type: ListeningRing)
Widget listeningRingListening(BuildContext context) => _ring(
  ListeningRing(
    pulsing: true,
    resting: context.knobs.boolean(label: 'Resting level', initialValue: true),
    kinds: {
      for (final sound in GnSound.values)
        if (context.knobs.boolean(
          label: '${sound.name} heard',
          initialValue: sound == GnSound.cough,
        ))
          sound,
    },
  ),
);

@widgetbook.UseCase(name: 'A sound heard · noise', type: ListeningRing)
Widget listeningRingNoise(BuildContext context) => _ring(
  const ListeningRing(
    pulsing: true,
    resting: true,
    puff: PuffState.happy,
    kinds: {GnSound.noise},
  ),
);

@widgetbook.UseCase(name: 'Refused', type: ListeningRing)
Widget listeningRingRefused(BuildContext context) =>
    _ring(const ListeningRing(pulsing: true, puff: PuffState.happy, kinds: {}));

@widgetbook.UseCase(name: 'Before the ask', type: ListeningRing)
Widget listeningRingBeforeAsk(BuildContext context) =>
    _ring(const ListeningRing(pulsing: true), kinds: false);
