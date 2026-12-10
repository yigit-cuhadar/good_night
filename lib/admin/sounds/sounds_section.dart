import 'package:forge_admin/forge_admin.dart';
import 'package:go_router/go_router.dart';

import 'presentation/sounds_page.dart';

/// The menu's Sounds and model page. Needs `SoundsModule`.
AdminSection soundsSection({String? group}) => AdminSection(
  group: group,
  label: 'Sounds and model',
  path: SoundsPage.path,
  route: GoRoute(path: SoundsPage.path, builder: (_, _) => const SoundsPage()),
);
