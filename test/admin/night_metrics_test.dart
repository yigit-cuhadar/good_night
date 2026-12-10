import 'package:flutter_test/flutter_test.dart';
import 'package:forge_admin/forge_admin.dart';
import 'package:good_night/admin/night_metrics.dart';

void main() {
  const metrics = NightMetrics();

  test('adds nights per active user as a count, Health as a share', () {
    expect(
      [for (final tile in metrics.tiles) (tile.name, tile.kind)],
      [
        ('nightsPerActiveUser', TileKind.count),
        ('nightsWithHealth', TileKind.share),
      ],
    );
  });

  test('reads the nights section as nightMetrics writes it', () {
    expect(
      metrics.sections({
        'nights': {
          'nightsKept': 1200,
          'nightsPerActiveUser': 2.5,
          'sources': {
            'phone': {'nights': 600, 'share': 0.5},
            'health': {'nights': 300, 'share': 0.25},
            'merged': {'nights': 150, 'share': 0.125},
            'manual': {'nights': 150, 'share': 0.125},
          },
        },
      }),
      const [
        FactSection('Nights', [
          ('Nights kept', '1,200'),
          ('Per active user', '2.5'),
          ('From the phone', '600 · 50%'),
          ('From Health', '300 · 25%'),
          ('Phone and Health merged', '150 · 12.5%'),
          ('Entered by hand', '150 · 12.5%'),
        ]),
      ],
    );
  });

  test('reads a missing or odd field as unknown', () {
    expect(
      metrics.sections({
        'nights': {
          'nightsKept': 0,
          'nightsPerActiveUser': null,
          'sources': {
            'phone': {'nights': 0, 'share': null},
            'health': 'x',
          },
        },
      }),
      const [
        FactSection('Nights', [
          ('Nights kept', '0'),
          ('Per active user', '—'),
          ('From the phone', '0 · —'),
          ('From Health', '— · —'),
          ('Phone and Health merged', '— · —'),
          ('Entered by hand', '— · —'),
        ]),
      ],
    );
  });
}
