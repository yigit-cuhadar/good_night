import 'package:good_night/core/design/design.dart';
import 'package:good_night/core/widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import 'frame.dart';

const _gardenRing = [
  SoundOrb(id: 'pad', label: 'Ambient pad', icon: GnIcons.pad, volume: .85),
  SoundOrb(id: 'rain', label: 'Light rain', icon: GnIcons.rain, volume: .45),
  SoundOrb(
    id: 'forest',
    label: 'Night forest',
    icon: GnIcons.forest,
    volume: .4,
  ),
];

const _gardenOthers = [
  SoundOrb(id: 'piano', label: 'Soft piano', icon: GnIcons.piano),
  SoundOrb(id: 'kalimba', label: 'Kalimba', icon: GnIcons.kalimba),
  SoundOrb(id: 'fire', label: 'Fireplace', icon: GnIcons.fire),
  SoundOrb(id: 'ocean', label: 'Ocean', icon: GnIcons.waves),
  SoundOrb(id: 'owl', label: 'Owl', icon: GnIcons.owl),
  SoundOrb(id: 'noise', label: 'Brown noise', icon: GnIcons.noiseLayer),
];

@widgetbook.UseCase(name: 'Night garden · drag and pinch', type: SoundOrbs)
Widget soundOrbsGarden(BuildContext context) => frame(
  const _Mixer(ring: _gardenRing, others: _gardenOthers),
  width: SoundOrbsGeometry.size.width,
);

@widgetbook.UseCase(name: 'Six layers in the ring', type: SoundOrbs)
Widget soundOrbsFull(BuildContext context) => frame(
  _Mixer(
    ring: [
      ..._gardenRing,
      for (final orb in _gardenOthers.take(3))
        SoundOrb(id: orb.id, label: orb.label, icon: orb.icon, volume: .6),
    ],
    others: _gardenOthers.skip(3).toList(),
  ),
  width: SoundOrbsGeometry.size.width,
);

@widgetbook.UseCase(name: 'Noise · every noise layer', type: SoundOrbs)
Widget soundOrbsNoise(BuildContext context) => frame(
  const _Mixer(
    ring: [
      SoundOrb(
        id: 'brown',
        label: 'Brown noise',
        icon: GnIcons.noiseLayer,
        volume: .8,
      ),
      SoundOrb(id: 'fan', label: 'Fan', icon: GnIcons.fan, volume: .4),
    ],
    others: [
      SoundOrb(id: 'white', label: 'White noise', icon: GnIcons.whiteNoise),
      SoundOrb(id: 'pink', label: 'Pink noise', icon: GnIcons.pinkNoise),
      SoundOrb(id: 'heavy', label: 'Heavy rain', icon: GnIcons.heavyRain),
      SoundOrb(id: 'rain', label: 'Light rain', icon: GnIcons.rain),
      SoundOrb(id: 'ocean', label: 'Ocean', icon: GnIcons.waves),
      SoundOrb(id: 'wind', label: 'Wind', icon: GnIcons.wind),
    ],
  ),
  width: SoundOrbsGeometry.size.width,
);

/// [SoundOrbs] that keep what is dragged and pinched, as the mixer does.
class _Mixer extends StatefulWidget {
  const _Mixer({required this.ring, required this.others});

  final List<SoundOrb> ring;
  final List<SoundOrb> others;

  @override
  State<_Mixer> createState() => _MixerState();
}

class _MixerState extends State<_Mixer> {
  late var _ring = widget.ring;
  late var _others = widget.others;

  SoundOrb _at(SoundOrb orb, double volume) =>
      SoundOrb(id: orb.id, label: orb.label, icon: orb.icon, volume: volume);

  @override
  Widget build(BuildContext context) => SoundOrbs(
    ring: _ring,
    floating: _others,
    addedVolume: .5,
    onAdd: (id) => setState(() {
      final orb = _others.firstWhere((o) => o.id == id);
      _others = [..._others]..remove(orb);
      _ring = [..._ring, _at(orb, .5)];
    }),
    onRemove: (id) => setState(() {
      final orb = _ring.firstWhere((o) => o.id == id);
      _ring = [..._ring]..remove(orb);
      _others = [..._others, orb];
    }),
    onVolume: (id, volume) => setState(() {
      _ring = [for (final orb in _ring) orb.id == id ? _at(orb, volume) : orb];
    }),
  );
}
