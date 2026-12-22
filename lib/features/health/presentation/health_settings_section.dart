import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/design/design.dart';
import '../../../core/l10n/l10n.dart';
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
        context.l10n.healthNotReached(healthSourceName),
        kind: GnSnackbarKind.error,
      ),
      builder: (context, state) {
        final l10n = context.l10n;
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
                    subtitle: l10n.healthRowSubtitle,
                    value: switch (link) {
                      HealthLink.notInstalled => l10n.healthNotInstalled,
                      HealthLink.off => l10n.healthOff,
                      HealthLink.noData => l10n.healthNoData,
                      HealthLink.reading ||
                      HealthLink.unsupported => l10n.healthReading,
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

  @override
  Widget build(BuildContext context) {
    final c = context.gn;
    final l10n = context.l10n;
    final openLabel = _ios
        ? l10n.healthOpenHealthApp
        : l10n.healthOpenHealthConnect;
    final note = GnType.bodySm.copyWith(color: c.inkMuted);
    final status = state.status;
    final link = status?.link ?? HealthLink.off;
    final reads = GnListCard(
      children: [
        GnListRow(icon: GnIcons.moon, title: l10n.healthReadsSleep),
        GnListRow(icon: GnIcons.heart, title: l10n.healthReadsHeart),
        GnListRow(icon: GnIcons.info, title: l10n.healthReadsBreathing),
        // Health Connect has no wrist temperature.
        if (_ios)
          GnListRow(icon: GnIcons.sun, title: l10n.healthReadsTemperature),
        GnListRow(icon: GnIcons.movement, title: l10n.healthReadsActivity),
      ],
    );
    final onlyReads = Text(
      _ios ? l10n.healthOnlyReadsHealth : l10n.healthOnlyReadsHealthConnect,
      style: note,
    );
    return switch (link) {
      HealthLink.notInstalled => GnBottomSheet(
        title: healthSourceName,
        message: l10n.healthConnectNotInstalled,
        onClose: onClose,
        actionLabel: l10n.healthGetHealthConnect,
        onAction: onOpenApp,
        child: reads,
      ),
      HealthLink.noData => GnBottomSheet(
        title: healthSourceName,
        message: _ios
            ? l10n.healthNothingFromHealth
            : l10n.healthNothingFromHealthConnect,
        onClose: onClose,
        actionLabel: openLabel,
        onAction: onOpenApp,
        child: Text(
          _ios ? l10n.healthNoDataIos : l10n.healthNoDataAndroid,
          style: GnType.body.copyWith(color: c.ink),
        ),
      ),
      HealthLink.reading => GnBottomSheet(
        title: healthSourceName,
        message: _lastRead(context, status!),
        onClose: onClose,
        actionLabel: openLabel,
        onAction: onOpenApp,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: GnSpace.sm,
          children: [reads, onlyReads],
        ),
      ),
      HealthLink.off || HealthLink.unsupported => GnBottomSheet(
        title: healthSourceName,
        message: l10n.healthOffMessage,
        onClose: onClose,
        // Android after a refusal: Health Connect may no longer ask.
        actionLabel: !_ios && (status?.state.connected ?? false)
            ? openLabel
            : l10n.healthConnect(healthSourceName),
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
              _ios ? l10n.healthIosAsksNext : l10n.healthHealthConnectAsksNext,
              style: note,
            ),
          ],
        ),
      ),
    };
  }

  /// "Last night from Apple Watch, read at 07:02."
  static String _lastRead(BuildContext context, HealthStatus status) {
    final at = status.state.lastReadAt?.toLocal();
    final source = status.state.lastSource ?? healthSourceName;
    return at == null
        ? context.l10n.healthLastNight(source)
        : context.l10n.healthLastNightReadAt(source, formatClock(context, at));
  }
}
