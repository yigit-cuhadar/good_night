import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_admin/forge_admin.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_ui/forge_ui.dart';
import 'package:material_ui/material_ui.dart';

import '../domain/sounds_overview.dart';
import 'sounds_cubit.dart';
import 'sounds_format.dart';

/// The widest the page grows on a desktop screen.
const _pageWidth = 1280.0;

/// The catalog, the live sound model with the way back to Apple's, the
/// models in Storage and the users' label answers.
class SoundsPage extends StatelessWidget {
  const SoundsPage({super.key});

  static const path = '/sounds';

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => sl<SoundsCubit>()..load(),
    child: const _SoundsView(),
  );
}

String _loadFailureMessage(Failure failure) => switch (failure) {
  SoundsUnavailableFailure() =>
    'The sounds functions are not deployed to this project.',
  _ => adminFailureMessage(failure),
};

String _resetFailureMessage(Failure failure) => switch (failure) {
  SoundModelStaleFailure() =>
    'Not changed: Remote Config changed since this page loaded. Reload '
        'and check the live model again.',
  PermissionFailure() => 'Refused: this account has no current admin claim.',
  SoundsUnavailableFailure() =>
    'Not changed: the sounds functions are not deployed to this project.',
  NetworkFailure() =>
    'No connection to Firebase; it may or may not have changed. Reload to '
        'see.',
  _ => '${adminFailureMessage(failure)} Reload to see whether it changed.',
};

class _SoundsView extends StatelessWidget {
  const _SoundsView();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<SoundsCubit>();
    final state = context.watch<SoundsCubit>().state;
    final overview = state.overview;
    return Scaffold(
      body: BlocListener<SoundsCubit, SoundsState>(
        listenWhen: (previous, state) =>
            previous.resetStatus != state.resetStatus,
        listener: (context, state) {
          final messenger = ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar();
          switch (state) {
            case SoundsState(
              resetStatus: ResetStatus.done,
              resetVersion: final version?,
            ):
              messenger.showSnackBar(
                SnackBar(
                  content: Text(
                    'Every app goes back to Apple’s model: Remote Config '
                    'version $version.',
                  ),
                ),
              );
            case SoundsState(resetFailure: final failure?):
              messenger.showSnackBar(
                SnackBar(
                  content: Text(_resetFailureMessage(failure)),
                  action: failure is PermissionFailure
                      ? null
                      : SnackBarAction(label: 'Reload', onPressed: cubit.load),
                ),
              );
            default:
          }
        },
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: _pageWidth),
            child: ListView(
              padding: const EdgeInsets.all(Gap.lg),
              children: [
                PageHeader(
                  title: 'Sounds and model',
                  subtitle:
                      'The sound catalog, the live sound model and what '
                      'users answered about its guesses',
                  trailing: [
                    ForgeButton(
                      label: 'Reload',
                      variant: ForgeButtonVariant.secondary,
                      loading: state.loading,
                      onPressed: cubit.load,
                    ),
                  ],
                ),
                const SizedBox(height: Gap.md),
                if (overview == null)
                  switch (state.loadFailure) {
                    final failure? => ErrorView(
                      title: 'Sounds and model did not load',
                      message: _loadFailureMessage(failure),
                      onRetry: cubit.load,
                      retryLabel: 'Retry',
                    ),
                    null => const LoadingView(),
                  }
                else ...[
                  if (state.loadFailure case final failure?)
                    ListTile(
                      leading: const Icon(Icons.error_outline),
                      title: Text(_loadFailureMessage(failure)),
                      trailing: TextButton(
                        onPressed: cubit.load,
                        child: const Text('Retry'),
                      ),
                    ),
                  _LiveModel(overview.soundModel),
                  const SizedBox(height: Gap.md),
                  _StoredModels(overview),
                  const SizedBox(height: Gap.md),
                  _Labels(overview.labels),
                  const SizedBox(height: Gap.md),
                  _Catalog(overview.catalog),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _LiveModel extends StatelessWidget {
  const _LiveModel(this.model);

  final LiveSoundModel model;

  @override
  Widget build(BuildContext context) {
    final state = context.watch<SoundsCubit>().state;
    final muted = TextStyle(color: ForgeStyle.of(context).colors.inkMuted);
    List<String> row(String name, ModelValue value) => switch (value) {
      ReleasedModel(:final id, :final path, :final sha256) => [
        name,
        id,
        path,
        shortSha(sha256),
      ],
      InvalidModel(:final raw) => [name, modelLabel(value), raw, '—'],
      BuiltinModel() => [name, modelLabel(value), '—', '—'],
    };
    return FormSection(
      title: 'Live model',
      children: [
        Text(
          'Remote Config’s sound_model, version ${model.version}. A new '
          'release ships with tools/ship_sound_model.sh; apps fetch Remote '
          'Config within 12 hours.',
          style: muted,
        ),
        _Table(
          columns: const ['Value', 'Model', 'Path', 'SHA-256'],
          rows: [
            row('Default', model.defaultValue),
            for (final (condition, value) in model.conditional)
              row('If $condition', value),
          ],
        ),
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: ForgeButton(
            label: 'Go back to Apple’s model',
            variant: ForgeButtonVariant.danger,
            loading: state.resetting,
            onPressed: state.canReset ? () => _confirmReset(context) : null,
          ),
        ),
      ],
    );
  }

  Future<void> _confirmReset(BuildContext context) async {
    final cubit = context.read<SoundsCubit>();
    final ids = model.liveIds.join(', ');
    final confirmed = await showForgeDialog<bool>(
      context: context,
      builder: (context) => ForgeDialog(
        title: 'Go back to Apple’s model?',
        message:
            'This empties sound_model in every value, replacing $ids, and '
            'publishes Remote Config version ${model.version + 1}. Apps '
            'switch to Apple’s built-in model (${BuiltinModel.id}) at '
            'their next fetch, within 12 hours. The model files stay in '
            'Storage.',
        action: ForgeButton(
          label: 'Go back to Apple’s model',
          variant: ForgeButtonVariant.danger,
          onPressed: () => Navigator.pop(context, true),
        ),
        cancel: ForgeButton(
          label: 'Cancel',
          variant: ForgeButtonVariant.text,
          onPressed: () => Navigator.pop(context, false),
        ),
      ),
    );
    if (confirmed ?? false) await cubit.reset();
  }
}

class _StoredModels extends StatelessWidget {
  const _StoredModels(this.overview);

  final SoundsOverview overview;

  @override
  Widget build(BuildContext context) => FormSection(
    title: 'Models in Storage',
    children: [
      if (overview.models.isEmpty)
        const Text('No model files in models/.')
      else
        _Table(
          columns: const ['Name', 'Size', 'Updated', 'Live'],
          rows: [
            for (final model in overview.models)
              [
                model.path,
                sizeLabel(model.bytes),
                model.updated == null ? '—' : dateTimeLabel(model.updated),
                overview.isLive(model) ? 'Live' : '',
              ],
          ],
        ),
    ],
  );
}

class _Labels extends StatelessWidget {
  const _Labels(this.labels);

  final List<LabelCount> labels;

  @override
  Widget build(BuildContext context) => FormSection(
    title: 'Label answers',
    children: [
      if (labels.isEmpty)
        const Text('Nobody has answered a Help Puff question yet.')
      else
        _Table(
          columns: const [
            'Model',
            'Kind',
            'Asked',
            'Same kind',
            'Another kind',
            'Noise',
            'Confirmed',
          ],
          firstNumeric: 2,
          rows: [
            for (final count in labels)
              [
                labelModel(count.model),
                count.kind,
                '${count.asked}',
                '${count.same}',
                '${count.other}',
                '${count.noise}',
                percentLabel(count.confirmed),
              ],
          ],
        ),
    ],
  );
}

class _Catalog extends StatelessWidget {
  const _Catalog(this.catalog);

  final SoundCatalog? catalog;

  @override
  Widget build(BuildContext context) {
    final catalog = this.catalog;
    if (catalog == null) {
      return const FormSection(
        title: 'Catalog',
        children: [Text('No catalog published.')],
      );
    }
    final names = {for (final layer in catalog.layers) layer.id: layer.name};
    String name(String id) => names[id] ?? id;
    return FormSection(
      title: 'Catalog',
      children: [
        Text('Version ${catalog.version}, sounds/catalog.json'),
        _Table(
          columns: const ['Theme', 'Layers and levels', 'Inactive'],
          rows: [
            for (final theme in catalog.themes)
              [
                theme.id == catalog.main ? '${theme.name} (main)' : theme.name,
                [
                  for (final (id, level) in theme.layers)
                    '${name(id)} ${percentLabel(level)}',
                ].join(', '),
                theme.inactive.map(name).join(', '),
              ],
          ],
        ),
        _Table(
          columns: const ['Layer', 'Id', 'Kind'],
          rows: [
            for (final layer in catalog.layers)
              [layer.name, layer.id, layer.kind],
          ],
        ),
      ],
    );
  }
}

/// Text cells under their column names; scrolls sideways when narrow. The
/// columns from [firstNumeric] on are numbers, aligned right.
class _Table extends StatelessWidget {
  const _Table({required this.columns, required this.rows, this.firstNumeric});

  final List<String> columns;
  final List<List<String>> rows;
  final int? firstNumeric;

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    scrollDirection: Axis.horizontal,
    child: DataTable(
      columns: [
        for (final (i, name) in columns.indexed)
          DataColumn(
            label: Text(name),
            numeric: firstNumeric != null && i >= firstNumeric!,
          ),
      ],
      rows: [
        for (final row in rows)
          DataRow(cells: [for (final cell in row) DataCell(Text(cell))]),
      ],
    ),
  );
}
