import 'package:forge_admin/forge_admin.dart';
import 'package:forge_core/forge_core.dart';

import 'sounds/domain/sounds_overview.dart';
import 'sounds/domain/sounds_usecases.dart';

/// The screens a pushed announcement can open besides Tonight (the form's
/// default, sending no link), by the app's paths (`Routes`, not imported:
/// the panel stays clear of the app's pages; a test pins them), as the app
/// opens them (`announcementDestination` in `lib/app/announcement_taps.dart`).
/// The form adds a custom path, which the app opens only when it is one of
/// these. [themes] finds a theme of the published catalog.
List<AnnouncementDestination> announcementDestinations({
  required AnnouncementItemSearch themes,
}) => [
  const AnnouncementDestination('Journal', '/journal'),
  const AnnouncementDestination('Insights', '/insights'),
  const AnnouncementDestination('Sounds', '/sounds'),
  const AnnouncementDestination('Settings', '/settings'),
  const AnnouncementDestination('Paywall (users without Premium)', '/paywall'),
  AnnouncementDestination.item(
    'A sound theme',
    itemLabel: 'Theme',
    search: themes,
    path: soundThemeLink,
  ),
];

/// The Sounds tab with the catalog theme [id] picked.
String soundThemeLink(String id) =>
    Uri(path: '/sounds', queryParameters: {'theme': id}).toString();

/// The published catalog's themes whose name or id holds [query], ignoring
/// case, in catalog order.
List<AnnouncementItem> matchingThemes(SoundCatalog? catalog, String query) {
  final needle = query.trim().toLowerCase();
  return [
    for (final theme in catalog?.themes ?? const <CatalogTheme>[])
      if (theme.name.toLowerCase().contains(needle) ||
          theme.id.toLowerCase().contains(needle))
        AnnouncementItem(id: theme.id, label: theme.name, detail: theme.id),
  ];
}

/// Searches the published catalog's themes, read once through the Sounds
/// and model page's overview ([load]) and kept for the panel's session; a
/// failed read is tried again by the next search. A catalog published
/// since shows after the panel is reloaded.
AnnouncementItemSearch catalogThemeSearch(LoadSoundsOverview load) {
  Future<Result<SoundCatalog?>>? catalog;
  return (query) async {
    final read = await (catalog ??= load(const NoParams())
        .then((result) => result.map((overview) => overview.catalog)));
    if (!read.isOk) catalog = null;
    return read.map((catalog) => matchingThemes(catalog, query));
  };
}
