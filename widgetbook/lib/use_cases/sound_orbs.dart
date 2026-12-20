import 'package:good_night/core/design/design.dart';
import 'package:good_night/core/widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import 'frame.dart';

const _gardenRing = [
  SoundOrb(id: 'pad', label: 'Garden pad', icon: GnIcons.pad, volume: .85),
  SoundOrb(
    id: 'crickets',
    label: 'Crickets',
    icon: GnIcons.cricket,
    volume: .45,
  ),
  SoundOrb(
    id: 'fountain',
    label: 'Garden fountain',
    icon: GnIcons.fountain,
    volume: .4,
  ),
  SoundOrb(
    id: 'chimes',
    label: 'Wind chimes',
    icon: GnIcons.windChimes,
    volume: .3,
  ),
  // A scatter sound: its level bar has the frequency row.
  SoundOrb(
    id: 'owl',
    label: 'Distant owl',
    icon: GnIcons.owl,
    volume: .35,
    frequency: 3,
  ),
];

const _gardenOthers = [
  SoundOrb(id: 'frogs', label: 'Pond frogs', icon: GnIcons.frog),
];

@widgetbook.UseCase(
  name: 'Night garden · drag, pinch and how often',
  type: SoundOrbs,
)
Widget soundOrbsGarden(BuildContext context) => frame(
  const _Mixer(ring: _gardenRing, others: _gardenOthers),
  width: SoundOrbsGeometry.size.width,
);

@widgetbook.UseCase(
  name: 'Still room · its own sounds off by default, and All sounds',
  type: SoundOrbs,
)
Widget soundOrbsStillRoom(BuildContext context) => frame(
  const _Mixer(
    ring: [
      SoundOrb(
        id: 'brown',
        label: 'Brown noise',
        icon: GnIcons.noiseLayer,
        volume: .8,
      ),
    ],
    others: [
      SoundOrb(id: 'pink', label: 'Pink noise', icon: GnIcons.pinkNoise),
      SoundOrb(id: 'white', label: 'White noise', icon: GnIcons.whiteNoise),
      SoundOrb(id: 'fan', label: 'Room fan', icon: GnIcons.fan),
    ],
  ),
  width: SoundOrbsGeometry.size.width,
);

@widgetbook.UseCase(
  name: 'Rainy cabin in German · a name over a loud orb opens the ring',
  type: SoundOrbs,
)
Widget soundOrbsLongNames(BuildContext context) => frame(
  const _Mixer(
    ring: [
      SoundOrb(
        id: 'roof',
        label: 'Regen auf dem Dach',
        icon: GnIcons.rain,
        volume: .9,
      ),
      SoundOrb(id: 'fire', label: 'Kaminfeuer', icon: GnIcons.fire, volume: 1),
      SoundOrb(
        id: 'drips',
        label: 'Tropfen von der Traufe',
        icon: GnIcons.eaveDrips,
        volume: .25,
      ),
    ],
    others: [
      SoundOrb(id: 'thunder', label: 'Fernes Donnern', icon: GnIcons.thunder),
    ],
  ),
  width: SoundOrbsGeometry.size.width,
);

@widgetbook.UseCase(
  name: 'the library · in the mix, not, one downloading',
  type: LibraryOrb,
)
Widget libraryOrbs(BuildContext context) =>
    frame(_library(full: false), width: SoundOrbsGeometry.size.width);

@widgetbook.UseCase(name: 'the library · the mix full', type: LibraryOrb)
Widget libraryOrbsFull(BuildContext context) =>
    frame(_library(full: true), width: SoundOrbsGeometry.size.width);

Widget _library({required bool full}) {
  LibraryOrb orb(
    String label,
    GnIconData icon, {
    bool inMix = false,
    double? waiting,
  }) => LibraryOrb(
    label: label,
    icon: icon,
    inMix: inMix,
    waiting: waiting,
    dimmed: full && !inMix,
    onTap: () {},
  );
  return Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    spacing: 14,
    children: [
      if (full)
        const GnBanner.info(
          lead: 'Your mix is full.',
          message:
              'It holds 9 sounds: take one out of the ring to add another.',
        ),
      const GnSectionLabel('Ocean shore'),
      Wrap(
        spacing: 4,
        runSpacing: 12,
        children: [
          orb('Slow waves', GnIcons.waves, inMix: true),
          orb('Sea breeze', GnIcons.wind, inMix: full),
          if (full)
            orb('Harbour creaks', GnIcons.boat)
          else
            orb('Harbour creaks', GnIcons.boat, waiting: .45),
          orb('Buoy bell', GnIcons.buoyBell),
        ],
      ),
      const GnSectionLabel('Still room'),
      Wrap(
        spacing: 4,
        runSpacing: 12,
        children: [
          orb('Brown noise', GnIcons.noiseLayer, inMix: full),
          orb('Pink noise', GnIcons.pinkNoise),
          orb('White noise', GnIcons.whiteNoise),
          orb('Room fan', GnIcons.fan),
        ],
      ),
    ],
  );
}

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

  SoundOrb _at(SoundOrb orb, {double? volume, int? frequency}) => SoundOrb(
    id: orb.id,
    label: orb.label,
    icon: orb.icon,
    volume: volume ?? orb.volume,
    frequency: frequency ?? orb.frequency,
  );

  String? _selected;

  @override
  Widget build(BuildContext context) {
    final selected = _ring.where((o) => o.id == _selected).firstOrNull;
    return SizedBox.fromSize(
      size: SoundOrbsGeometry.size,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned.fill(child: _orbs()),
          if (selected != null)
            Positioned(
              left: GnSpace.gutter,
              right: GnSpace.gutter,
              bottom: GnSpace.sm,
              child: SoundLevelBar(
                orb: selected,
                onChanged: (volume) => _setVolume(selected.id, volume),
                onFrequency: (frequency) => setState(() {
                  _ring = [
                    for (final orb in _ring)
                      orb.id == selected.id
                          ? _at(orb, frequency: frequency)
                          : orb,
                  ];
                }),
              ),
            ),
        ],
      ),
    );
  }

  void _setVolume(String id, double volume) => setState(() {
    _ring = [
      for (final orb in _ring) orb.id == id ? _at(orb, volume: volume) : orb,
    ];
  });

  Widget _orbs() => SoundOrbs(
    ring: _ring,
    floating: _others,
    addedVolume: .5,
    onAdd: (id) => setState(() {
      final orb = _others.firstWhere((o) => o.id == id);
      _others = [..._others]..remove(orb);
      _ring = [..._ring, _at(orb, volume: .5)];
    }),
    onRemove: (id) => setState(() {
      if (id == _selected) _selected = null;
      final orb = _ring.firstWhere((o) => o.id == id);
      _ring = [..._ring]..remove(orb);
      _others = [..._others, orb];
    }),
    onVolume: _setVolume,
    selected: _selected,
    onSelect: (id) => setState(() => _selected = id),
    onAllSounds: () {},
  );
}
