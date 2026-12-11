import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/design/design.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/widgets/widgets.dart';
import '../domain/app_language.dart';
import 'language_settings_cubit.dart';

/// Settings › Language: the phone's language, with the one it gives now
/// under it, then every language the app has, each in itself; the picked
/// one is ticked and a tap picks at once.
class LanguagePage extends StatelessWidget {
  const LanguagePage({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => sl<LanguageSettingsCubit>()..start(),
    child: BlocConsumer<LanguageSettingsCubit, LanguageSettingsState>(
      listenWhen: (before, now) =>
          now.failure != null && now.failure != before.failure,
      listener: (context, _) =>
          showGnSnackbar(context, context.l10n.languageSaveFailed, error: true),
      builder: (context, state) {
        final l10n = context.l10n;
        final picked = state.language;
        final cubit = context.read<LanguageSettingsCubit>();
        return Scaffold(
          body: SafeArea(
            child: Column(
              children: [
                GnTopBar(title: l10n.languageTitle, onLeading: context.pop),
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.fromLTRB(
                      GnSpace.gutter,
                      GnSpace.xs,
                      GnSpace.gutter,
                      GnSpace.lg,
                    ),
                    children: [
                      GnListCard(
                        children: [
                          for (final language in offeredLanguages())
                            GnListRow(
                              title: language == AppLanguage.automatic
                                  ? l10n.languagePhone
                                  : language.ownName,
                              subtitle: language == AppLanguage.automatic
                                  ? shownLanguage(language).ownName
                                  : null,
                              onTap: picked == null
                                  ? null
                                  : () => cubit.pick(language),
                              trailing: language == picked
                                  ? GnIcon(
                                      GnIcons.check,
                                      size: 20,
                                      color: context.gn.accent,
                                    )
                                  : const SizedBox.shrink(),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    ),
  );
}
