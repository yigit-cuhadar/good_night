import 'package:good_night/core/mascot/puff.dart';
import 'package:good_night/core/widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import 'frame.dart';

Widget _ring(ListeningRing ring) =>
    frame(Center(child: ring), width: ListeningRingGeometry.size);

@widgetbook.UseCase(name: 'Listening · 42 dB', type: ListeningRing)
Widget listeningRingQuiet(BuildContext context) => _ring(
  ListeningRing(
    level: context.knobs.int.slider(
      label: 'Level (dB)',
      initialValue: 42,
      min: 0,
      max: 100,
    ),
    pulsing: true,
  ),
);

@widgetbook.UseCase(name: 'A loud sound · 68 dB', type: ListeningRing)
Widget listeningRingLoud(BuildContext context) =>
    _ring(const ListeningRing(level: 68, pulsing: true, puff: PuffState.happy));

@widgetbook.UseCase(name: "Done · the room's quiet level", type: ListeningRing)
Widget listeningRingDone(BuildContext context) =>
    _ring(const ListeningRing(level: 34, puff: PuffState.happy));

@widgetbook.UseCase(name: 'Refused', type: ListeningRing)
Widget listeningRingRefused(BuildContext context) =>
    _ring(const ListeningRing(pulsing: true, puff: PuffState.happy));

@widgetbook.UseCase(name: 'Before the ask', type: ListeningRing)
Widget listeningRingBeforeAsk(BuildContext context) =>
    _ring(const ListeningRing(pulsing: true, readout: false));
