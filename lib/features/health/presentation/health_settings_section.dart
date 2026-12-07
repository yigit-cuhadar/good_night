import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/design/design.dart';
import '../../../core/widgets/widgets.dart';
import '../../tracked_night/presentation/night_figures.dart';
import '../domain/health_usecases.dart';
import 'health_settings_cubit.dart';

/// Settings › Health (W1 A, W2 A): one row saying where the import stands,
/// opening a sheet that lists what is read and connects the health store,
/// or opens its app. Nothing on a device without a health store.
class HealthSettingsSection extends StatelessWidget {
  const HealthSettingsSection({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => sl<HealthSettingsCubit>()..start(),
    child: BlocConsumer<HealthSettingsCubit, HealthSettingsState>(
      listenWhen: (before, now) =>
          now.failure != null && now.failure != before.failure,
      listener: (context, _) => showGnSnackbar(
        context,
        'Could not reach $healthSourceName.',
        error: true,
      ),
      builder: (context, state) {
        final link = state.status?.link;
        if (link == null || link == HealthLink.unsupported) {
          return const SizedBox.shrink();
        }
        return Padding(
          padding: const EdgeInsets.only(bottom: GnSpace.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              GnSectionLabel(healthSourceName),
              const SizedBox(height: GnSpace.sm),
              GnListCard(
                children: [
                  GnListRow(
                    icon: GnIcons.heart,
                    title: healthSourceName,
                    subtitle: 'Nights from your watch',
                    value: switch (link) {
                      HealthLink.notInstalled => 'Not installed',
                      HealthLink.off => 'Off',
                      HealthLink.noData => 'No data yet',
                      HealthLink.reading || HealthLink.unsupported => 'Reading',
                    },
                    onTap: () => _showSheet(context),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    ),
  );

  static Future<void> _showSheet(BuildContext context) {
    final cubit = context.read<HealthSettingsCubit>();
    return presentGnSheet<void>(
      context,
      builder: (sheetContext) => BlocProvider.value(
        value: cubit,
        child: BlocBuilder<HealthSettingsCubit, HealthSettingsState>(
          builder: (sheetContext, state) => HealthSheet(
            state: state,
            onClose: () => Navigator.pop(sheetContext),
            onConnect: cubit.connect,
            onOpenApp: cubit.openHealthApp,
          ),
        ),
      ),
    );
  }
}

/// The sheet of Settings › Health for [state]: what is read and Connect
/// when off; why nothing came and the way to the health store's app when
/// connected without data; the last read when nights come in.
class HealthSheet extends StatelessWidget {
  const HealthSheet({
    super.key,
    required this.state,
    required this.onClose,
    required this.onConnect,
    required this.onOpenApp,
  });

  final HealthSettingsState state;
  final VoidCallback onClose;
  final VoidCallback onConnect;
  final VoidCallback onOpenApp;

  static bool get _ios => defaultTargetPlatform == TargetPlatform.iOS;

  static String get _openLabel =>
      _ios ? 'Open the Health app' : 'Open Health Connect';

  @override
  Widget build(BuildContext context) {
    final c = context.gn;
    final note = GnType.bodySm.copyWith(color: c.inkMuted);
    final status = state.status;
    final link = status?.link ?? HealthLink.off;
    final reads = GnListCard(
      children: [
        const GnListRow(icon: GnIcons.moon, title: 'Sleep and its stages'),
        const GnListRow(icon: GnIcons.heart, title: 'Heart rate and HRV'),
        const GnListRow(
          icon: GnIcons.info,
          title: 'Breathing rate and blood oxygen',
        ),
        // Health Connect has no wrist temperature.
        if (_ios)
          const GnListRow(icon: GnIcons.sun, title: 'Wrist temperature'),
        const GnListRow(icon: GnIcons.movement, title: 'Steps and workouts'),
      ],
    );
    final onlyReads = Text(
      'GoodNight only reads. It never writes to $_healthShort.',
      style: note,
    );
    return switch (link) {
      HealthLink.notInstalled => GnBottomSheet(
        title: healthSourceName,
        message: 'Health Connect is not on this phone yet.',
        onClose: onClose,
        actionLabel: 'Get Health Connect',
        onAction: onOpenApp,
        child: reads,
      ),
      HealthLink.noData => GnBottomSheet(
        title: healthSourceName,
        message: 'Nothing has come from $_healthShort yet.',
        onClose: onClose,
        actionLabel: _openLabel,
        onAction: onOpenApp,
        child: Text(
          _ios
              ? "iOS doesn't tell apps what you allowed. If you allowed "
                    "sleep, your watch's next night shows up here in the "
                    'morning. If nothing comes, turn GoodNight on in the '
                    'Health app.'
              : "If your watch's app writes sleep to Health Connect, its "
                    'next night shows up here in the morning.',
          style: GnType.body.copyWith(color: c.ink),
        ),
      ),
      HealthLink.reading => GnBottomSheet(
        title: healthSourceName,
        message: _lastRead(context, status!),
        onClose: onClose,
        actionLabel: _openLabel,
        onAction: onOpenApp,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: GnSpace.sm,
          children: [reads, onlyReads],
        ),
      ),
      HealthLink.off || HealthLink.unsupported => GnBottomSheet(
        title: healthSourceName,
        message:
            'Nights from your watch come in each morning with their '
            'stages, and with them:',
        onClose: onClose,
        // Android after a refusal: Health Connect may no longer ask.
        actionLabel: !_ios && (status?.state.connected ?? false)
            ? _openLabel
            : 'Connect $healthSourceName',
        onAction: state.busy
            ? null
            : !_ios && (status?.state.connected ?? false)
            ? onOpenApp
            : onConnect,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: GnSpace.sm,
          children: [
            reads,
            onlyReads,
            Text(
              _ios ? 'iOS asks next.' : 'Health Connect asks next.',
              style: note,
            ),
          ],
        ),
      ),
    };
  }

  static String get _healthShort => _ios ? 'Health' : 'Health Connect';

  /// "Last night from Apple Watch, read at 07:02."
  static String _lastRead(BuildContext context, HealthStatus status) {
    final at = status.state.lastReadAt?.toLocal();
    final source = status.state.lastSource ?? healthSourceName;
    return at == null
        ? 'Last night from $source.'
        : 'Last night from $source, read at ${formatClock(context, at)}.';
  }
}
