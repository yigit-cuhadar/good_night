import 'package:forge_admin/forge_admin.dart';
import 'package:go_router/go_router.dart';

import 'sounds/sounds_section.dart';

abstract final class AdminRoutes {
  static const dashboard = '/dashboard';
  static const announcements = '/announcements';
}

/// The menu, in order.
final adminSections = [
  AdminSection(
    label: 'Dashboard',
    path: AdminRoutes.dashboard,
    route: GoRoute(
      path: AdminRoutes.dashboard,
      builder: (_, _) => const DashboardPage(),
    ),
  ),
  usersSection(group: 'People'),
  supportInboxSection(group: 'People'),
  AdminSection(
    group: 'People',
    label: 'Announcements',
    path: AdminRoutes.announcements,
    route: GoRoute(
      path: AdminRoutes.announcements,
      builder: (_, _) => const AnnouncementsPage(),
    ),
  ),
  soundsSection(group: 'Sounds'),
];

/// The GoodNight panel.
final adminPanel = AdminPanel(
  name: 'GoodNight',
  grantedBy: 'the forge’s tools/set_admin.sh',
  home: AdminRoutes.dashboard,
  sections: adminSections,
);
