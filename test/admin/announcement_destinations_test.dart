import 'package:flutter_test/flutter_test.dart';
import 'package:forge_admin/forge_admin.dart';
import 'package:forge_core/forge_core.dart';
import 'package:good_night/admin/announcement_destinations.dart';
import 'package:good_night/admin/sounds/domain/sounds_overview.dart';
import 'package:good_night/admin/sounds/domain/sounds_usecases.dart';
import 'package:mocktail/mocktail.dart';

class _MockLoad extends Mock implements LoadSoundsOverview {}

class _MockOverview extends Mock implements SoundsOverview {}

void main() {
  const catalog = SoundCatalog(
    version: 5,
    main: 'night_garden',
    themes: [
      CatalogTheme(
        id: 'night_garden',
        name: 'Night garden',
        layers: [],
        inactive: [],
      ),
      CatalogTheme(id: 'storm', name: 'Storm', layers: [], inactive: []),
    ],
    layers: [],
  );

  setUpAll(() => registerFallbackValue(const NoParams()));

  test('themes match by name or id, ignoring case, in catalog order', () {
    expect(matchingThemes(catalog, ''), const [
      AnnouncementItem(
        id: 'night_garden',
        label: 'Night garden',
        detail: 'night_garden',
      ),
      AnnouncementItem(id: 'storm', label: 'Storm', detail: 'storm'),
    ]);
    expect(matchingThemes(catalog, ' STO').map((item) => item.id), ['storm']);
    expect(matchingThemes(catalog, 'T_GA').map((item) => item.id), [
      'night_garden',
    ]);
    expect(matchingThemes(null, ''), isEmpty);
  });

  test('the catalog is read once, and again after a failed read', () async {
    final load = _MockLoad();
    final overview = _MockOverview();
    when(() => overview.catalog).thenReturn(catalog);
    var reads = 0;
    when(() => load(any())).thenAnswer((_) async {
      reads++;
      return reads == 1 ? const Err(NetworkFailure()) : Ok(overview);
    });
    final search = catalogThemeSearch(load);
    expect((await search('')).failureOrNull, isA<NetworkFailure>());
    expect((await search('storm')).valueOrNull?.single.id, 'storm');
    expect((await search('')).valueOrNull, hasLength(2));
    expect(reads, 2);
  });
}
