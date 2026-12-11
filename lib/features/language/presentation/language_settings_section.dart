import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/router.dart';
import '../../../core/design/design.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/widgets/widgets.dart';
import 'language_settings_cubit.dart';

/// Settings › Language: one row with the language the app is in, opening
/// the language page.
class LanguageSettingsSection extends StatelessWidget {
  const LanguageSettingsSection({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => sl<LanguageSettingsCubit>()..start(),
    child: BlocBuilder<LanguageSettingsCubit, LanguageSettingsState>(
      builder: (context, state) {
        final language = state.language;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            GnSectionLabel(context.l10n.languageTitle),
            const SizedBox(height: GnSpace.sm),
            GnListCard(
              children: [
                GnListRow(
                  icon: GnIcons.globe,
                  title: context.l10n.languageTitle,
                  value: language == null
                      ? null
                      : shownLanguage(language).ownName,
                  onTap: () => context.push(Routes.language),
                ),
              ],
            ),
          ],
        );
      },
    ),
  );
}
