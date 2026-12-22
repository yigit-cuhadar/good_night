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
/// under it, then every language the app has, each in itself, as Choice
/// rows (Studio › Settings · Language); a tap picks at once.
class LanguagePage extends StatelessWidget {
  const LanguagePage({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => sl<LanguageSettingsCubit>()..start(),
    child: BlocConsumer<LanguageSettingsCubit, LanguageSettingsState>(
      listenWhen: (before, now) =>
          now.failure != null && now.failure != before.failure,
      listener: (context, _) => showGnSnackbar(
        context,
        context.l10n.languageSaveFailed,
        kind: GnSnackbarKind.error,
      ),
      builder: (context, state) {
        final l10n = context.l10n;
        final picked = state.language;
        final cubit = context.read<LanguageSettingsCubit>();
        final languages = offeredLanguages();
        return Scaffold(
          body: SafeArea(
            child: Column(
              children: [
                GnTopBar(title: l10n.languageTitle, onLeading: context.pop),
                Expanded(
                  child: ListView.separated(
                    padding: const EdgeInsets.fromLTRB(
                      GnSpace.gutter,
                      GnSpace.md,
                      GnSpace.gutter,
                      GnSpace.lg,
                    ),
                    itemCount: languages.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 9),
                    itemBuilder: (context, index) {
                      final language = languages[index];
                      final automatic = language == AppLanguage.automatic;
                      return GnChoice(
                        label: automatic
                            ? l10n.languagePhone
                            : language.ownName,
                        subtitle: automatic
                            ? shownLanguage(language).ownName
                            : null,
                        picked: language == picked,
                        onTap: picked == null
                            ? null
                            : () => cubit.pick(language),
                      );
                    },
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
