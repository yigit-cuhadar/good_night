import 'package:forge_admin/forge_admin.dart';

import 'sounds/sounds_section.dart';

/// The menu, in order.
final adminSections = [
  usersSection(group: 'People'),
  supportInboxSection(group: 'People'),
  soundsSection(group: 'Sounds'),
];

/// The GoodNight panel.
final adminPanel = AdminPanel(
  name: 'GoodNight',
  grantedBy: 'the forge’s tools/set_admin.sh',
  home: '/users',
  sections: adminSections,
);
