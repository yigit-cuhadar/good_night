import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:forge_core/forge_core.dart';

import '../../../core/database/app_database.dart';
import '../../profile/domain/profile.dart';
import '../domain/onboarding.dart';
import '../domain/onboarding_repository.dart';

/// Onboarding in the `settings` table, under [key]. A name no longer known
/// (a step or an answer renamed) reads as not there.
class DriftOnboardingRepository implements OnboardingRepository {
  const DriftOnboardingRepository(this._db);

  static const key = 'onboarding';

  final AppDatabase _db;

  SimpleSelectStatement<$SettingsTable, SettingRow> get _row =>
      _db.select(_db.settings)..where((s) => s.key.equals(key));

  static Onboarding _decode(SettingRow? row) {
    if (row == null) return const Onboarding();
    final json = jsonDecode(row.value) as Map<String, dynamic>;
    final answers = json['answers'] as Map<String, dynamic>;
    Set<T> named<T extends Enum>(List<T> values, String field) => {
      for (final name in answers[field] as List<dynamic>)
        ?values.asNameMap()[name],
    };
    return Onboarding(
      progress: OnboardingProgress(
        step:
            OnboardingStep.values.asNameMap()[json['step']] ??
            OnboardingStep.welcome,
        stage:
            OnboardingStage.values.asNameMap()[json['stage']] ??
            OnboardingStage.steps,
        consentOwedBy: json['consentOwedBy'] as String?,
        trialStepSeen: json['trialStepSeen'] as bool? ?? false,
      ),
      answers: OnboardingAnswers(
        reasons: named(SleepReason.values, 'reasons'),
        factors: named(SleepFactor.values, 'factors'),
        sex: SexAnswer.values.asNameMap()[answers['sex']],
        birthYear: answers['birthYear'] as int?,
        bedMinute: answers['bedMinute'] as int?,
        wakeMinute: answers['wakeMinute'] as int?,
        watch: WatchAnswer.values.asNameMap()[answers['watch']],
        watchFound: answers['watchFound'] as bool,
        roomRestDb: answers['roomRestDb'] as int?,
      ),
    );
  }

  static String _encode(Onboarding onboarding) {
    final a = onboarding.answers;
    return jsonEncode({
      'step': onboarding.progress.step.name,
      'stage': onboarding.progress.stage.name,
      'consentOwedBy': onboarding.progress.consentOwedBy,
      'trialStepSeen': onboarding.progress.trialStepSeen,
      'answers': {
        'reasons': [for (final r in a.reasons) r.name],
        'factors': [for (final f in a.factors) f.name],
        'sex': a.sex?.name,
        'birthYear': a.birthYear,
        'bedMinute': a.bedMinute,
        'wakeMinute': a.wakeMinute,
        'watch': a.watch?.name,
        'watchFound': a.watchFound,
        'roomRestDb': a.roomRestDb,
      },
    });
  }

  @override
  Future<Result<Onboarding>> get() =>
      guard(() async => _decode(await _row.getSingleOrNull()));

  @override
  Future<Result<void>> save(Onboarding onboarding) =>
      guard(() => _put(onboarding));

  @override
  Future<Result<void>> update(Onboarding Function(Onboarding kept) change) =>
      guard(
        () => _db.transaction(
          () async => _put(change(_decode(await _row.getSingleOrNull()))),
        ),
      );

  Future<void> _put(Onboarding onboarding) => _db
      .into(_db.settings)
      .insertOnConflictUpdate(
        SettingsCompanion.insert(key: key, value: _encode(onboarding)),
      );

  @override
  Stream<Onboarding> watch() => _row.watchSingleOrNull().map((row) {
    try {
      return _decode(row);
    } catch (error, stack) {
      Log.e('onboarding', 'unreadable onboarding', error, stack);
      return const Onboarding();
    }
  });
}
