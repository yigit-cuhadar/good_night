import 'package:material_ui/material_ui.dart';
import 'package:good_night/core/design/design.dart';
import 'package:good_night/core/widgets/widgets.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

Widget _padded(Widget child) => Padding(
  padding: const EdgeInsets.all(GnSpace.md),
  child: SizedBox(width: 358, child: child),
);

@widgetbook.UseCase(name: 'Permission off', type: GnBanner)
Widget permissionBanner(BuildContext context) => _padded(
  GnBanner(
    icon: GnIcons.mic,
    title: context.knobs.string(
      label: 'Title',
      initialValue: 'Microphone is off',
    ),
    message: 'Without it the night cannot be measured.',
    actionLabel: 'Turn on',
    onAction: () {},
  ),
);

@widgetbook.UseCase(name: 'Notice', type: GnBanner)
Widget noticeBanner(BuildContext context) => _padded(
  const GnBanner(
    icon: GnIcons.plug,
    title: 'Plug in the charger',
    message: 'Measuring all night uses a lot of battery.',
  ),
);

@widgetbook.UseCase(name: 'Good state', type: GnBanner)
Widget goodBanner(BuildContext context) => _padded(
  GnBanner.info(
    icon: GnIcons.check,
    iconColor: context.gn.success,
    message: 'Charging. You are set for the night.',
  ),
);

@widgetbook.UseCase(name: 'Info', type: GnBanner)
Widget infoBanner(BuildContext context) => _padded(
  GnBanner.info(
    message: context.knobs.string(
      label: 'Message',
      initialValue: 'Three more nights and Insights opens.',
    ),
  ),
);

@widgetbook.UseCase(name: 'Permission off · in Settings', type: GnBanner)
Widget settingsBanner(BuildContext context) => _padded(
  GnBanner.settings(
    icon: GnIcons.location,
    lead: 'Sun times are estimated.',
    message: 'Allow location for your own sunrise and sunset.',
    actionLabel: 'Allow location',
    onAction: () {},
  ),
);

@widgetbook.UseCase(
  name: 'Permission off · in Settings, notifications',
  type: GnBanner,
)
Widget notificationsSettingsBanner(BuildContext context) => _padded(
  GnBanner.settings(
    icon: GnIcons.bell,
    lead: 'Notifications are off:',
    message: 'Snooze and Stop only in the app.',
    actionLabel: 'Turn on',
    onAction: () {},
  ),
);

@widgetbook.UseCase(name: 'Morning light', type: GnBanner)
Widget morningLightBanner(BuildContext context) => _padded(
  GnBanner.info(
    icon: GnIcons.sunrise,
    iconColor: context.gn.accent,
    lead: 'Sunrise at 07:39.',
    message: 'Ten minutes of daylight soon after helps you sleep tonight.',
  ),
);

@widgetbook.UseCase(name: 'Waiting · Insights', type: GnBanner)
Widget waitingBanner(BuildContext context) => _padded(
  const GnBanner(
    icon: GnIcons.moon,
    title: 'Two more nights',
    message: 'Your first week shows here after three nights.',
  ),
);
