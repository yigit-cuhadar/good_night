// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $NightsTable extends Nights with TableInfo<$NightsTable, NightRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $NightsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _dayMeta = const VerificationMeta('day');
  @override
  late final GeneratedColumn<String> day = GeneratedColumn<String>(
    'day',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startAtMeta = const VerificationMeta(
    'startAt',
  );
  @override
  late final GeneratedColumn<DateTime> startAt = GeneratedColumn<DateTime>(
    'start_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startOffsetMeta = const VerificationMeta(
    'startOffset',
  );
  @override
  late final GeneratedColumn<int> startOffset = GeneratedColumn<int>(
    'start_offset',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endAtMeta = const VerificationMeta('endAt');
  @override
  late final GeneratedColumn<DateTime> endAt = GeneratedColumn<DateTime>(
    'end_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endOffsetMeta = const VerificationMeta(
    'endOffset',
  );
  @override
  late final GeneratedColumn<int> endOffset = GeneratedColumn<int>(
    'end_offset',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<NightSource, String> source =
      GeneratedColumn<String>(
        'source',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<NightSource>($NightsTable.$convertersource);
  static const VerificationMeta _minutesAsleepMeta = const VerificationMeta(
    'minutesAsleep',
  );
  @override
  late final GeneratedColumn<int> minutesAsleep = GeneratedColumn<int>(
    'minutes_asleep',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _minutesAwakeAfterOnsetMeta =
      const VerificationMeta('minutesAwakeAfterOnset');
  @override
  late final GeneratedColumn<int> minutesAwakeAfterOnset = GeneratedColumn<int>(
    'minutes_awake_after_onset',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _latencyMeta = const VerificationMeta(
    'latency',
  );
  @override
  late final GeneratedColumn<int> latency = GeneratedColumn<int>(
    'latency',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _awakeningsMeta = const VerificationMeta(
    'awakenings',
  );
  @override
  late final GeneratedColumn<int> awakenings = GeneratedColumn<int>(
    'awakenings',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _efficiencyMeta = const VerificationMeta(
    'efficiency',
  );
  @override
  late final GeneratedColumn<double> efficiency = GeneratedColumn<double>(
    'efficiency',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _awakeMinutesMeta = const VerificationMeta(
    'awakeMinutes',
  );
  @override
  late final GeneratedColumn<int> awakeMinutes = GeneratedColumn<int>(
    'awake_minutes',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lightMinutesMeta = const VerificationMeta(
    'lightMinutes',
  );
  @override
  late final GeneratedColumn<int> lightMinutes = GeneratedColumn<int>(
    'light_minutes',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deepMinutesMeta = const VerificationMeta(
    'deepMinutes',
  );
  @override
  late final GeneratedColumn<int> deepMinutes = GeneratedColumn<int>(
    'deep_minutes',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _remMinutesMeta = const VerificationMeta(
    'remMinutes',
  );
  @override
  late final GeneratedColumn<int> remMinutes = GeneratedColumn<int>(
    'rem_minutes',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _timelineMeta = const VerificationMeta(
    'timeline',
  );
  @override
  late final GeneratedColumn<String> timeline = GeneratedColumn<String>(
    'timeline',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _scoreTotalMeta = const VerificationMeta(
    'scoreTotal',
  );
  @override
  late final GeneratedColumn<int> scoreTotal = GeneratedColumn<int>(
    'score_total',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _scorePartsMeta = const VerificationMeta(
    'scoreParts',
  );
  @override
  late final GeneratedColumn<String> scoreParts = GeneratedColumn<String>(
    'score_parts',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _scoreVersionMeta = const VerificationMeta(
    'scoreVersion',
  );
  @override
  late final GeneratedColumn<int> scoreVersion = GeneratedColumn<int>(
    'score_version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _partialMeta = const VerificationMeta(
    'partial',
  );
  @override
  late final GeneratedColumn<bool> partial = GeneratedColumn<bool>(
    'partial',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("partial" IN (0, 1))',
    ),
  );
  static const VerificationMeta _editedMeta = const VerificationMeta('edited');
  @override
  late final GeneratedColumn<bool> edited = GeneratedColumn<bool>(
    'edited',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("edited" IN (0, 1))',
    ),
  );
  static const VerificationMeta _interruptedMeta = const VerificationMeta(
    'interrupted',
  );
  @override
  late final GeneratedColumn<bool> interrupted = GeneratedColumn<bool>(
    'interrupted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("interrupted" IN (0, 1))',
    ),
  );
  static const VerificationMeta _lowSignalMeta = const VerificationMeta(
    'lowSignal',
  );
  @override
  late final GeneratedColumn<bool> lowSignal = GeneratedColumn<bool>(
    'low_signal',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("low_signal" IN (0, 1))',
    ),
  );
  static const VerificationMeta _moodMeta = const VerificationMeta('mood');
  @override
  late final GeneratedColumn<int> mood = GeneratedColumn<int>(
    'mood',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _alarmAtMeta = const VerificationMeta(
    'alarmAt',
  );
  @override
  late final GeneratedColumn<DateTime> alarmAt = GeneratedColumn<DateTime>(
    'alarm_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _alarmWindowMeta = const VerificationMeta(
    'alarmWindow',
  );
  @override
  late final GeneratedColumn<int> alarmWindow = GeneratedColumn<int>(
    'alarm_window',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _alarmRangAtMeta = const VerificationMeta(
    'alarmRangAt',
  );
  @override
  late final GeneratedColumn<DateTime> alarmRangAt = GeneratedColumn<DateTime>(
    'alarm_rang_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _alarmSnoozesMeta = const VerificationMeta(
    'alarmSnoozes',
  );
  @override
  late final GeneratedColumn<int> alarmSnoozes = GeneratedColumn<int>(
    'alarm_snoozes',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _snoringMinutesMeta = const VerificationMeta(
    'snoringMinutes',
  );
  @override
  late final GeneratedColumn<int> snoringMinutes = GeneratedColumn<int>(
    'snoring_minutes',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _coughsMeta = const VerificationMeta('coughs');
  @override
  late final GeneratedColumn<int> coughs = GeneratedColumn<int>(
    'coughs',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _talkingMeta = const VerificationMeta(
    'talking',
  );
  @override
  late final GeneratedColumn<int> talking = GeneratedColumn<int>(
    'talking',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _meanNoiseMeta = const VerificationMeta(
    'meanNoise',
  );
  @override
  late final GeneratedColumn<double> meanNoise = GeneratedColumn<double>(
    'mean_noise',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sourceNameMeta = const VerificationMeta(
    'sourceName',
  );
  @override
  late final GeneratedColumn<String> sourceName = GeneratedColumn<String>(
    'source_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _phoneStartMeta = const VerificationMeta(
    'phoneStart',
  );
  @override
  late final GeneratedColumn<DateTime> phoneStart = GeneratedColumn<DateTime>(
    'phone_start',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sunriseAtMeta = const VerificationMeta(
    'sunriseAt',
  );
  @override
  late final GeneratedColumn<DateTime> sunriseAt = GeneratedColumn<DateTime>(
    'sunrise_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sunsetAtMeta = const VerificationMeta(
    'sunsetAt',
  );
  @override
  late final GeneratedColumn<DateTime> sunsetAt = GeneratedColumn<DateTime>(
    'sunset_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _civilDawnAtMeta = const VerificationMeta(
    'civilDawnAt',
  );
  @override
  late final GeneratedColumn<DateTime> civilDawnAt = GeneratedColumn<DateTime>(
    'civil_dawn_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _civilDuskAtMeta = const VerificationMeta(
    'civilDuskAt',
  );
  @override
  late final GeneratedColumn<DateTime> civilDuskAt = GeneratedColumn<DateTime>(
    'civil_dusk_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _tagsMeta = const VerificationMeta('tags');
  @override
  late final GeneratedColumn<String> tags = GeneratedColumn<String>(
    'tags',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _soundsPlayedMeta = const VerificationMeta(
    'soundsPlayed',
  );
  @override
  late final GeneratedColumn<String> soundsPlayed = GeneratedColumn<String>(
    'sounds_played',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _reportSeenMeta = const VerificationMeta(
    'reportSeen',
  );
  @override
  late final GeneratedColumn<bool> reportSeen = GeneratedColumn<bool>(
    'report_seen',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("report_seen" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _restoredMeta = const VerificationMeta(
    'restored',
  );
  @override
  late final GeneratedColumn<bool> restored = GeneratedColumn<bool>(
    'restored',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("restored" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedMeta = const VerificationMeta(
    'deleted',
  );
  @override
  late final GeneratedColumn<bool> deleted = GeneratedColumn<bool>(
    'deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    day,
    startAt,
    startOffset,
    endAt,
    endOffset,
    source,
    minutesAsleep,
    minutesAwakeAfterOnset,
    latency,
    awakenings,
    efficiency,
    awakeMinutes,
    lightMinutes,
    deepMinutes,
    remMinutes,
    timeline,
    scoreTotal,
    scoreParts,
    scoreVersion,
    partial,
    edited,
    interrupted,
    lowSignal,
    mood,
    note,
    alarmAt,
    alarmWindow,
    alarmRangAt,
    alarmSnoozes,
    snoringMinutes,
    coughs,
    talking,
    meanNoise,
    sourceName,
    phoneStart,
    sunriseAt,
    sunsetAt,
    civilDawnAt,
    civilDuskAt,
    tags,
    soundsPlayed,
    reportSeen,
    restored,
    updatedAt,
    deleted,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'nights';
  @override
  VerificationContext validateIntegrity(
    Insertable<NightRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('day')) {
      context.handle(
        _dayMeta,
        day.isAcceptableOrUnknown(data['day']!, _dayMeta),
      );
    } else if (isInserting) {
      context.missing(_dayMeta);
    }
    if (data.containsKey('start_at')) {
      context.handle(
        _startAtMeta,
        startAt.isAcceptableOrUnknown(data['start_at']!, _startAtMeta),
      );
    } else if (isInserting) {
      context.missing(_startAtMeta);
    }
    if (data.containsKey('start_offset')) {
      context.handle(
        _startOffsetMeta,
        startOffset.isAcceptableOrUnknown(
          data['start_offset']!,
          _startOffsetMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_startOffsetMeta);
    }
    if (data.containsKey('end_at')) {
      context.handle(
        _endAtMeta,
        endAt.isAcceptableOrUnknown(data['end_at']!, _endAtMeta),
      );
    } else if (isInserting) {
      context.missing(_endAtMeta);
    }
    if (data.containsKey('end_offset')) {
      context.handle(
        _endOffsetMeta,
        endOffset.isAcceptableOrUnknown(data['end_offset']!, _endOffsetMeta),
      );
    } else if (isInserting) {
      context.missing(_endOffsetMeta);
    }
    if (data.containsKey('minutes_asleep')) {
      context.handle(
        _minutesAsleepMeta,
        minutesAsleep.isAcceptableOrUnknown(
          data['minutes_asleep']!,
          _minutesAsleepMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_minutesAsleepMeta);
    }
    if (data.containsKey('minutes_awake_after_onset')) {
      context.handle(
        _minutesAwakeAfterOnsetMeta,
        minutesAwakeAfterOnset.isAcceptableOrUnknown(
          data['minutes_awake_after_onset']!,
          _minutesAwakeAfterOnsetMeta,
        ),
      );
    }
    if (data.containsKey('latency')) {
      context.handle(
        _latencyMeta,
        latency.isAcceptableOrUnknown(data['latency']!, _latencyMeta),
      );
    }
    if (data.containsKey('awakenings')) {
      context.handle(
        _awakeningsMeta,
        awakenings.isAcceptableOrUnknown(data['awakenings']!, _awakeningsMeta),
      );
    }
    if (data.containsKey('efficiency')) {
      context.handle(
        _efficiencyMeta,
        efficiency.isAcceptableOrUnknown(data['efficiency']!, _efficiencyMeta),
      );
    }
    if (data.containsKey('awake_minutes')) {
      context.handle(
        _awakeMinutesMeta,
        awakeMinutes.isAcceptableOrUnknown(
          data['awake_minutes']!,
          _awakeMinutesMeta,
        ),
      );
    }
    if (data.containsKey('light_minutes')) {
      context.handle(
        _lightMinutesMeta,
        lightMinutes.isAcceptableOrUnknown(
          data['light_minutes']!,
          _lightMinutesMeta,
        ),
      );
    }
    if (data.containsKey('deep_minutes')) {
      context.handle(
        _deepMinutesMeta,
        deepMinutes.isAcceptableOrUnknown(
          data['deep_minutes']!,
          _deepMinutesMeta,
        ),
      );
    }
    if (data.containsKey('rem_minutes')) {
      context.handle(
        _remMinutesMeta,
        remMinutes.isAcceptableOrUnknown(data['rem_minutes']!, _remMinutesMeta),
      );
    }
    if (data.containsKey('timeline')) {
      context.handle(
        _timelineMeta,
        timeline.isAcceptableOrUnknown(data['timeline']!, _timelineMeta),
      );
    } else if (isInserting) {
      context.missing(_timelineMeta);
    }
    if (data.containsKey('score_total')) {
      context.handle(
        _scoreTotalMeta,
        scoreTotal.isAcceptableOrUnknown(data['score_total']!, _scoreTotalMeta),
      );
    } else if (isInserting) {
      context.missing(_scoreTotalMeta);
    }
    if (data.containsKey('score_parts')) {
      context.handle(
        _scorePartsMeta,
        scoreParts.isAcceptableOrUnknown(data['score_parts']!, _scorePartsMeta),
      );
    } else if (isInserting) {
      context.missing(_scorePartsMeta);
    }
    if (data.containsKey('score_version')) {
      context.handle(
        _scoreVersionMeta,
        scoreVersion.isAcceptableOrUnknown(
          data['score_version']!,
          _scoreVersionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_scoreVersionMeta);
    }
    if (data.containsKey('partial')) {
      context.handle(
        _partialMeta,
        partial.isAcceptableOrUnknown(data['partial']!, _partialMeta),
      );
    } else if (isInserting) {
      context.missing(_partialMeta);
    }
    if (data.containsKey('edited')) {
      context.handle(
        _editedMeta,
        edited.isAcceptableOrUnknown(data['edited']!, _editedMeta),
      );
    } else if (isInserting) {
      context.missing(_editedMeta);
    }
    if (data.containsKey('interrupted')) {
      context.handle(
        _interruptedMeta,
        interrupted.isAcceptableOrUnknown(
          data['interrupted']!,
          _interruptedMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_interruptedMeta);
    }
    if (data.containsKey('low_signal')) {
      context.handle(
        _lowSignalMeta,
        lowSignal.isAcceptableOrUnknown(data['low_signal']!, _lowSignalMeta),
      );
    } else if (isInserting) {
      context.missing(_lowSignalMeta);
    }
    if (data.containsKey('mood')) {
      context.handle(
        _moodMeta,
        mood.isAcceptableOrUnknown(data['mood']!, _moodMeta),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('alarm_at')) {
      context.handle(
        _alarmAtMeta,
        alarmAt.isAcceptableOrUnknown(data['alarm_at']!, _alarmAtMeta),
      );
    }
    if (data.containsKey('alarm_window')) {
      context.handle(
        _alarmWindowMeta,
        alarmWindow.isAcceptableOrUnknown(
          data['alarm_window']!,
          _alarmWindowMeta,
        ),
      );
    }
    if (data.containsKey('alarm_rang_at')) {
      context.handle(
        _alarmRangAtMeta,
        alarmRangAt.isAcceptableOrUnknown(
          data['alarm_rang_at']!,
          _alarmRangAtMeta,
        ),
      );
    }
    if (data.containsKey('alarm_snoozes')) {
      context.handle(
        _alarmSnoozesMeta,
        alarmSnoozes.isAcceptableOrUnknown(
          data['alarm_snoozes']!,
          _alarmSnoozesMeta,
        ),
      );
    }
    if (data.containsKey('snoring_minutes')) {
      context.handle(
        _snoringMinutesMeta,
        snoringMinutes.isAcceptableOrUnknown(
          data['snoring_minutes']!,
          _snoringMinutesMeta,
        ),
      );
    }
    if (data.containsKey('coughs')) {
      context.handle(
        _coughsMeta,
        coughs.isAcceptableOrUnknown(data['coughs']!, _coughsMeta),
      );
    }
    if (data.containsKey('talking')) {
      context.handle(
        _talkingMeta,
        talking.isAcceptableOrUnknown(data['talking']!, _talkingMeta),
      );
    }
    if (data.containsKey('mean_noise')) {
      context.handle(
        _meanNoiseMeta,
        meanNoise.isAcceptableOrUnknown(data['mean_noise']!, _meanNoiseMeta),
      );
    }
    if (data.containsKey('source_name')) {
      context.handle(
        _sourceNameMeta,
        sourceName.isAcceptableOrUnknown(data['source_name']!, _sourceNameMeta),
      );
    }
    if (data.containsKey('phone_start')) {
      context.handle(
        _phoneStartMeta,
        phoneStart.isAcceptableOrUnknown(data['phone_start']!, _phoneStartMeta),
      );
    }
    if (data.containsKey('sunrise_at')) {
      context.handle(
        _sunriseAtMeta,
        sunriseAt.isAcceptableOrUnknown(data['sunrise_at']!, _sunriseAtMeta),
      );
    }
    if (data.containsKey('sunset_at')) {
      context.handle(
        _sunsetAtMeta,
        sunsetAt.isAcceptableOrUnknown(data['sunset_at']!, _sunsetAtMeta),
      );
    }
    if (data.containsKey('civil_dawn_at')) {
      context.handle(
        _civilDawnAtMeta,
        civilDawnAt.isAcceptableOrUnknown(
          data['civil_dawn_at']!,
          _civilDawnAtMeta,
        ),
      );
    }
    if (data.containsKey('civil_dusk_at')) {
      context.handle(
        _civilDuskAtMeta,
        civilDuskAt.isAcceptableOrUnknown(
          data['civil_dusk_at']!,
          _civilDuskAtMeta,
        ),
      );
    }
    if (data.containsKey('tags')) {
      context.handle(
        _tagsMeta,
        tags.isAcceptableOrUnknown(data['tags']!, _tagsMeta),
      );
    }
    if (data.containsKey('sounds_played')) {
      context.handle(
        _soundsPlayedMeta,
        soundsPlayed.isAcceptableOrUnknown(
          data['sounds_played']!,
          _soundsPlayedMeta,
        ),
      );
    }
    if (data.containsKey('report_seen')) {
      context.handle(
        _reportSeenMeta,
        reportSeen.isAcceptableOrUnknown(data['report_seen']!, _reportSeenMeta),
      );
    }
    if (data.containsKey('restored')) {
      context.handle(
        _restoredMeta,
        restored.isAcceptableOrUnknown(data['restored']!, _restoredMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted')) {
      context.handle(
        _deletedMeta,
        deleted.isAcceptableOrUnknown(data['deleted']!, _deletedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {day};
  @override
  NightRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return NightRow(
      day: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}day'],
      )!,
      startAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}start_at'],
      )!,
      startOffset: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}start_offset'],
      )!,
      endAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}end_at'],
      )!,
      endOffset: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}end_offset'],
      )!,
      source: $NightsTable.$convertersource.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}source'],
        )!,
      ),
      minutesAsleep: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}minutes_asleep'],
      )!,
      minutesAwakeAfterOnset: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}minutes_awake_after_onset'],
      ),
      latency: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}latency'],
      ),
      awakenings: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}awakenings'],
      ),
      efficiency: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}efficiency'],
      ),
      awakeMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}awake_minutes'],
      ),
      lightMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}light_minutes'],
      ),
      deepMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}deep_minutes'],
      ),
      remMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}rem_minutes'],
      ),
      timeline: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}timeline'],
      )!,
      scoreTotal: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}score_total'],
      )!,
      scoreParts: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}score_parts'],
      )!,
      scoreVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}score_version'],
      )!,
      partial: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}partial'],
      )!,
      edited: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}edited'],
      )!,
      interrupted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}interrupted'],
      )!,
      lowSignal: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}low_signal'],
      )!,
      mood: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}mood'],
      ),
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
      alarmAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}alarm_at'],
      ),
      alarmWindow: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}alarm_window'],
      ),
      alarmRangAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}alarm_rang_at'],
      ),
      alarmSnoozes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}alarm_snoozes'],
      ),
      snoringMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}snoring_minutes'],
      ),
      coughs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}coughs'],
      ),
      talking: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}talking'],
      ),
      meanNoise: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}mean_noise'],
      ),
      sourceName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_name'],
      ),
      phoneStart: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}phone_start'],
      ),
      sunriseAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}sunrise_at'],
      ),
      sunsetAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}sunset_at'],
      ),
      civilDawnAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}civil_dawn_at'],
      ),
      civilDuskAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}civil_dusk_at'],
      ),
      tags: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tags'],
      )!,
      soundsPlayed: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sounds_played'],
      )!,
      reportSeen: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}report_seen'],
      )!,
      restored: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}restored'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}deleted'],
      )!,
    );
  }

  @override
  $NightsTable createAlias(String alias) {
    return $NightsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<NightSource, String, String> $convertersource =
      const EnumNameConverter<NightSource>(NightSource.values);
}

class NightRow extends DataClass implements Insertable<NightRow> {
  /// `yyyy-mm-dd`, the local date of the final wake.
  final String day;
  final DateTime startAt;

  /// Minutes east of UTC.
  final int startOffset;
  final DateTime endAt;
  final int endOffset;
  final NightSource source;
  final int minutesAsleep;
  final int? minutesAwakeAfterOnset;
  final int? latency;
  final int? awakenings;
  final double? efficiency;
  final int? awakeMinutes;
  final int? lightMinutes;
  final int? deepMinutes;

  /// A wearable's only.
  final int? remMinutes;

  /// JSON list of `{start, end, stage}`, empty for a manual night.
  final String timeline;
  final int scoreTotal;

  /// JSON object of the score's parts in points; a partial score has no
  /// efficiency, continuity or latency.
  final String scoreParts;
  final int scoreVersion;
  final bool partial;
  final bool edited;
  final bool interrupted;
  final bool lowSignal;

  /// The check-in: 1-5 and a note.
  final int? mood;
  final String? note;

  /// The alarm of a tracked night: its set time, smart window in minutes
  /// (null for none), when it rang and how often it was snoozed. All null
  /// without an alarm.
  final DateTime? alarmAt;
  final int? alarmWindow;
  final DateTime? alarmRangAt;
  final int? alarmSnoozes;

  /// The sound summary of a phone night (SoundSummary); all null for a
  /// night the phone did not listen to.
  final int? snoringMinutes;
  final int? coughs;
  final int? talking;
  final double? meanNoise;

  /// What measured a health or merged night, as the health store names it.
  final String? sourceName;

  /// When the phone's session of a merged night began.
  final DateTime? phoneStart;

  /// The day's sunrise and sunset where the night was kept (feature 22);
  /// null in polar day or night or with no place known.
  final DateTime? sunriseAt;
  final DateTime? sunsetAt;

  /// The day's civil dawn and dusk there (the twilight band, TW A); null
  /// as the sun's times are, and for nights kept before them.
  final DateTime? civilDawnAt;
  final DateTime? civilDuskAt;

  /// JSON list of the night's tags' names ([NightTag]).
  final String tags;

  /// JSON list of `{from, to}`: when the app's sounds played during a
  /// tracked night ([SoundsPlayed]).
  final String soundsPlayed;

  /// Device only: the report replayed its night once.
  final bool reportSeen;

  /// Device only: the night came from the cloud backup, so its sound
  /// events are not on this device, only its kept clips.
  final bool restored;
  final DateTime updatedAt;
  final bool deleted;
  const NightRow({
    required this.day,
    required this.startAt,
    required this.startOffset,
    required this.endAt,
    required this.endOffset,
    required this.source,
    required this.minutesAsleep,
    this.minutesAwakeAfterOnset,
    this.latency,
    this.awakenings,
    this.efficiency,
    this.awakeMinutes,
    this.lightMinutes,
    this.deepMinutes,
    this.remMinutes,
    required this.timeline,
    required this.scoreTotal,
    required this.scoreParts,
    required this.scoreVersion,
    required this.partial,
    required this.edited,
    required this.interrupted,
    required this.lowSignal,
    this.mood,
    this.note,
    this.alarmAt,
    this.alarmWindow,
    this.alarmRangAt,
    this.alarmSnoozes,
    this.snoringMinutes,
    this.coughs,
    this.talking,
    this.meanNoise,
    this.sourceName,
    this.phoneStart,
    this.sunriseAt,
    this.sunsetAt,
    this.civilDawnAt,
    this.civilDuskAt,
    required this.tags,
    required this.soundsPlayed,
    required this.reportSeen,
    required this.restored,
    required this.updatedAt,
    required this.deleted,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['day'] = Variable<String>(day);
    map['start_at'] = Variable<DateTime>(startAt);
    map['start_offset'] = Variable<int>(startOffset);
    map['end_at'] = Variable<DateTime>(endAt);
    map['end_offset'] = Variable<int>(endOffset);
    {
      map['source'] = Variable<String>(
        $NightsTable.$convertersource.toSql(source),
      );
    }
    map['minutes_asleep'] = Variable<int>(minutesAsleep);
    if (!nullToAbsent || minutesAwakeAfterOnset != null) {
      map['minutes_awake_after_onset'] = Variable<int>(minutesAwakeAfterOnset);
    }
    if (!nullToAbsent || latency != null) {
      map['latency'] = Variable<int>(latency);
    }
    if (!nullToAbsent || awakenings != null) {
      map['awakenings'] = Variable<int>(awakenings);
    }
    if (!nullToAbsent || efficiency != null) {
      map['efficiency'] = Variable<double>(efficiency);
    }
    if (!nullToAbsent || awakeMinutes != null) {
      map['awake_minutes'] = Variable<int>(awakeMinutes);
    }
    if (!nullToAbsent || lightMinutes != null) {
      map['light_minutes'] = Variable<int>(lightMinutes);
    }
    if (!nullToAbsent || deepMinutes != null) {
      map['deep_minutes'] = Variable<int>(deepMinutes);
    }
    if (!nullToAbsent || remMinutes != null) {
      map['rem_minutes'] = Variable<int>(remMinutes);
    }
    map['timeline'] = Variable<String>(timeline);
    map['score_total'] = Variable<int>(scoreTotal);
    map['score_parts'] = Variable<String>(scoreParts);
    map['score_version'] = Variable<int>(scoreVersion);
    map['partial'] = Variable<bool>(partial);
    map['edited'] = Variable<bool>(edited);
    map['interrupted'] = Variable<bool>(interrupted);
    map['low_signal'] = Variable<bool>(lowSignal);
    if (!nullToAbsent || mood != null) {
      map['mood'] = Variable<int>(mood);
    }
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    if (!nullToAbsent || alarmAt != null) {
      map['alarm_at'] = Variable<DateTime>(alarmAt);
    }
    if (!nullToAbsent || alarmWindow != null) {
      map['alarm_window'] = Variable<int>(alarmWindow);
    }
    if (!nullToAbsent || alarmRangAt != null) {
      map['alarm_rang_at'] = Variable<DateTime>(alarmRangAt);
    }
    if (!nullToAbsent || alarmSnoozes != null) {
      map['alarm_snoozes'] = Variable<int>(alarmSnoozes);
    }
    if (!nullToAbsent || snoringMinutes != null) {
      map['snoring_minutes'] = Variable<int>(snoringMinutes);
    }
    if (!nullToAbsent || coughs != null) {
      map['coughs'] = Variable<int>(coughs);
    }
    if (!nullToAbsent || talking != null) {
      map['talking'] = Variable<int>(talking);
    }
    if (!nullToAbsent || meanNoise != null) {
      map['mean_noise'] = Variable<double>(meanNoise);
    }
    if (!nullToAbsent || sourceName != null) {
      map['source_name'] = Variable<String>(sourceName);
    }
    if (!nullToAbsent || phoneStart != null) {
      map['phone_start'] = Variable<DateTime>(phoneStart);
    }
    if (!nullToAbsent || sunriseAt != null) {
      map['sunrise_at'] = Variable<DateTime>(sunriseAt);
    }
    if (!nullToAbsent || sunsetAt != null) {
      map['sunset_at'] = Variable<DateTime>(sunsetAt);
    }
    if (!nullToAbsent || civilDawnAt != null) {
      map['civil_dawn_at'] = Variable<DateTime>(civilDawnAt);
    }
    if (!nullToAbsent || civilDuskAt != null) {
      map['civil_dusk_at'] = Variable<DateTime>(civilDuskAt);
    }
    map['tags'] = Variable<String>(tags);
    map['sounds_played'] = Variable<String>(soundsPlayed);
    map['report_seen'] = Variable<bool>(reportSeen);
    map['restored'] = Variable<bool>(restored);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['deleted'] = Variable<bool>(deleted);
    return map;
  }

  NightsCompanion toCompanion(bool nullToAbsent) {
    return NightsCompanion(
      day: Value(day),
      startAt: Value(startAt),
      startOffset: Value(startOffset),
      endAt: Value(endAt),
      endOffset: Value(endOffset),
      source: Value(source),
      minutesAsleep: Value(minutesAsleep),
      minutesAwakeAfterOnset: minutesAwakeAfterOnset == null && nullToAbsent
          ? const Value.absent()
          : Value(minutesAwakeAfterOnset),
      latency: latency == null && nullToAbsent
          ? const Value.absent()
          : Value(latency),
      awakenings: awakenings == null && nullToAbsent
          ? const Value.absent()
          : Value(awakenings),
      efficiency: efficiency == null && nullToAbsent
          ? const Value.absent()
          : Value(efficiency),
      awakeMinutes: awakeMinutes == null && nullToAbsent
          ? const Value.absent()
          : Value(awakeMinutes),
      lightMinutes: lightMinutes == null && nullToAbsent
          ? const Value.absent()
          : Value(lightMinutes),
      deepMinutes: deepMinutes == null && nullToAbsent
          ? const Value.absent()
          : Value(deepMinutes),
      remMinutes: remMinutes == null && nullToAbsent
          ? const Value.absent()
          : Value(remMinutes),
      timeline: Value(timeline),
      scoreTotal: Value(scoreTotal),
      scoreParts: Value(scoreParts),
      scoreVersion: Value(scoreVersion),
      partial: Value(partial),
      edited: Value(edited),
      interrupted: Value(interrupted),
      lowSignal: Value(lowSignal),
      mood: mood == null && nullToAbsent ? const Value.absent() : Value(mood),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      alarmAt: alarmAt == null && nullToAbsent
          ? const Value.absent()
          : Value(alarmAt),
      alarmWindow: alarmWindow == null && nullToAbsent
          ? const Value.absent()
          : Value(alarmWindow),
      alarmRangAt: alarmRangAt == null && nullToAbsent
          ? const Value.absent()
          : Value(alarmRangAt),
      alarmSnoozes: alarmSnoozes == null && nullToAbsent
          ? const Value.absent()
          : Value(alarmSnoozes),
      snoringMinutes: snoringMinutes == null && nullToAbsent
          ? const Value.absent()
          : Value(snoringMinutes),
      coughs: coughs == null && nullToAbsent
          ? const Value.absent()
          : Value(coughs),
      talking: talking == null && nullToAbsent
          ? const Value.absent()
          : Value(talking),
      meanNoise: meanNoise == null && nullToAbsent
          ? const Value.absent()
          : Value(meanNoise),
      sourceName: sourceName == null && nullToAbsent
          ? const Value.absent()
          : Value(sourceName),
      phoneStart: phoneStart == null && nullToAbsent
          ? const Value.absent()
          : Value(phoneStart),
      sunriseAt: sunriseAt == null && nullToAbsent
          ? const Value.absent()
          : Value(sunriseAt),
      sunsetAt: sunsetAt == null && nullToAbsent
          ? const Value.absent()
          : Value(sunsetAt),
      civilDawnAt: civilDawnAt == null && nullToAbsent
          ? const Value.absent()
          : Value(civilDawnAt),
      civilDuskAt: civilDuskAt == null && nullToAbsent
          ? const Value.absent()
          : Value(civilDuskAt),
      tags: Value(tags),
      soundsPlayed: Value(soundsPlayed),
      reportSeen: Value(reportSeen),
      restored: Value(restored),
      updatedAt: Value(updatedAt),
      deleted: Value(deleted),
    );
  }

  factory NightRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return NightRow(
      day: serializer.fromJson<String>(json['day']),
      startAt: serializer.fromJson<DateTime>(json['startAt']),
      startOffset: serializer.fromJson<int>(json['startOffset']),
      endAt: serializer.fromJson<DateTime>(json['endAt']),
      endOffset: serializer.fromJson<int>(json['endOffset']),
      source: $NightsTable.$convertersource.fromJson(
        serializer.fromJson<String>(json['source']),
      ),
      minutesAsleep: serializer.fromJson<int>(json['minutesAsleep']),
      minutesAwakeAfterOnset: serializer.fromJson<int?>(
        json['minutesAwakeAfterOnset'],
      ),
      latency: serializer.fromJson<int?>(json['latency']),
      awakenings: serializer.fromJson<int?>(json['awakenings']),
      efficiency: serializer.fromJson<double?>(json['efficiency']),
      awakeMinutes: serializer.fromJson<int?>(json['awakeMinutes']),
      lightMinutes: serializer.fromJson<int?>(json['lightMinutes']),
      deepMinutes: serializer.fromJson<int?>(json['deepMinutes']),
      remMinutes: serializer.fromJson<int?>(json['remMinutes']),
      timeline: serializer.fromJson<String>(json['timeline']),
      scoreTotal: serializer.fromJson<int>(json['scoreTotal']),
      scoreParts: serializer.fromJson<String>(json['scoreParts']),
      scoreVersion: serializer.fromJson<int>(json['scoreVersion']),
      partial: serializer.fromJson<bool>(json['partial']),
      edited: serializer.fromJson<bool>(json['edited']),
      interrupted: serializer.fromJson<bool>(json['interrupted']),
      lowSignal: serializer.fromJson<bool>(json['lowSignal']),
      mood: serializer.fromJson<int?>(json['mood']),
      note: serializer.fromJson<String?>(json['note']),
      alarmAt: serializer.fromJson<DateTime?>(json['alarmAt']),
      alarmWindow: serializer.fromJson<int?>(json['alarmWindow']),
      alarmRangAt: serializer.fromJson<DateTime?>(json['alarmRangAt']),
      alarmSnoozes: serializer.fromJson<int?>(json['alarmSnoozes']),
      snoringMinutes: serializer.fromJson<int?>(json['snoringMinutes']),
      coughs: serializer.fromJson<int?>(json['coughs']),
      talking: serializer.fromJson<int?>(json['talking']),
      meanNoise: serializer.fromJson<double?>(json['meanNoise']),
      sourceName: serializer.fromJson<String?>(json['sourceName']),
      phoneStart: serializer.fromJson<DateTime?>(json['phoneStart']),
      sunriseAt: serializer.fromJson<DateTime?>(json['sunriseAt']),
      sunsetAt: serializer.fromJson<DateTime?>(json['sunsetAt']),
      civilDawnAt: serializer.fromJson<DateTime?>(json['civilDawnAt']),
      civilDuskAt: serializer.fromJson<DateTime?>(json['civilDuskAt']),
      tags: serializer.fromJson<String>(json['tags']),
      soundsPlayed: serializer.fromJson<String>(json['soundsPlayed']),
      reportSeen: serializer.fromJson<bool>(json['reportSeen']),
      restored: serializer.fromJson<bool>(json['restored']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deleted: serializer.fromJson<bool>(json['deleted']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'day': serializer.toJson<String>(day),
      'startAt': serializer.toJson<DateTime>(startAt),
      'startOffset': serializer.toJson<int>(startOffset),
      'endAt': serializer.toJson<DateTime>(endAt),
      'endOffset': serializer.toJson<int>(endOffset),
      'source': serializer.toJson<String>(
        $NightsTable.$convertersource.toJson(source),
      ),
      'minutesAsleep': serializer.toJson<int>(minutesAsleep),
      'minutesAwakeAfterOnset': serializer.toJson<int?>(minutesAwakeAfterOnset),
      'latency': serializer.toJson<int?>(latency),
      'awakenings': serializer.toJson<int?>(awakenings),
      'efficiency': serializer.toJson<double?>(efficiency),
      'awakeMinutes': serializer.toJson<int?>(awakeMinutes),
      'lightMinutes': serializer.toJson<int?>(lightMinutes),
      'deepMinutes': serializer.toJson<int?>(deepMinutes),
      'remMinutes': serializer.toJson<int?>(remMinutes),
      'timeline': serializer.toJson<String>(timeline),
      'scoreTotal': serializer.toJson<int>(scoreTotal),
      'scoreParts': serializer.toJson<String>(scoreParts),
      'scoreVersion': serializer.toJson<int>(scoreVersion),
      'partial': serializer.toJson<bool>(partial),
      'edited': serializer.toJson<bool>(edited),
      'interrupted': serializer.toJson<bool>(interrupted),
      'lowSignal': serializer.toJson<bool>(lowSignal),
      'mood': serializer.toJson<int?>(mood),
      'note': serializer.toJson<String?>(note),
      'alarmAt': serializer.toJson<DateTime?>(alarmAt),
      'alarmWindow': serializer.toJson<int?>(alarmWindow),
      'alarmRangAt': serializer.toJson<DateTime?>(alarmRangAt),
      'alarmSnoozes': serializer.toJson<int?>(alarmSnoozes),
      'snoringMinutes': serializer.toJson<int?>(snoringMinutes),
      'coughs': serializer.toJson<int?>(coughs),
      'talking': serializer.toJson<int?>(talking),
      'meanNoise': serializer.toJson<double?>(meanNoise),
      'sourceName': serializer.toJson<String?>(sourceName),
      'phoneStart': serializer.toJson<DateTime?>(phoneStart),
      'sunriseAt': serializer.toJson<DateTime?>(sunriseAt),
      'sunsetAt': serializer.toJson<DateTime?>(sunsetAt),
      'civilDawnAt': serializer.toJson<DateTime?>(civilDawnAt),
      'civilDuskAt': serializer.toJson<DateTime?>(civilDuskAt),
      'tags': serializer.toJson<String>(tags),
      'soundsPlayed': serializer.toJson<String>(soundsPlayed),
      'reportSeen': serializer.toJson<bool>(reportSeen),
      'restored': serializer.toJson<bool>(restored),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deleted': serializer.toJson<bool>(deleted),
    };
  }

  NightRow copyWith({
    String? day,
    DateTime? startAt,
    int? startOffset,
    DateTime? endAt,
    int? endOffset,
    NightSource? source,
    int? minutesAsleep,
    Value<int?> minutesAwakeAfterOnset = const Value.absent(),
    Value<int?> latency = const Value.absent(),
    Value<int?> awakenings = const Value.absent(),
    Value<double?> efficiency = const Value.absent(),
    Value<int?> awakeMinutes = const Value.absent(),
    Value<int?> lightMinutes = const Value.absent(),
    Value<int?> deepMinutes = const Value.absent(),
    Value<int?> remMinutes = const Value.absent(),
    String? timeline,
    int? scoreTotal,
    String? scoreParts,
    int? scoreVersion,
    bool? partial,
    bool? edited,
    bool? interrupted,
    bool? lowSignal,
    Value<int?> mood = const Value.absent(),
    Value<String?> note = const Value.absent(),
    Value<DateTime?> alarmAt = const Value.absent(),
    Value<int?> alarmWindow = const Value.absent(),
    Value<DateTime?> alarmRangAt = const Value.absent(),
    Value<int?> alarmSnoozes = const Value.absent(),
    Value<int?> snoringMinutes = const Value.absent(),
    Value<int?> coughs = const Value.absent(),
    Value<int?> talking = const Value.absent(),
    Value<double?> meanNoise = const Value.absent(),
    Value<String?> sourceName = const Value.absent(),
    Value<DateTime?> phoneStart = const Value.absent(),
    Value<DateTime?> sunriseAt = const Value.absent(),
    Value<DateTime?> sunsetAt = const Value.absent(),
    Value<DateTime?> civilDawnAt = const Value.absent(),
    Value<DateTime?> civilDuskAt = const Value.absent(),
    String? tags,
    String? soundsPlayed,
    bool? reportSeen,
    bool? restored,
    DateTime? updatedAt,
    bool? deleted,
  }) => NightRow(
    day: day ?? this.day,
    startAt: startAt ?? this.startAt,
    startOffset: startOffset ?? this.startOffset,
    endAt: endAt ?? this.endAt,
    endOffset: endOffset ?? this.endOffset,
    source: source ?? this.source,
    minutesAsleep: minutesAsleep ?? this.minutesAsleep,
    minutesAwakeAfterOnset: minutesAwakeAfterOnset.present
        ? minutesAwakeAfterOnset.value
        : this.minutesAwakeAfterOnset,
    latency: latency.present ? latency.value : this.latency,
    awakenings: awakenings.present ? awakenings.value : this.awakenings,
    efficiency: efficiency.present ? efficiency.value : this.efficiency,
    awakeMinutes: awakeMinutes.present ? awakeMinutes.value : this.awakeMinutes,
    lightMinutes: lightMinutes.present ? lightMinutes.value : this.lightMinutes,
    deepMinutes: deepMinutes.present ? deepMinutes.value : this.deepMinutes,
    remMinutes: remMinutes.present ? remMinutes.value : this.remMinutes,
    timeline: timeline ?? this.timeline,
    scoreTotal: scoreTotal ?? this.scoreTotal,
    scoreParts: scoreParts ?? this.scoreParts,
    scoreVersion: scoreVersion ?? this.scoreVersion,
    partial: partial ?? this.partial,
    edited: edited ?? this.edited,
    interrupted: interrupted ?? this.interrupted,
    lowSignal: lowSignal ?? this.lowSignal,
    mood: mood.present ? mood.value : this.mood,
    note: note.present ? note.value : this.note,
    alarmAt: alarmAt.present ? alarmAt.value : this.alarmAt,
    alarmWindow: alarmWindow.present ? alarmWindow.value : this.alarmWindow,
    alarmRangAt: alarmRangAt.present ? alarmRangAt.value : this.alarmRangAt,
    alarmSnoozes: alarmSnoozes.present ? alarmSnoozes.value : this.alarmSnoozes,
    snoringMinutes: snoringMinutes.present
        ? snoringMinutes.value
        : this.snoringMinutes,
    coughs: coughs.present ? coughs.value : this.coughs,
    talking: talking.present ? talking.value : this.talking,
    meanNoise: meanNoise.present ? meanNoise.value : this.meanNoise,
    sourceName: sourceName.present ? sourceName.value : this.sourceName,
    phoneStart: phoneStart.present ? phoneStart.value : this.phoneStart,
    sunriseAt: sunriseAt.present ? sunriseAt.value : this.sunriseAt,
    sunsetAt: sunsetAt.present ? sunsetAt.value : this.sunsetAt,
    civilDawnAt: civilDawnAt.present ? civilDawnAt.value : this.civilDawnAt,
    civilDuskAt: civilDuskAt.present ? civilDuskAt.value : this.civilDuskAt,
    tags: tags ?? this.tags,
    soundsPlayed: soundsPlayed ?? this.soundsPlayed,
    reportSeen: reportSeen ?? this.reportSeen,
    restored: restored ?? this.restored,
    updatedAt: updatedAt ?? this.updatedAt,
    deleted: deleted ?? this.deleted,
  );
  NightRow copyWithCompanion(NightsCompanion data) {
    return NightRow(
      day: data.day.present ? data.day.value : this.day,
      startAt: data.startAt.present ? data.startAt.value : this.startAt,
      startOffset: data.startOffset.present
          ? data.startOffset.value
          : this.startOffset,
      endAt: data.endAt.present ? data.endAt.value : this.endAt,
      endOffset: data.endOffset.present ? data.endOffset.value : this.endOffset,
      source: data.source.present ? data.source.value : this.source,
      minutesAsleep: data.minutesAsleep.present
          ? data.minutesAsleep.value
          : this.minutesAsleep,
      minutesAwakeAfterOnset: data.minutesAwakeAfterOnset.present
          ? data.minutesAwakeAfterOnset.value
          : this.minutesAwakeAfterOnset,
      latency: data.latency.present ? data.latency.value : this.latency,
      awakenings: data.awakenings.present
          ? data.awakenings.value
          : this.awakenings,
      efficiency: data.efficiency.present
          ? data.efficiency.value
          : this.efficiency,
      awakeMinutes: data.awakeMinutes.present
          ? data.awakeMinutes.value
          : this.awakeMinutes,
      lightMinutes: data.lightMinutes.present
          ? data.lightMinutes.value
          : this.lightMinutes,
      deepMinutes: data.deepMinutes.present
          ? data.deepMinutes.value
          : this.deepMinutes,
      remMinutes: data.remMinutes.present
          ? data.remMinutes.value
          : this.remMinutes,
      timeline: data.timeline.present ? data.timeline.value : this.timeline,
      scoreTotal: data.scoreTotal.present
          ? data.scoreTotal.value
          : this.scoreTotal,
      scoreParts: data.scoreParts.present
          ? data.scoreParts.value
          : this.scoreParts,
      scoreVersion: data.scoreVersion.present
          ? data.scoreVersion.value
          : this.scoreVersion,
      partial: data.partial.present ? data.partial.value : this.partial,
      edited: data.edited.present ? data.edited.value : this.edited,
      interrupted: data.interrupted.present
          ? data.interrupted.value
          : this.interrupted,
      lowSignal: data.lowSignal.present ? data.lowSignal.value : this.lowSignal,
      mood: data.mood.present ? data.mood.value : this.mood,
      note: data.note.present ? data.note.value : this.note,
      alarmAt: data.alarmAt.present ? data.alarmAt.value : this.alarmAt,
      alarmWindow: data.alarmWindow.present
          ? data.alarmWindow.value
          : this.alarmWindow,
      alarmRangAt: data.alarmRangAt.present
          ? data.alarmRangAt.value
          : this.alarmRangAt,
      alarmSnoozes: data.alarmSnoozes.present
          ? data.alarmSnoozes.value
          : this.alarmSnoozes,
      snoringMinutes: data.snoringMinutes.present
          ? data.snoringMinutes.value
          : this.snoringMinutes,
      coughs: data.coughs.present ? data.coughs.value : this.coughs,
      talking: data.talking.present ? data.talking.value : this.talking,
      meanNoise: data.meanNoise.present ? data.meanNoise.value : this.meanNoise,
      sourceName: data.sourceName.present
          ? data.sourceName.value
          : this.sourceName,
      phoneStart: data.phoneStart.present
          ? data.phoneStart.value
          : this.phoneStart,
      sunriseAt: data.sunriseAt.present ? data.sunriseAt.value : this.sunriseAt,
      sunsetAt: data.sunsetAt.present ? data.sunsetAt.value : this.sunsetAt,
      civilDawnAt: data.civilDawnAt.present
          ? data.civilDawnAt.value
          : this.civilDawnAt,
      civilDuskAt: data.civilDuskAt.present
          ? data.civilDuskAt.value
          : this.civilDuskAt,
      tags: data.tags.present ? data.tags.value : this.tags,
      soundsPlayed: data.soundsPlayed.present
          ? data.soundsPlayed.value
          : this.soundsPlayed,
      reportSeen: data.reportSeen.present
          ? data.reportSeen.value
          : this.reportSeen,
      restored: data.restored.present ? data.restored.value : this.restored,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
    );
  }

  @override
  String toString() {
    return (StringBuffer('NightRow(')
          ..write('day: $day, ')
          ..write('startAt: $startAt, ')
          ..write('startOffset: $startOffset, ')
          ..write('endAt: $endAt, ')
          ..write('endOffset: $endOffset, ')
          ..write('source: $source, ')
          ..write('minutesAsleep: $minutesAsleep, ')
          ..write('minutesAwakeAfterOnset: $minutesAwakeAfterOnset, ')
          ..write('latency: $latency, ')
          ..write('awakenings: $awakenings, ')
          ..write('efficiency: $efficiency, ')
          ..write('awakeMinutes: $awakeMinutes, ')
          ..write('lightMinutes: $lightMinutes, ')
          ..write('deepMinutes: $deepMinutes, ')
          ..write('remMinutes: $remMinutes, ')
          ..write('timeline: $timeline, ')
          ..write('scoreTotal: $scoreTotal, ')
          ..write('scoreParts: $scoreParts, ')
          ..write('scoreVersion: $scoreVersion, ')
          ..write('partial: $partial, ')
          ..write('edited: $edited, ')
          ..write('interrupted: $interrupted, ')
          ..write('lowSignal: $lowSignal, ')
          ..write('mood: $mood, ')
          ..write('note: $note, ')
          ..write('alarmAt: $alarmAt, ')
          ..write('alarmWindow: $alarmWindow, ')
          ..write('alarmRangAt: $alarmRangAt, ')
          ..write('alarmSnoozes: $alarmSnoozes, ')
          ..write('snoringMinutes: $snoringMinutes, ')
          ..write('coughs: $coughs, ')
          ..write('talking: $talking, ')
          ..write('meanNoise: $meanNoise, ')
          ..write('sourceName: $sourceName, ')
          ..write('phoneStart: $phoneStart, ')
          ..write('sunriseAt: $sunriseAt, ')
          ..write('sunsetAt: $sunsetAt, ')
          ..write('civilDawnAt: $civilDawnAt, ')
          ..write('civilDuskAt: $civilDuskAt, ')
          ..write('tags: $tags, ')
          ..write('soundsPlayed: $soundsPlayed, ')
          ..write('reportSeen: $reportSeen, ')
          ..write('restored: $restored, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deleted: $deleted')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    day,
    startAt,
    startOffset,
    endAt,
    endOffset,
    source,
    minutesAsleep,
    minutesAwakeAfterOnset,
    latency,
    awakenings,
    efficiency,
    awakeMinutes,
    lightMinutes,
    deepMinutes,
    remMinutes,
    timeline,
    scoreTotal,
    scoreParts,
    scoreVersion,
    partial,
    edited,
    interrupted,
    lowSignal,
    mood,
    note,
    alarmAt,
    alarmWindow,
    alarmRangAt,
    alarmSnoozes,
    snoringMinutes,
    coughs,
    talking,
    meanNoise,
    sourceName,
    phoneStart,
    sunriseAt,
    sunsetAt,
    civilDawnAt,
    civilDuskAt,
    tags,
    soundsPlayed,
    reportSeen,
    restored,
    updatedAt,
    deleted,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is NightRow &&
          other.day == this.day &&
          other.startAt == this.startAt &&
          other.startOffset == this.startOffset &&
          other.endAt == this.endAt &&
          other.endOffset == this.endOffset &&
          other.source == this.source &&
          other.minutesAsleep == this.minutesAsleep &&
          other.minutesAwakeAfterOnset == this.minutesAwakeAfterOnset &&
          other.latency == this.latency &&
          other.awakenings == this.awakenings &&
          other.efficiency == this.efficiency &&
          other.awakeMinutes == this.awakeMinutes &&
          other.lightMinutes == this.lightMinutes &&
          other.deepMinutes == this.deepMinutes &&
          other.remMinutes == this.remMinutes &&
          other.timeline == this.timeline &&
          other.scoreTotal == this.scoreTotal &&
          other.scoreParts == this.scoreParts &&
          other.scoreVersion == this.scoreVersion &&
          other.partial == this.partial &&
          other.edited == this.edited &&
          other.interrupted == this.interrupted &&
          other.lowSignal == this.lowSignal &&
          other.mood == this.mood &&
          other.note == this.note &&
          other.alarmAt == this.alarmAt &&
          other.alarmWindow == this.alarmWindow &&
          other.alarmRangAt == this.alarmRangAt &&
          other.alarmSnoozes == this.alarmSnoozes &&
          other.snoringMinutes == this.snoringMinutes &&
          other.coughs == this.coughs &&
          other.talking == this.talking &&
          other.meanNoise == this.meanNoise &&
          other.sourceName == this.sourceName &&
          other.phoneStart == this.phoneStart &&
          other.sunriseAt == this.sunriseAt &&
          other.sunsetAt == this.sunsetAt &&
          other.civilDawnAt == this.civilDawnAt &&
          other.civilDuskAt == this.civilDuskAt &&
          other.tags == this.tags &&
          other.soundsPlayed == this.soundsPlayed &&
          other.reportSeen == this.reportSeen &&
          other.restored == this.restored &&
          other.updatedAt == this.updatedAt &&
          other.deleted == this.deleted);
}

class NightsCompanion extends UpdateCompanion<NightRow> {
  final Value<String> day;
  final Value<DateTime> startAt;
  final Value<int> startOffset;
  final Value<DateTime> endAt;
  final Value<int> endOffset;
  final Value<NightSource> source;
  final Value<int> minutesAsleep;
  final Value<int?> minutesAwakeAfterOnset;
  final Value<int?> latency;
  final Value<int?> awakenings;
  final Value<double?> efficiency;
  final Value<int?> awakeMinutes;
  final Value<int?> lightMinutes;
  final Value<int?> deepMinutes;
  final Value<int?> remMinutes;
  final Value<String> timeline;
  final Value<int> scoreTotal;
  final Value<String> scoreParts;
  final Value<int> scoreVersion;
  final Value<bool> partial;
  final Value<bool> edited;
  final Value<bool> interrupted;
  final Value<bool> lowSignal;
  final Value<int?> mood;
  final Value<String?> note;
  final Value<DateTime?> alarmAt;
  final Value<int?> alarmWindow;
  final Value<DateTime?> alarmRangAt;
  final Value<int?> alarmSnoozes;
  final Value<int?> snoringMinutes;
  final Value<int?> coughs;
  final Value<int?> talking;
  final Value<double?> meanNoise;
  final Value<String?> sourceName;
  final Value<DateTime?> phoneStart;
  final Value<DateTime?> sunriseAt;
  final Value<DateTime?> sunsetAt;
  final Value<DateTime?> civilDawnAt;
  final Value<DateTime?> civilDuskAt;
  final Value<String> tags;
  final Value<String> soundsPlayed;
  final Value<bool> reportSeen;
  final Value<bool> restored;
  final Value<DateTime> updatedAt;
  final Value<bool> deleted;
  final Value<int> rowid;
  const NightsCompanion({
    this.day = const Value.absent(),
    this.startAt = const Value.absent(),
    this.startOffset = const Value.absent(),
    this.endAt = const Value.absent(),
    this.endOffset = const Value.absent(),
    this.source = const Value.absent(),
    this.minutesAsleep = const Value.absent(),
    this.minutesAwakeAfterOnset = const Value.absent(),
    this.latency = const Value.absent(),
    this.awakenings = const Value.absent(),
    this.efficiency = const Value.absent(),
    this.awakeMinutes = const Value.absent(),
    this.lightMinutes = const Value.absent(),
    this.deepMinutes = const Value.absent(),
    this.remMinutes = const Value.absent(),
    this.timeline = const Value.absent(),
    this.scoreTotal = const Value.absent(),
    this.scoreParts = const Value.absent(),
    this.scoreVersion = const Value.absent(),
    this.partial = const Value.absent(),
    this.edited = const Value.absent(),
    this.interrupted = const Value.absent(),
    this.lowSignal = const Value.absent(),
    this.mood = const Value.absent(),
    this.note = const Value.absent(),
    this.alarmAt = const Value.absent(),
    this.alarmWindow = const Value.absent(),
    this.alarmRangAt = const Value.absent(),
    this.alarmSnoozes = const Value.absent(),
    this.snoringMinutes = const Value.absent(),
    this.coughs = const Value.absent(),
    this.talking = const Value.absent(),
    this.meanNoise = const Value.absent(),
    this.sourceName = const Value.absent(),
    this.phoneStart = const Value.absent(),
    this.sunriseAt = const Value.absent(),
    this.sunsetAt = const Value.absent(),
    this.civilDawnAt = const Value.absent(),
    this.civilDuskAt = const Value.absent(),
    this.tags = const Value.absent(),
    this.soundsPlayed = const Value.absent(),
    this.reportSeen = const Value.absent(),
    this.restored = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deleted = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  NightsCompanion.insert({
    required String day,
    required DateTime startAt,
    required int startOffset,
    required DateTime endAt,
    required int endOffset,
    required NightSource source,
    required int minutesAsleep,
    this.minutesAwakeAfterOnset = const Value.absent(),
    this.latency = const Value.absent(),
    this.awakenings = const Value.absent(),
    this.efficiency = const Value.absent(),
    this.awakeMinutes = const Value.absent(),
    this.lightMinutes = const Value.absent(),
    this.deepMinutes = const Value.absent(),
    this.remMinutes = const Value.absent(),
    required String timeline,
    required int scoreTotal,
    required String scoreParts,
    required int scoreVersion,
    required bool partial,
    required bool edited,
    required bool interrupted,
    required bool lowSignal,
    this.mood = const Value.absent(),
    this.note = const Value.absent(),
    this.alarmAt = const Value.absent(),
    this.alarmWindow = const Value.absent(),
    this.alarmRangAt = const Value.absent(),
    this.alarmSnoozes = const Value.absent(),
    this.snoringMinutes = const Value.absent(),
    this.coughs = const Value.absent(),
    this.talking = const Value.absent(),
    this.meanNoise = const Value.absent(),
    this.sourceName = const Value.absent(),
    this.phoneStart = const Value.absent(),
    this.sunriseAt = const Value.absent(),
    this.sunsetAt = const Value.absent(),
    this.civilDawnAt = const Value.absent(),
    this.civilDuskAt = const Value.absent(),
    this.tags = const Value.absent(),
    this.soundsPlayed = const Value.absent(),
    this.reportSeen = const Value.absent(),
    this.restored = const Value.absent(),
    required DateTime updatedAt,
    this.deleted = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : day = Value(day),
       startAt = Value(startAt),
       startOffset = Value(startOffset),
       endAt = Value(endAt),
       endOffset = Value(endOffset),
       source = Value(source),
       minutesAsleep = Value(minutesAsleep),
       timeline = Value(timeline),
       scoreTotal = Value(scoreTotal),
       scoreParts = Value(scoreParts),
       scoreVersion = Value(scoreVersion),
       partial = Value(partial),
       edited = Value(edited),
       interrupted = Value(interrupted),
       lowSignal = Value(lowSignal),
       updatedAt = Value(updatedAt);
  static Insertable<NightRow> custom({
    Expression<String>? day,
    Expression<DateTime>? startAt,
    Expression<int>? startOffset,
    Expression<DateTime>? endAt,
    Expression<int>? endOffset,
    Expression<String>? source,
    Expression<int>? minutesAsleep,
    Expression<int>? minutesAwakeAfterOnset,
    Expression<int>? latency,
    Expression<int>? awakenings,
    Expression<double>? efficiency,
    Expression<int>? awakeMinutes,
    Expression<int>? lightMinutes,
    Expression<int>? deepMinutes,
    Expression<int>? remMinutes,
    Expression<String>? timeline,
    Expression<int>? scoreTotal,
    Expression<String>? scoreParts,
    Expression<int>? scoreVersion,
    Expression<bool>? partial,
    Expression<bool>? edited,
    Expression<bool>? interrupted,
    Expression<bool>? lowSignal,
    Expression<int>? mood,
    Expression<String>? note,
    Expression<DateTime>? alarmAt,
    Expression<int>? alarmWindow,
    Expression<DateTime>? alarmRangAt,
    Expression<int>? alarmSnoozes,
    Expression<int>? snoringMinutes,
    Expression<int>? coughs,
    Expression<int>? talking,
    Expression<double>? meanNoise,
    Expression<String>? sourceName,
    Expression<DateTime>? phoneStart,
    Expression<DateTime>? sunriseAt,
    Expression<DateTime>? sunsetAt,
    Expression<DateTime>? civilDawnAt,
    Expression<DateTime>? civilDuskAt,
    Expression<String>? tags,
    Expression<String>? soundsPlayed,
    Expression<bool>? reportSeen,
    Expression<bool>? restored,
    Expression<DateTime>? updatedAt,
    Expression<bool>? deleted,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (day != null) 'day': day,
      if (startAt != null) 'start_at': startAt,
      if (startOffset != null) 'start_offset': startOffset,
      if (endAt != null) 'end_at': endAt,
      if (endOffset != null) 'end_offset': endOffset,
      if (source != null) 'source': source,
      if (minutesAsleep != null) 'minutes_asleep': minutesAsleep,
      if (minutesAwakeAfterOnset != null)
        'minutes_awake_after_onset': minutesAwakeAfterOnset,
      if (latency != null) 'latency': latency,
      if (awakenings != null) 'awakenings': awakenings,
      if (efficiency != null) 'efficiency': efficiency,
      if (awakeMinutes != null) 'awake_minutes': awakeMinutes,
      if (lightMinutes != null) 'light_minutes': lightMinutes,
      if (deepMinutes != null) 'deep_minutes': deepMinutes,
      if (remMinutes != null) 'rem_minutes': remMinutes,
      if (timeline != null) 'timeline': timeline,
      if (scoreTotal != null) 'score_total': scoreTotal,
      if (scoreParts != null) 'score_parts': scoreParts,
      if (scoreVersion != null) 'score_version': scoreVersion,
      if (partial != null) 'partial': partial,
      if (edited != null) 'edited': edited,
      if (interrupted != null) 'interrupted': interrupted,
      if (lowSignal != null) 'low_signal': lowSignal,
      if (mood != null) 'mood': mood,
      if (note != null) 'note': note,
      if (alarmAt != null) 'alarm_at': alarmAt,
      if (alarmWindow != null) 'alarm_window': alarmWindow,
      if (alarmRangAt != null) 'alarm_rang_at': alarmRangAt,
      if (alarmSnoozes != null) 'alarm_snoozes': alarmSnoozes,
      if (snoringMinutes != null) 'snoring_minutes': snoringMinutes,
      if (coughs != null) 'coughs': coughs,
      if (talking != null) 'talking': talking,
      if (meanNoise != null) 'mean_noise': meanNoise,
      if (sourceName != null) 'source_name': sourceName,
      if (phoneStart != null) 'phone_start': phoneStart,
      if (sunriseAt != null) 'sunrise_at': sunriseAt,
      if (sunsetAt != null) 'sunset_at': sunsetAt,
      if (civilDawnAt != null) 'civil_dawn_at': civilDawnAt,
      if (civilDuskAt != null) 'civil_dusk_at': civilDuskAt,
      if (tags != null) 'tags': tags,
      if (soundsPlayed != null) 'sounds_played': soundsPlayed,
      if (reportSeen != null) 'report_seen': reportSeen,
      if (restored != null) 'restored': restored,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deleted != null) 'deleted': deleted,
      if (rowid != null) 'rowid': rowid,
    });
  }

  NightsCompanion copyWith({
    Value<String>? day,
    Value<DateTime>? startAt,
    Value<int>? startOffset,
    Value<DateTime>? endAt,
    Value<int>? endOffset,
    Value<NightSource>? source,
    Value<int>? minutesAsleep,
    Value<int?>? minutesAwakeAfterOnset,
    Value<int?>? latency,
    Value<int?>? awakenings,
    Value<double?>? efficiency,
    Value<int?>? awakeMinutes,
    Value<int?>? lightMinutes,
    Value<int?>? deepMinutes,
    Value<int?>? remMinutes,
    Value<String>? timeline,
    Value<int>? scoreTotal,
    Value<String>? scoreParts,
    Value<int>? scoreVersion,
    Value<bool>? partial,
    Value<bool>? edited,
    Value<bool>? interrupted,
    Value<bool>? lowSignal,
    Value<int?>? mood,
    Value<String?>? note,
    Value<DateTime?>? alarmAt,
    Value<int?>? alarmWindow,
    Value<DateTime?>? alarmRangAt,
    Value<int?>? alarmSnoozes,
    Value<int?>? snoringMinutes,
    Value<int?>? coughs,
    Value<int?>? talking,
    Value<double?>? meanNoise,
    Value<String?>? sourceName,
    Value<DateTime?>? phoneStart,
    Value<DateTime?>? sunriseAt,
    Value<DateTime?>? sunsetAt,
    Value<DateTime?>? civilDawnAt,
    Value<DateTime?>? civilDuskAt,
    Value<String>? tags,
    Value<String>? soundsPlayed,
    Value<bool>? reportSeen,
    Value<bool>? restored,
    Value<DateTime>? updatedAt,
    Value<bool>? deleted,
    Value<int>? rowid,
  }) {
    return NightsCompanion(
      day: day ?? this.day,
      startAt: startAt ?? this.startAt,
      startOffset: startOffset ?? this.startOffset,
      endAt: endAt ?? this.endAt,
      endOffset: endOffset ?? this.endOffset,
      source: source ?? this.source,
      minutesAsleep: minutesAsleep ?? this.minutesAsleep,
      minutesAwakeAfterOnset:
          minutesAwakeAfterOnset ?? this.minutesAwakeAfterOnset,
      latency: latency ?? this.latency,
      awakenings: awakenings ?? this.awakenings,
      efficiency: efficiency ?? this.efficiency,
      awakeMinutes: awakeMinutes ?? this.awakeMinutes,
      lightMinutes: lightMinutes ?? this.lightMinutes,
      deepMinutes: deepMinutes ?? this.deepMinutes,
      remMinutes: remMinutes ?? this.remMinutes,
      timeline: timeline ?? this.timeline,
      scoreTotal: scoreTotal ?? this.scoreTotal,
      scoreParts: scoreParts ?? this.scoreParts,
      scoreVersion: scoreVersion ?? this.scoreVersion,
      partial: partial ?? this.partial,
      edited: edited ?? this.edited,
      interrupted: interrupted ?? this.interrupted,
      lowSignal: lowSignal ?? this.lowSignal,
      mood: mood ?? this.mood,
      note: note ?? this.note,
      alarmAt: alarmAt ?? this.alarmAt,
      alarmWindow: alarmWindow ?? this.alarmWindow,
      alarmRangAt: alarmRangAt ?? this.alarmRangAt,
      alarmSnoozes: alarmSnoozes ?? this.alarmSnoozes,
      snoringMinutes: snoringMinutes ?? this.snoringMinutes,
      coughs: coughs ?? this.coughs,
      talking: talking ?? this.talking,
      meanNoise: meanNoise ?? this.meanNoise,
      sourceName: sourceName ?? this.sourceName,
      phoneStart: phoneStart ?? this.phoneStart,
      sunriseAt: sunriseAt ?? this.sunriseAt,
      sunsetAt: sunsetAt ?? this.sunsetAt,
      civilDawnAt: civilDawnAt ?? this.civilDawnAt,
      civilDuskAt: civilDuskAt ?? this.civilDuskAt,
      tags: tags ?? this.tags,
      soundsPlayed: soundsPlayed ?? this.soundsPlayed,
      reportSeen: reportSeen ?? this.reportSeen,
      restored: restored ?? this.restored,
      updatedAt: updatedAt ?? this.updatedAt,
      deleted: deleted ?? this.deleted,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (day.present) {
      map['day'] = Variable<String>(day.value);
    }
    if (startAt.present) {
      map['start_at'] = Variable<DateTime>(startAt.value);
    }
    if (startOffset.present) {
      map['start_offset'] = Variable<int>(startOffset.value);
    }
    if (endAt.present) {
      map['end_at'] = Variable<DateTime>(endAt.value);
    }
    if (endOffset.present) {
      map['end_offset'] = Variable<int>(endOffset.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(
        $NightsTable.$convertersource.toSql(source.value),
      );
    }
    if (minutesAsleep.present) {
      map['minutes_asleep'] = Variable<int>(minutesAsleep.value);
    }
    if (minutesAwakeAfterOnset.present) {
      map['minutes_awake_after_onset'] = Variable<int>(
        minutesAwakeAfterOnset.value,
      );
    }
    if (latency.present) {
      map['latency'] = Variable<int>(latency.value);
    }
    if (awakenings.present) {
      map['awakenings'] = Variable<int>(awakenings.value);
    }
    if (efficiency.present) {
      map['efficiency'] = Variable<double>(efficiency.value);
    }
    if (awakeMinutes.present) {
      map['awake_minutes'] = Variable<int>(awakeMinutes.value);
    }
    if (lightMinutes.present) {
      map['light_minutes'] = Variable<int>(lightMinutes.value);
    }
    if (deepMinutes.present) {
      map['deep_minutes'] = Variable<int>(deepMinutes.value);
    }
    if (remMinutes.present) {
      map['rem_minutes'] = Variable<int>(remMinutes.value);
    }
    if (timeline.present) {
      map['timeline'] = Variable<String>(timeline.value);
    }
    if (scoreTotal.present) {
      map['score_total'] = Variable<int>(scoreTotal.value);
    }
    if (scoreParts.present) {
      map['score_parts'] = Variable<String>(scoreParts.value);
    }
    if (scoreVersion.present) {
      map['score_version'] = Variable<int>(scoreVersion.value);
    }
    if (partial.present) {
      map['partial'] = Variable<bool>(partial.value);
    }
    if (edited.present) {
      map['edited'] = Variable<bool>(edited.value);
    }
    if (interrupted.present) {
      map['interrupted'] = Variable<bool>(interrupted.value);
    }
    if (lowSignal.present) {
      map['low_signal'] = Variable<bool>(lowSignal.value);
    }
    if (mood.present) {
      map['mood'] = Variable<int>(mood.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (alarmAt.present) {
      map['alarm_at'] = Variable<DateTime>(alarmAt.value);
    }
    if (alarmWindow.present) {
      map['alarm_window'] = Variable<int>(alarmWindow.value);
    }
    if (alarmRangAt.present) {
      map['alarm_rang_at'] = Variable<DateTime>(alarmRangAt.value);
    }
    if (alarmSnoozes.present) {
      map['alarm_snoozes'] = Variable<int>(alarmSnoozes.value);
    }
    if (snoringMinutes.present) {
      map['snoring_minutes'] = Variable<int>(snoringMinutes.value);
    }
    if (coughs.present) {
      map['coughs'] = Variable<int>(coughs.value);
    }
    if (talking.present) {
      map['talking'] = Variable<int>(talking.value);
    }
    if (meanNoise.present) {
      map['mean_noise'] = Variable<double>(meanNoise.value);
    }
    if (sourceName.present) {
      map['source_name'] = Variable<String>(sourceName.value);
    }
    if (phoneStart.present) {
      map['phone_start'] = Variable<DateTime>(phoneStart.value);
    }
    if (sunriseAt.present) {
      map['sunrise_at'] = Variable<DateTime>(sunriseAt.value);
    }
    if (sunsetAt.present) {
      map['sunset_at'] = Variable<DateTime>(sunsetAt.value);
    }
    if (civilDawnAt.present) {
      map['civil_dawn_at'] = Variable<DateTime>(civilDawnAt.value);
    }
    if (civilDuskAt.present) {
      map['civil_dusk_at'] = Variable<DateTime>(civilDuskAt.value);
    }
    if (tags.present) {
      map['tags'] = Variable<String>(tags.value);
    }
    if (soundsPlayed.present) {
      map['sounds_played'] = Variable<String>(soundsPlayed.value);
    }
    if (reportSeen.present) {
      map['report_seen'] = Variable<bool>(reportSeen.value);
    }
    if (restored.present) {
      map['restored'] = Variable<bool>(restored.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<bool>(deleted.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('NightsCompanion(')
          ..write('day: $day, ')
          ..write('startAt: $startAt, ')
          ..write('startOffset: $startOffset, ')
          ..write('endAt: $endAt, ')
          ..write('endOffset: $endOffset, ')
          ..write('source: $source, ')
          ..write('minutesAsleep: $minutesAsleep, ')
          ..write('minutesAwakeAfterOnset: $minutesAwakeAfterOnset, ')
          ..write('latency: $latency, ')
          ..write('awakenings: $awakenings, ')
          ..write('efficiency: $efficiency, ')
          ..write('awakeMinutes: $awakeMinutes, ')
          ..write('lightMinutes: $lightMinutes, ')
          ..write('deepMinutes: $deepMinutes, ')
          ..write('remMinutes: $remMinutes, ')
          ..write('timeline: $timeline, ')
          ..write('scoreTotal: $scoreTotal, ')
          ..write('scoreParts: $scoreParts, ')
          ..write('scoreVersion: $scoreVersion, ')
          ..write('partial: $partial, ')
          ..write('edited: $edited, ')
          ..write('interrupted: $interrupted, ')
          ..write('lowSignal: $lowSignal, ')
          ..write('mood: $mood, ')
          ..write('note: $note, ')
          ..write('alarmAt: $alarmAt, ')
          ..write('alarmWindow: $alarmWindow, ')
          ..write('alarmRangAt: $alarmRangAt, ')
          ..write('alarmSnoozes: $alarmSnoozes, ')
          ..write('snoringMinutes: $snoringMinutes, ')
          ..write('coughs: $coughs, ')
          ..write('talking: $talking, ')
          ..write('meanNoise: $meanNoise, ')
          ..write('sourceName: $sourceName, ')
          ..write('phoneStart: $phoneStart, ')
          ..write('sunriseAt: $sunriseAt, ')
          ..write('sunsetAt: $sunsetAt, ')
          ..write('civilDawnAt: $civilDawnAt, ')
          ..write('civilDuskAt: $civilDuskAt, ')
          ..write('tags: $tags, ')
          ..write('soundsPlayed: $soundsPlayed, ')
          ..write('reportSeen: $reportSeen, ')
          ..write('restored: $restored, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deleted: $deleted, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $NightVitalsTable extends NightVitals
    with TableInfo<$NightVitalsTable, NightVitalsRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $NightVitalsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _dayMeta = const VerificationMeta('day');
  @override
  late final GeneratedColumn<String> day = GeneratedColumn<String>(
    'day',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lowestHeartRateMeta = const VerificationMeta(
    'lowestHeartRate',
  );
  @override
  late final GeneratedColumn<int> lowestHeartRate = GeneratedColumn<int>(
    'lowest_heart_rate',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _averageHeartRateMeta = const VerificationMeta(
    'averageHeartRate',
  );
  @override
  late final GeneratedColumn<int> averageHeartRate = GeneratedColumn<int>(
    'average_heart_rate',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _hrvSdnnMeta = const VerificationMeta(
    'hrvSdnn',
  );
  @override
  late final GeneratedColumn<double> hrvSdnn = GeneratedColumn<double>(
    'hrv_sdnn',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _hrvRmssdMeta = const VerificationMeta(
    'hrvRmssd',
  );
  @override
  late final GeneratedColumn<double> hrvRmssd = GeneratedColumn<double>(
    'hrv_rmssd',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _respiratoryRateMeta = const VerificationMeta(
    'respiratoryRate',
  );
  @override
  late final GeneratedColumn<double> respiratoryRate = GeneratedColumn<double>(
    'respiratory_rate',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _oxygenSaturationMeta = const VerificationMeta(
    'oxygenSaturation',
  );
  @override
  late final GeneratedColumn<double> oxygenSaturation = GeneratedColumn<double>(
    'oxygen_saturation',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _wristTemperatureMeta = const VerificationMeta(
    'wristTemperature',
  );
  @override
  late final GeneratedColumn<double> wristTemperature = GeneratedColumn<double>(
    'wrist_temperature',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    day,
    lowestHeartRate,
    averageHeartRate,
    hrvSdnn,
    hrvRmssd,
    respiratoryRate,
    oxygenSaturation,
    wristTemperature,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'night_vitals';
  @override
  VerificationContext validateIntegrity(
    Insertable<NightVitalsRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('day')) {
      context.handle(
        _dayMeta,
        day.isAcceptableOrUnknown(data['day']!, _dayMeta),
      );
    } else if (isInserting) {
      context.missing(_dayMeta);
    }
    if (data.containsKey('lowest_heart_rate')) {
      context.handle(
        _lowestHeartRateMeta,
        lowestHeartRate.isAcceptableOrUnknown(
          data['lowest_heart_rate']!,
          _lowestHeartRateMeta,
        ),
      );
    }
    if (data.containsKey('average_heart_rate')) {
      context.handle(
        _averageHeartRateMeta,
        averageHeartRate.isAcceptableOrUnknown(
          data['average_heart_rate']!,
          _averageHeartRateMeta,
        ),
      );
    }
    if (data.containsKey('hrv_sdnn')) {
      context.handle(
        _hrvSdnnMeta,
        hrvSdnn.isAcceptableOrUnknown(data['hrv_sdnn']!, _hrvSdnnMeta),
      );
    }
    if (data.containsKey('hrv_rmssd')) {
      context.handle(
        _hrvRmssdMeta,
        hrvRmssd.isAcceptableOrUnknown(data['hrv_rmssd']!, _hrvRmssdMeta),
      );
    }
    if (data.containsKey('respiratory_rate')) {
      context.handle(
        _respiratoryRateMeta,
        respiratoryRate.isAcceptableOrUnknown(
          data['respiratory_rate']!,
          _respiratoryRateMeta,
        ),
      );
    }
    if (data.containsKey('oxygen_saturation')) {
      context.handle(
        _oxygenSaturationMeta,
        oxygenSaturation.isAcceptableOrUnknown(
          data['oxygen_saturation']!,
          _oxygenSaturationMeta,
        ),
      );
    }
    if (data.containsKey('wrist_temperature')) {
      context.handle(
        _wristTemperatureMeta,
        wristTemperature.isAcceptableOrUnknown(
          data['wrist_temperature']!,
          _wristTemperatureMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {day};
  @override
  NightVitalsRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return NightVitalsRow(
      day: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}day'],
      )!,
      lowestHeartRate: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}lowest_heart_rate'],
      ),
      averageHeartRate: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}average_heart_rate'],
      ),
      hrvSdnn: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}hrv_sdnn'],
      ),
      hrvRmssd: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}hrv_rmssd'],
      ),
      respiratoryRate: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}respiratory_rate'],
      ),
      oxygenSaturation: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}oxygen_saturation'],
      ),
      wristTemperature: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}wrist_temperature'],
      ),
    );
  }

  @override
  $NightVitalsTable createAlias(String alias) {
    return $NightVitalsTable(attachedDatabase, alias);
  }
}

class NightVitalsRow extends DataClass implements Insertable<NightVitalsRow> {
  /// `yyyy-mm-dd`, the night's day.
  final String day;
  final int? lowestHeartRate;
  final int? averageHeartRate;
  final double? hrvSdnn;
  final double? hrvRmssd;
  final double? respiratoryRate;
  final double? oxygenSaturation;
  final double? wristTemperature;
  const NightVitalsRow({
    required this.day,
    this.lowestHeartRate,
    this.averageHeartRate,
    this.hrvSdnn,
    this.hrvRmssd,
    this.respiratoryRate,
    this.oxygenSaturation,
    this.wristTemperature,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['day'] = Variable<String>(day);
    if (!nullToAbsent || lowestHeartRate != null) {
      map['lowest_heart_rate'] = Variable<int>(lowestHeartRate);
    }
    if (!nullToAbsent || averageHeartRate != null) {
      map['average_heart_rate'] = Variable<int>(averageHeartRate);
    }
    if (!nullToAbsent || hrvSdnn != null) {
      map['hrv_sdnn'] = Variable<double>(hrvSdnn);
    }
    if (!nullToAbsent || hrvRmssd != null) {
      map['hrv_rmssd'] = Variable<double>(hrvRmssd);
    }
    if (!nullToAbsent || respiratoryRate != null) {
      map['respiratory_rate'] = Variable<double>(respiratoryRate);
    }
    if (!nullToAbsent || oxygenSaturation != null) {
      map['oxygen_saturation'] = Variable<double>(oxygenSaturation);
    }
    if (!nullToAbsent || wristTemperature != null) {
      map['wrist_temperature'] = Variable<double>(wristTemperature);
    }
    return map;
  }

  NightVitalsCompanion toCompanion(bool nullToAbsent) {
    return NightVitalsCompanion(
      day: Value(day),
      lowestHeartRate: lowestHeartRate == null && nullToAbsent
          ? const Value.absent()
          : Value(lowestHeartRate),
      averageHeartRate: averageHeartRate == null && nullToAbsent
          ? const Value.absent()
          : Value(averageHeartRate),
      hrvSdnn: hrvSdnn == null && nullToAbsent
          ? const Value.absent()
          : Value(hrvSdnn),
      hrvRmssd: hrvRmssd == null && nullToAbsent
          ? const Value.absent()
          : Value(hrvRmssd),
      respiratoryRate: respiratoryRate == null && nullToAbsent
          ? const Value.absent()
          : Value(respiratoryRate),
      oxygenSaturation: oxygenSaturation == null && nullToAbsent
          ? const Value.absent()
          : Value(oxygenSaturation),
      wristTemperature: wristTemperature == null && nullToAbsent
          ? const Value.absent()
          : Value(wristTemperature),
    );
  }

  factory NightVitalsRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return NightVitalsRow(
      day: serializer.fromJson<String>(json['day']),
      lowestHeartRate: serializer.fromJson<int?>(json['lowestHeartRate']),
      averageHeartRate: serializer.fromJson<int?>(json['averageHeartRate']),
      hrvSdnn: serializer.fromJson<double?>(json['hrvSdnn']),
      hrvRmssd: serializer.fromJson<double?>(json['hrvRmssd']),
      respiratoryRate: serializer.fromJson<double?>(json['respiratoryRate']),
      oxygenSaturation: serializer.fromJson<double?>(json['oxygenSaturation']),
      wristTemperature: serializer.fromJson<double?>(json['wristTemperature']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'day': serializer.toJson<String>(day),
      'lowestHeartRate': serializer.toJson<int?>(lowestHeartRate),
      'averageHeartRate': serializer.toJson<int?>(averageHeartRate),
      'hrvSdnn': serializer.toJson<double?>(hrvSdnn),
      'hrvRmssd': serializer.toJson<double?>(hrvRmssd),
      'respiratoryRate': serializer.toJson<double?>(respiratoryRate),
      'oxygenSaturation': serializer.toJson<double?>(oxygenSaturation),
      'wristTemperature': serializer.toJson<double?>(wristTemperature),
    };
  }

  NightVitalsRow copyWith({
    String? day,
    Value<int?> lowestHeartRate = const Value.absent(),
    Value<int?> averageHeartRate = const Value.absent(),
    Value<double?> hrvSdnn = const Value.absent(),
    Value<double?> hrvRmssd = const Value.absent(),
    Value<double?> respiratoryRate = const Value.absent(),
    Value<double?> oxygenSaturation = const Value.absent(),
    Value<double?> wristTemperature = const Value.absent(),
  }) => NightVitalsRow(
    day: day ?? this.day,
    lowestHeartRate: lowestHeartRate.present
        ? lowestHeartRate.value
        : this.lowestHeartRate,
    averageHeartRate: averageHeartRate.present
        ? averageHeartRate.value
        : this.averageHeartRate,
    hrvSdnn: hrvSdnn.present ? hrvSdnn.value : this.hrvSdnn,
    hrvRmssd: hrvRmssd.present ? hrvRmssd.value : this.hrvRmssd,
    respiratoryRate: respiratoryRate.present
        ? respiratoryRate.value
        : this.respiratoryRate,
    oxygenSaturation: oxygenSaturation.present
        ? oxygenSaturation.value
        : this.oxygenSaturation,
    wristTemperature: wristTemperature.present
        ? wristTemperature.value
        : this.wristTemperature,
  );
  NightVitalsRow copyWithCompanion(NightVitalsCompanion data) {
    return NightVitalsRow(
      day: data.day.present ? data.day.value : this.day,
      lowestHeartRate: data.lowestHeartRate.present
          ? data.lowestHeartRate.value
          : this.lowestHeartRate,
      averageHeartRate: data.averageHeartRate.present
          ? data.averageHeartRate.value
          : this.averageHeartRate,
      hrvSdnn: data.hrvSdnn.present ? data.hrvSdnn.value : this.hrvSdnn,
      hrvRmssd: data.hrvRmssd.present ? data.hrvRmssd.value : this.hrvRmssd,
      respiratoryRate: data.respiratoryRate.present
          ? data.respiratoryRate.value
          : this.respiratoryRate,
      oxygenSaturation: data.oxygenSaturation.present
          ? data.oxygenSaturation.value
          : this.oxygenSaturation,
      wristTemperature: data.wristTemperature.present
          ? data.wristTemperature.value
          : this.wristTemperature,
    );
  }

  @override
  String toString() {
    return (StringBuffer('NightVitalsRow(')
          ..write('day: $day, ')
          ..write('lowestHeartRate: $lowestHeartRate, ')
          ..write('averageHeartRate: $averageHeartRate, ')
          ..write('hrvSdnn: $hrvSdnn, ')
          ..write('hrvRmssd: $hrvRmssd, ')
          ..write('respiratoryRate: $respiratoryRate, ')
          ..write('oxygenSaturation: $oxygenSaturation, ')
          ..write('wristTemperature: $wristTemperature')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    day,
    lowestHeartRate,
    averageHeartRate,
    hrvSdnn,
    hrvRmssd,
    respiratoryRate,
    oxygenSaturation,
    wristTemperature,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is NightVitalsRow &&
          other.day == this.day &&
          other.lowestHeartRate == this.lowestHeartRate &&
          other.averageHeartRate == this.averageHeartRate &&
          other.hrvSdnn == this.hrvSdnn &&
          other.hrvRmssd == this.hrvRmssd &&
          other.respiratoryRate == this.respiratoryRate &&
          other.oxygenSaturation == this.oxygenSaturation &&
          other.wristTemperature == this.wristTemperature);
}

class NightVitalsCompanion extends UpdateCompanion<NightVitalsRow> {
  final Value<String> day;
  final Value<int?> lowestHeartRate;
  final Value<int?> averageHeartRate;
  final Value<double?> hrvSdnn;
  final Value<double?> hrvRmssd;
  final Value<double?> respiratoryRate;
  final Value<double?> oxygenSaturation;
  final Value<double?> wristTemperature;
  final Value<int> rowid;
  const NightVitalsCompanion({
    this.day = const Value.absent(),
    this.lowestHeartRate = const Value.absent(),
    this.averageHeartRate = const Value.absent(),
    this.hrvSdnn = const Value.absent(),
    this.hrvRmssd = const Value.absent(),
    this.respiratoryRate = const Value.absent(),
    this.oxygenSaturation = const Value.absent(),
    this.wristTemperature = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  NightVitalsCompanion.insert({
    required String day,
    this.lowestHeartRate = const Value.absent(),
    this.averageHeartRate = const Value.absent(),
    this.hrvSdnn = const Value.absent(),
    this.hrvRmssd = const Value.absent(),
    this.respiratoryRate = const Value.absent(),
    this.oxygenSaturation = const Value.absent(),
    this.wristTemperature = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : day = Value(day);
  static Insertable<NightVitalsRow> custom({
    Expression<String>? day,
    Expression<int>? lowestHeartRate,
    Expression<int>? averageHeartRate,
    Expression<double>? hrvSdnn,
    Expression<double>? hrvRmssd,
    Expression<double>? respiratoryRate,
    Expression<double>? oxygenSaturation,
    Expression<double>? wristTemperature,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (day != null) 'day': day,
      if (lowestHeartRate != null) 'lowest_heart_rate': lowestHeartRate,
      if (averageHeartRate != null) 'average_heart_rate': averageHeartRate,
      if (hrvSdnn != null) 'hrv_sdnn': hrvSdnn,
      if (hrvRmssd != null) 'hrv_rmssd': hrvRmssd,
      if (respiratoryRate != null) 'respiratory_rate': respiratoryRate,
      if (oxygenSaturation != null) 'oxygen_saturation': oxygenSaturation,
      if (wristTemperature != null) 'wrist_temperature': wristTemperature,
      if (rowid != null) 'rowid': rowid,
    });
  }

  NightVitalsCompanion copyWith({
    Value<String>? day,
    Value<int?>? lowestHeartRate,
    Value<int?>? averageHeartRate,
    Value<double?>? hrvSdnn,
    Value<double?>? hrvRmssd,
    Value<double?>? respiratoryRate,
    Value<double?>? oxygenSaturation,
    Value<double?>? wristTemperature,
    Value<int>? rowid,
  }) {
    return NightVitalsCompanion(
      day: day ?? this.day,
      lowestHeartRate: lowestHeartRate ?? this.lowestHeartRate,
      averageHeartRate: averageHeartRate ?? this.averageHeartRate,
      hrvSdnn: hrvSdnn ?? this.hrvSdnn,
      hrvRmssd: hrvRmssd ?? this.hrvRmssd,
      respiratoryRate: respiratoryRate ?? this.respiratoryRate,
      oxygenSaturation: oxygenSaturation ?? this.oxygenSaturation,
      wristTemperature: wristTemperature ?? this.wristTemperature,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (day.present) {
      map['day'] = Variable<String>(day.value);
    }
    if (lowestHeartRate.present) {
      map['lowest_heart_rate'] = Variable<int>(lowestHeartRate.value);
    }
    if (averageHeartRate.present) {
      map['average_heart_rate'] = Variable<int>(averageHeartRate.value);
    }
    if (hrvSdnn.present) {
      map['hrv_sdnn'] = Variable<double>(hrvSdnn.value);
    }
    if (hrvRmssd.present) {
      map['hrv_rmssd'] = Variable<double>(hrvRmssd.value);
    }
    if (respiratoryRate.present) {
      map['respiratory_rate'] = Variable<double>(respiratoryRate.value);
    }
    if (oxygenSaturation.present) {
      map['oxygen_saturation'] = Variable<double>(oxygenSaturation.value);
    }
    if (wristTemperature.present) {
      map['wrist_temperature'] = Variable<double>(wristTemperature.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('NightVitalsCompanion(')
          ..write('day: $day, ')
          ..write('lowestHeartRate: $lowestHeartRate, ')
          ..write('averageHeartRate: $averageHeartRate, ')
          ..write('hrvSdnn: $hrvSdnn, ')
          ..write('hrvRmssd: $hrvRmssd, ')
          ..write('respiratoryRate: $respiratoryRate, ')
          ..write('oxygenSaturation: $oxygenSaturation, ')
          ..write('wristTemperature: $wristTemperature, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SettingsTable extends Settings
    with TableInfo<$SettingsTable, SettingRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
    'key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<String> value = GeneratedColumn<String>(
    'value',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [key, value];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'settings';
  @override
  VerificationContext validateIntegrity(
    Insertable<SettingRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('key')) {
      context.handle(
        _keyMeta,
        key.isAcceptableOrUnknown(data['key']!, _keyMeta),
      );
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  SettingRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SettingRow(
      key: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}value'],
      )!,
    );
  }

  @override
  $SettingsTable createAlias(String alias) {
    return $SettingsTable(attachedDatabase, alias);
  }
}

class SettingRow extends DataClass implements Insertable<SettingRow> {
  final String key;
  final String value;
  const SettingRow({required this.key, required this.value});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    map['value'] = Variable<String>(value);
    return map;
  }

  SettingsCompanion toCompanion(bool nullToAbsent) {
    return SettingsCompanion(key: Value(key), value: Value(value));
  }

  factory SettingRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SettingRow(
      key: serializer.fromJson<String>(json['key']),
      value: serializer.fromJson<String>(json['value']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'key': serializer.toJson<String>(key),
      'value': serializer.toJson<String>(value),
    };
  }

  SettingRow copyWith({String? key, String? value}) =>
      SettingRow(key: key ?? this.key, value: value ?? this.value);
  SettingRow copyWithCompanion(SettingsCompanion data) {
    return SettingRow(
      key: data.key.present ? data.key.value : this.key,
      value: data.value.present ? data.value.value : this.value,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SettingRow(')
          ..write('key: $key, ')
          ..write('value: $value')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(key, value);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SettingRow &&
          other.key == this.key &&
          other.value == this.value);
}

class SettingsCompanion extends UpdateCompanion<SettingRow> {
  final Value<String> key;
  final Value<String> value;
  final Value<int> rowid;
  const SettingsCompanion({
    this.key = const Value.absent(),
    this.value = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SettingsCompanion.insert({
    required String key,
    required String value,
    this.rowid = const Value.absent(),
  }) : key = Value(key),
       value = Value(value);
  static Insertable<SettingRow> custom({
    Expression<String>? key,
    Expression<String>? value,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (key != null) 'key': key,
      if (value != null) 'value': value,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SettingsCompanion copyWith({
    Value<String>? key,
    Value<String>? value,
    Value<int>? rowid,
  }) {
    return SettingsCompanion(
      key: key ?? this.key,
      value: value ?? this.value,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (value.present) {
      map['value'] = Variable<String>(value.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SettingsCompanion(')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SoundEventsTable extends SoundEvents
    with TableInfo<$SoundEventsTable, SoundEventRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SoundEventsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _dayMeta = const VerificationMeta('day');
  @override
  late final GeneratedColumn<String> day = GeneratedColumn<String>(
    'day',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _atMeta = const VerificationMeta('at');
  @override
  late final GeneratedColumn<DateTime> at = GeneratedColumn<DateTime>(
    'at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lengthMsMeta = const VerificationMeta(
    'lengthMs',
  );
  @override
  late final GeneratedColumn<int> lengthMs = GeneratedColumn<int>(
    'length_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<SoundKind, String> kind =
      GeneratedColumn<String>(
        'kind',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<SoundKind>($SoundEventsTable.$converterkind);
  static const VerificationMeta _peakMeta = const VerificationMeta('peak');
  @override
  late final GeneratedColumn<double> peak = GeneratedColumn<double>(
    'peak',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _confidenceMeta = const VerificationMeta(
    'confidence',
  );
  @override
  late final GeneratedColumn<double> confidence = GeneratedColumn<double>(
    'confidence',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _modelMeta = const VerificationMeta('model');
  @override
  late final GeneratedColumn<String> model = GeneratedColumn<String>(
    'model',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<SoundKind?, String> label =
      GeneratedColumn<String>(
        'label',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<SoundKind?>($SoundEventsTable.$converterlabeln);
  static const VerificationMeta _clipMeta = const VerificationMeta('clip');
  @override
  late final GeneratedColumn<String> clip = GeneratedColumn<String>(
    'clip',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _clipDeletedMeta = const VerificationMeta(
    'clipDeleted',
  );
  @override
  late final GeneratedColumn<bool> clipDeleted = GeneratedColumn<bool>(
    'clip_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("clip_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _backedUpMeta = const VerificationMeta(
    'backedUp',
  );
  @override
  late final GeneratedColumn<bool> backedUp = GeneratedColumn<bool>(
    'backed_up',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("backed_up" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _nightDeletedMeta = const VerificationMeta(
    'nightDeleted',
  );
  @override
  late final GeneratedColumn<bool> nightDeleted = GeneratedColumn<bool>(
    'night_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("night_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    day,
    id,
    at,
    lengthMs,
    kind,
    peak,
    confidence,
    model,
    label,
    clip,
    clipDeleted,
    backedUp,
    nightDeleted,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sound_events';
  @override
  VerificationContext validateIntegrity(
    Insertable<SoundEventRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('day')) {
      context.handle(
        _dayMeta,
        day.isAcceptableOrUnknown(data['day']!, _dayMeta),
      );
    } else if (isInserting) {
      context.missing(_dayMeta);
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('at')) {
      context.handle(_atMeta, at.isAcceptableOrUnknown(data['at']!, _atMeta));
    } else if (isInserting) {
      context.missing(_atMeta);
    }
    if (data.containsKey('length_ms')) {
      context.handle(
        _lengthMsMeta,
        lengthMs.isAcceptableOrUnknown(data['length_ms']!, _lengthMsMeta),
      );
    } else if (isInserting) {
      context.missing(_lengthMsMeta);
    }
    if (data.containsKey('peak')) {
      context.handle(
        _peakMeta,
        peak.isAcceptableOrUnknown(data['peak']!, _peakMeta),
      );
    } else if (isInserting) {
      context.missing(_peakMeta);
    }
    if (data.containsKey('confidence')) {
      context.handle(
        _confidenceMeta,
        confidence.isAcceptableOrUnknown(data['confidence']!, _confidenceMeta),
      );
    }
    if (data.containsKey('model')) {
      context.handle(
        _modelMeta,
        model.isAcceptableOrUnknown(data['model']!, _modelMeta),
      );
    }
    if (data.containsKey('clip')) {
      context.handle(
        _clipMeta,
        clip.isAcceptableOrUnknown(data['clip']!, _clipMeta),
      );
    }
    if (data.containsKey('clip_deleted')) {
      context.handle(
        _clipDeletedMeta,
        clipDeleted.isAcceptableOrUnknown(
          data['clip_deleted']!,
          _clipDeletedMeta,
        ),
      );
    }
    if (data.containsKey('backed_up')) {
      context.handle(
        _backedUpMeta,
        backedUp.isAcceptableOrUnknown(data['backed_up']!, _backedUpMeta),
      );
    }
    if (data.containsKey('night_deleted')) {
      context.handle(
        _nightDeletedMeta,
        nightDeleted.isAcceptableOrUnknown(
          data['night_deleted']!,
          _nightDeletedMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {day, id};
  @override
  SoundEventRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SoundEventRow(
      day: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}day'],
      )!,
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      at: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}at'],
      )!,
      lengthMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}length_ms'],
      )!,
      kind: $SoundEventsTable.$converterkind.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}kind'],
        )!,
      ),
      peak: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}peak'],
      )!,
      confidence: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}confidence'],
      ),
      model: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}model'],
      ),
      label: $SoundEventsTable.$converterlabeln.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}label'],
        ),
      ),
      clip: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}clip'],
      ),
      clipDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}clip_deleted'],
      )!,
      backedUp: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}backed_up'],
      )!,
      nightDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}night_deleted'],
      )!,
    );
  }

  @override
  $SoundEventsTable createAlias(String alias) {
    return $SoundEventsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<SoundKind, String, String> $converterkind =
      const EnumNameConverter<SoundKind>(SoundKind.values);
  static JsonTypeConverter2<SoundKind, String, String> $converterlabel =
      const EnumNameConverter<SoundKind>(SoundKind.values);
  static JsonTypeConverter2<SoundKind?, String?, String?> $converterlabeln =
      JsonTypeConverter2.asNullable($converterlabel);
}

class SoundEventRow extends DataClass implements Insertable<SoundEventRow> {
  /// `yyyy-mm-dd`, the night's day.
  final String day;
  final String id;
  final DateTime at;
  final int lengthMs;
  final SoundKind kind;

  /// dBFS.
  final double peak;

  /// The classifier's, 0-1; null for noise.
  final double? confidence;

  /// The classifier's id; null for events kept before v12.
  final String? model;

  /// The user's answer to the report's question; null until answered.
  final SoundKind? label;

  /// The clip's file name beside the night log.
  final String? clip;
  final bool clipDeleted;
  final bool backedUp;

  /// Its night was deleted: no night shows it, and it stays, without its
  /// clip, only until its backup is removed.
  final bool nightDeleted;
  const SoundEventRow({
    required this.day,
    required this.id,
    required this.at,
    required this.lengthMs,
    required this.kind,
    required this.peak,
    this.confidence,
    this.model,
    this.label,
    this.clip,
    required this.clipDeleted,
    required this.backedUp,
    required this.nightDeleted,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['day'] = Variable<String>(day);
    map['id'] = Variable<String>(id);
    map['at'] = Variable<DateTime>(at);
    map['length_ms'] = Variable<int>(lengthMs);
    {
      map['kind'] = Variable<String>(
        $SoundEventsTable.$converterkind.toSql(kind),
      );
    }
    map['peak'] = Variable<double>(peak);
    if (!nullToAbsent || confidence != null) {
      map['confidence'] = Variable<double>(confidence);
    }
    if (!nullToAbsent || model != null) {
      map['model'] = Variable<String>(model);
    }
    if (!nullToAbsent || label != null) {
      map['label'] = Variable<String>(
        $SoundEventsTable.$converterlabeln.toSql(label),
      );
    }
    if (!nullToAbsent || clip != null) {
      map['clip'] = Variable<String>(clip);
    }
    map['clip_deleted'] = Variable<bool>(clipDeleted);
    map['backed_up'] = Variable<bool>(backedUp);
    map['night_deleted'] = Variable<bool>(nightDeleted);
    return map;
  }

  SoundEventsCompanion toCompanion(bool nullToAbsent) {
    return SoundEventsCompanion(
      day: Value(day),
      id: Value(id),
      at: Value(at),
      lengthMs: Value(lengthMs),
      kind: Value(kind),
      peak: Value(peak),
      confidence: confidence == null && nullToAbsent
          ? const Value.absent()
          : Value(confidence),
      model: model == null && nullToAbsent
          ? const Value.absent()
          : Value(model),
      label: label == null && nullToAbsent
          ? const Value.absent()
          : Value(label),
      clip: clip == null && nullToAbsent ? const Value.absent() : Value(clip),
      clipDeleted: Value(clipDeleted),
      backedUp: Value(backedUp),
      nightDeleted: Value(nightDeleted),
    );
  }

  factory SoundEventRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SoundEventRow(
      day: serializer.fromJson<String>(json['day']),
      id: serializer.fromJson<String>(json['id']),
      at: serializer.fromJson<DateTime>(json['at']),
      lengthMs: serializer.fromJson<int>(json['lengthMs']),
      kind: $SoundEventsTable.$converterkind.fromJson(
        serializer.fromJson<String>(json['kind']),
      ),
      peak: serializer.fromJson<double>(json['peak']),
      confidence: serializer.fromJson<double?>(json['confidence']),
      model: serializer.fromJson<String?>(json['model']),
      label: $SoundEventsTable.$converterlabeln.fromJson(
        serializer.fromJson<String?>(json['label']),
      ),
      clip: serializer.fromJson<String?>(json['clip']),
      clipDeleted: serializer.fromJson<bool>(json['clipDeleted']),
      backedUp: serializer.fromJson<bool>(json['backedUp']),
      nightDeleted: serializer.fromJson<bool>(json['nightDeleted']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'day': serializer.toJson<String>(day),
      'id': serializer.toJson<String>(id),
      'at': serializer.toJson<DateTime>(at),
      'lengthMs': serializer.toJson<int>(lengthMs),
      'kind': serializer.toJson<String>(
        $SoundEventsTable.$converterkind.toJson(kind),
      ),
      'peak': serializer.toJson<double>(peak),
      'confidence': serializer.toJson<double?>(confidence),
      'model': serializer.toJson<String?>(model),
      'label': serializer.toJson<String?>(
        $SoundEventsTable.$converterlabeln.toJson(label),
      ),
      'clip': serializer.toJson<String?>(clip),
      'clipDeleted': serializer.toJson<bool>(clipDeleted),
      'backedUp': serializer.toJson<bool>(backedUp),
      'nightDeleted': serializer.toJson<bool>(nightDeleted),
    };
  }

  SoundEventRow copyWith({
    String? day,
    String? id,
    DateTime? at,
    int? lengthMs,
    SoundKind? kind,
    double? peak,
    Value<double?> confidence = const Value.absent(),
    Value<String?> model = const Value.absent(),
    Value<SoundKind?> label = const Value.absent(),
    Value<String?> clip = const Value.absent(),
    bool? clipDeleted,
    bool? backedUp,
    bool? nightDeleted,
  }) => SoundEventRow(
    day: day ?? this.day,
    id: id ?? this.id,
    at: at ?? this.at,
    lengthMs: lengthMs ?? this.lengthMs,
    kind: kind ?? this.kind,
    peak: peak ?? this.peak,
    confidence: confidence.present ? confidence.value : this.confidence,
    model: model.present ? model.value : this.model,
    label: label.present ? label.value : this.label,
    clip: clip.present ? clip.value : this.clip,
    clipDeleted: clipDeleted ?? this.clipDeleted,
    backedUp: backedUp ?? this.backedUp,
    nightDeleted: nightDeleted ?? this.nightDeleted,
  );
  SoundEventRow copyWithCompanion(SoundEventsCompanion data) {
    return SoundEventRow(
      day: data.day.present ? data.day.value : this.day,
      id: data.id.present ? data.id.value : this.id,
      at: data.at.present ? data.at.value : this.at,
      lengthMs: data.lengthMs.present ? data.lengthMs.value : this.lengthMs,
      kind: data.kind.present ? data.kind.value : this.kind,
      peak: data.peak.present ? data.peak.value : this.peak,
      confidence: data.confidence.present
          ? data.confidence.value
          : this.confidence,
      model: data.model.present ? data.model.value : this.model,
      label: data.label.present ? data.label.value : this.label,
      clip: data.clip.present ? data.clip.value : this.clip,
      clipDeleted: data.clipDeleted.present
          ? data.clipDeleted.value
          : this.clipDeleted,
      backedUp: data.backedUp.present ? data.backedUp.value : this.backedUp,
      nightDeleted: data.nightDeleted.present
          ? data.nightDeleted.value
          : this.nightDeleted,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SoundEventRow(')
          ..write('day: $day, ')
          ..write('id: $id, ')
          ..write('at: $at, ')
          ..write('lengthMs: $lengthMs, ')
          ..write('kind: $kind, ')
          ..write('peak: $peak, ')
          ..write('confidence: $confidence, ')
          ..write('model: $model, ')
          ..write('label: $label, ')
          ..write('clip: $clip, ')
          ..write('clipDeleted: $clipDeleted, ')
          ..write('backedUp: $backedUp, ')
          ..write('nightDeleted: $nightDeleted')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    day,
    id,
    at,
    lengthMs,
    kind,
    peak,
    confidence,
    model,
    label,
    clip,
    clipDeleted,
    backedUp,
    nightDeleted,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SoundEventRow &&
          other.day == this.day &&
          other.id == this.id &&
          other.at == this.at &&
          other.lengthMs == this.lengthMs &&
          other.kind == this.kind &&
          other.peak == this.peak &&
          other.confidence == this.confidence &&
          other.model == this.model &&
          other.label == this.label &&
          other.clip == this.clip &&
          other.clipDeleted == this.clipDeleted &&
          other.backedUp == this.backedUp &&
          other.nightDeleted == this.nightDeleted);
}

class SoundEventsCompanion extends UpdateCompanion<SoundEventRow> {
  final Value<String> day;
  final Value<String> id;
  final Value<DateTime> at;
  final Value<int> lengthMs;
  final Value<SoundKind> kind;
  final Value<double> peak;
  final Value<double?> confidence;
  final Value<String?> model;
  final Value<SoundKind?> label;
  final Value<String?> clip;
  final Value<bool> clipDeleted;
  final Value<bool> backedUp;
  final Value<bool> nightDeleted;
  final Value<int> rowid;
  const SoundEventsCompanion({
    this.day = const Value.absent(),
    this.id = const Value.absent(),
    this.at = const Value.absent(),
    this.lengthMs = const Value.absent(),
    this.kind = const Value.absent(),
    this.peak = const Value.absent(),
    this.confidence = const Value.absent(),
    this.model = const Value.absent(),
    this.label = const Value.absent(),
    this.clip = const Value.absent(),
    this.clipDeleted = const Value.absent(),
    this.backedUp = const Value.absent(),
    this.nightDeleted = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SoundEventsCompanion.insert({
    required String day,
    required String id,
    required DateTime at,
    required int lengthMs,
    required SoundKind kind,
    required double peak,
    this.confidence = const Value.absent(),
    this.model = const Value.absent(),
    this.label = const Value.absent(),
    this.clip = const Value.absent(),
    this.clipDeleted = const Value.absent(),
    this.backedUp = const Value.absent(),
    this.nightDeleted = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : day = Value(day),
       id = Value(id),
       at = Value(at),
       lengthMs = Value(lengthMs),
       kind = Value(kind),
       peak = Value(peak);
  static Insertable<SoundEventRow> custom({
    Expression<String>? day,
    Expression<String>? id,
    Expression<DateTime>? at,
    Expression<int>? lengthMs,
    Expression<String>? kind,
    Expression<double>? peak,
    Expression<double>? confidence,
    Expression<String>? model,
    Expression<String>? label,
    Expression<String>? clip,
    Expression<bool>? clipDeleted,
    Expression<bool>? backedUp,
    Expression<bool>? nightDeleted,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (day != null) 'day': day,
      if (id != null) 'id': id,
      if (at != null) 'at': at,
      if (lengthMs != null) 'length_ms': lengthMs,
      if (kind != null) 'kind': kind,
      if (peak != null) 'peak': peak,
      if (confidence != null) 'confidence': confidence,
      if (model != null) 'model': model,
      if (label != null) 'label': label,
      if (clip != null) 'clip': clip,
      if (clipDeleted != null) 'clip_deleted': clipDeleted,
      if (backedUp != null) 'backed_up': backedUp,
      if (nightDeleted != null) 'night_deleted': nightDeleted,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SoundEventsCompanion copyWith({
    Value<String>? day,
    Value<String>? id,
    Value<DateTime>? at,
    Value<int>? lengthMs,
    Value<SoundKind>? kind,
    Value<double>? peak,
    Value<double?>? confidence,
    Value<String?>? model,
    Value<SoundKind?>? label,
    Value<String?>? clip,
    Value<bool>? clipDeleted,
    Value<bool>? backedUp,
    Value<bool>? nightDeleted,
    Value<int>? rowid,
  }) {
    return SoundEventsCompanion(
      day: day ?? this.day,
      id: id ?? this.id,
      at: at ?? this.at,
      lengthMs: lengthMs ?? this.lengthMs,
      kind: kind ?? this.kind,
      peak: peak ?? this.peak,
      confidence: confidence ?? this.confidence,
      model: model ?? this.model,
      label: label ?? this.label,
      clip: clip ?? this.clip,
      clipDeleted: clipDeleted ?? this.clipDeleted,
      backedUp: backedUp ?? this.backedUp,
      nightDeleted: nightDeleted ?? this.nightDeleted,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (day.present) {
      map['day'] = Variable<String>(day.value);
    }
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (at.present) {
      map['at'] = Variable<DateTime>(at.value);
    }
    if (lengthMs.present) {
      map['length_ms'] = Variable<int>(lengthMs.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(
        $SoundEventsTable.$converterkind.toSql(kind.value),
      );
    }
    if (peak.present) {
      map['peak'] = Variable<double>(peak.value);
    }
    if (confidence.present) {
      map['confidence'] = Variable<double>(confidence.value);
    }
    if (model.present) {
      map['model'] = Variable<String>(model.value);
    }
    if (label.present) {
      map['label'] = Variable<String>(
        $SoundEventsTable.$converterlabeln.toSql(label.value),
      );
    }
    if (clip.present) {
      map['clip'] = Variable<String>(clip.value);
    }
    if (clipDeleted.present) {
      map['clip_deleted'] = Variable<bool>(clipDeleted.value);
    }
    if (backedUp.present) {
      map['backed_up'] = Variable<bool>(backedUp.value);
    }
    if (nightDeleted.present) {
      map['night_deleted'] = Variable<bool>(nightDeleted.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SoundEventsCompanion(')
          ..write('day: $day, ')
          ..write('id: $id, ')
          ..write('at: $at, ')
          ..write('lengthMs: $lengthMs, ')
          ..write('kind: $kind, ')
          ..write('peak: $peak, ')
          ..write('confidence: $confidence, ')
          ..write('model: $model, ')
          ..write('label: $label, ')
          ..write('clip: $clip, ')
          ..write('clipDeleted: $clipDeleted, ')
          ..write('backedUp: $backedUp, ')
          ..write('nightDeleted: $nightDeleted, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CloudCopiesTable extends CloudCopies
    with TableInfo<$CloudCopiesTable, CloudCopyRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CloudCopiesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
    'key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _copyMeta = const VerificationMeta('copy');
  @override
  late final GeneratedColumn<String> copy = GeneratedColumn<String>(
    'copy',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [kind, key, copy];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cloud_copies';
  @override
  VerificationContext validateIntegrity(
    Insertable<CloudCopyRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('key')) {
      context.handle(
        _keyMeta,
        key.isAcceptableOrUnknown(data['key']!, _keyMeta),
      );
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('copy')) {
      context.handle(
        _copyMeta,
        copy.isAcceptableOrUnknown(data['copy']!, _copyMeta),
      );
    } else if (isInserting) {
      context.missing(_copyMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {kind, key};
  @override
  CloudCopyRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CloudCopyRow(
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      key: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      copy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}copy'],
      )!,
    );
  }

  @override
  $CloudCopiesTable createAlias(String alias) {
    return $CloudCopiesTable(attachedDatabase, alias);
  }
}

class CloudCopyRow extends DataClass implements Insertable<CloudCopyRow> {
  final String kind;
  final String key;
  final String copy;
  const CloudCopyRow({
    required this.kind,
    required this.key,
    required this.copy,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['kind'] = Variable<String>(kind);
    map['key'] = Variable<String>(key);
    map['copy'] = Variable<String>(copy);
    return map;
  }

  CloudCopiesCompanion toCompanion(bool nullToAbsent) {
    return CloudCopiesCompanion(
      kind: Value(kind),
      key: Value(key),
      copy: Value(copy),
    );
  }

  factory CloudCopyRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CloudCopyRow(
      kind: serializer.fromJson<String>(json['kind']),
      key: serializer.fromJson<String>(json['key']),
      copy: serializer.fromJson<String>(json['copy']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'kind': serializer.toJson<String>(kind),
      'key': serializer.toJson<String>(key),
      'copy': serializer.toJson<String>(copy),
    };
  }

  CloudCopyRow copyWith({String? kind, String? key, String? copy}) =>
      CloudCopyRow(
        kind: kind ?? this.kind,
        key: key ?? this.key,
        copy: copy ?? this.copy,
      );
  CloudCopyRow copyWithCompanion(CloudCopiesCompanion data) {
    return CloudCopyRow(
      kind: data.kind.present ? data.kind.value : this.kind,
      key: data.key.present ? data.key.value : this.key,
      copy: data.copy.present ? data.copy.value : this.copy,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CloudCopyRow(')
          ..write('kind: $kind, ')
          ..write('key: $key, ')
          ..write('copy: $copy')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(kind, key, copy);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CloudCopyRow &&
          other.kind == this.kind &&
          other.key == this.key &&
          other.copy == this.copy);
}

class CloudCopiesCompanion extends UpdateCompanion<CloudCopyRow> {
  final Value<String> kind;
  final Value<String> key;
  final Value<String> copy;
  final Value<int> rowid;
  const CloudCopiesCompanion({
    this.kind = const Value.absent(),
    this.key = const Value.absent(),
    this.copy = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CloudCopiesCompanion.insert({
    required String kind,
    required String key,
    required String copy,
    this.rowid = const Value.absent(),
  }) : kind = Value(kind),
       key = Value(key),
       copy = Value(copy);
  static Insertable<CloudCopyRow> custom({
    Expression<String>? kind,
    Expression<String>? key,
    Expression<String>? copy,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (kind != null) 'kind': kind,
      if (key != null) 'key': key,
      if (copy != null) 'copy': copy,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CloudCopiesCompanion copyWith({
    Value<String>? kind,
    Value<String>? key,
    Value<String>? copy,
    Value<int>? rowid,
  }) {
    return CloudCopiesCompanion(
      kind: kind ?? this.kind,
      key: key ?? this.key,
      copy: copy ?? this.copy,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (copy.present) {
      map['copy'] = Variable<String>(copy.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CloudCopiesCompanion(')
          ..write('kind: $kind, ')
          ..write('key: $key, ')
          ..write('copy: $copy, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TrainingUploadsTable extends TrainingUploads
    with TableInfo<$TrainingUploadsTable, TrainingUploadRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TrainingUploadsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _dayMeta = const VerificationMeta('day');
  @override
  late final GeneratedColumn<String> day = GeneratedColumn<String>(
    'day',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _queuedAtMeta = const VerificationMeta(
    'queuedAt',
  );
  @override
  late final GeneratedColumn<DateTime> queuedAt = GeneratedColumn<DateTime>(
    'queued_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<TrainingAudio, String> audio =
      GeneratedColumn<String>(
        'audio',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<TrainingAudio>($TrainingUploadsTable.$converteraudio);
  static const VerificationMeta _manifestUploadedAtMeta =
      const VerificationMeta('manifestUploadedAt');
  @override
  late final GeneratedColumn<DateTime> manifestUploadedAt =
      GeneratedColumn<DateTime>(
        'manifest_uploaded_at',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _manifestHashMeta = const VerificationMeta(
    'manifestHash',
  );
  @override
  late final GeneratedColumn<String> manifestHash = GeneratedColumn<String>(
    'manifest_hash',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    day,
    queuedAt,
    audio,
    manifestUploadedAt,
    manifestHash,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'training_uploads';
  @override
  VerificationContext validateIntegrity(
    Insertable<TrainingUploadRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('day')) {
      context.handle(
        _dayMeta,
        day.isAcceptableOrUnknown(data['day']!, _dayMeta),
      );
    } else if (isInserting) {
      context.missing(_dayMeta);
    }
    if (data.containsKey('queued_at')) {
      context.handle(
        _queuedAtMeta,
        queuedAt.isAcceptableOrUnknown(data['queued_at']!, _queuedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_queuedAtMeta);
    }
    if (data.containsKey('manifest_uploaded_at')) {
      context.handle(
        _manifestUploadedAtMeta,
        manifestUploadedAt.isAcceptableOrUnknown(
          data['manifest_uploaded_at']!,
          _manifestUploadedAtMeta,
        ),
      );
    }
    if (data.containsKey('manifest_hash')) {
      context.handle(
        _manifestHashMeta,
        manifestHash.isAcceptableOrUnknown(
          data['manifest_hash']!,
          _manifestHashMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {day};
  @override
  TrainingUploadRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TrainingUploadRow(
      day: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}day'],
      )!,
      queuedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}queued_at'],
      )!,
      audio: $TrainingUploadsTable.$converteraudio.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}audio'],
        )!,
      ),
      manifestUploadedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}manifest_uploaded_at'],
      ),
      manifestHash: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}manifest_hash'],
      ),
    );
  }

  @override
  $TrainingUploadsTable createAlias(String alias) {
    return $TrainingUploadsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<TrainingAudio, String, String> $converteraudio =
      const EnumNameConverter<TrainingAudio>(TrainingAudio.values);
}

class TrainingUploadRow extends DataClass
    implements Insertable<TrainingUploadRow> {
  /// `yyyy-mm-dd`, the night's day.
  final String day;
  final DateTime queuedAt;
  final TrainingAudio audio;
  final DateTime? manifestUploadedAt;
  final String? manifestHash;
  const TrainingUploadRow({
    required this.day,
    required this.queuedAt,
    required this.audio,
    this.manifestUploadedAt,
    this.manifestHash,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['day'] = Variable<String>(day);
    map['queued_at'] = Variable<DateTime>(queuedAt);
    {
      map['audio'] = Variable<String>(
        $TrainingUploadsTable.$converteraudio.toSql(audio),
      );
    }
    if (!nullToAbsent || manifestUploadedAt != null) {
      map['manifest_uploaded_at'] = Variable<DateTime>(manifestUploadedAt);
    }
    if (!nullToAbsent || manifestHash != null) {
      map['manifest_hash'] = Variable<String>(manifestHash);
    }
    return map;
  }

  TrainingUploadsCompanion toCompanion(bool nullToAbsent) {
    return TrainingUploadsCompanion(
      day: Value(day),
      queuedAt: Value(queuedAt),
      audio: Value(audio),
      manifestUploadedAt: manifestUploadedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(manifestUploadedAt),
      manifestHash: manifestHash == null && nullToAbsent
          ? const Value.absent()
          : Value(manifestHash),
    );
  }

  factory TrainingUploadRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TrainingUploadRow(
      day: serializer.fromJson<String>(json['day']),
      queuedAt: serializer.fromJson<DateTime>(json['queuedAt']),
      audio: $TrainingUploadsTable.$converteraudio.fromJson(
        serializer.fromJson<String>(json['audio']),
      ),
      manifestUploadedAt: serializer.fromJson<DateTime?>(
        json['manifestUploadedAt'],
      ),
      manifestHash: serializer.fromJson<String?>(json['manifestHash']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'day': serializer.toJson<String>(day),
      'queuedAt': serializer.toJson<DateTime>(queuedAt),
      'audio': serializer.toJson<String>(
        $TrainingUploadsTable.$converteraudio.toJson(audio),
      ),
      'manifestUploadedAt': serializer.toJson<DateTime?>(manifestUploadedAt),
      'manifestHash': serializer.toJson<String?>(manifestHash),
    };
  }

  TrainingUploadRow copyWith({
    String? day,
    DateTime? queuedAt,
    TrainingAudio? audio,
    Value<DateTime?> manifestUploadedAt = const Value.absent(),
    Value<String?> manifestHash = const Value.absent(),
  }) => TrainingUploadRow(
    day: day ?? this.day,
    queuedAt: queuedAt ?? this.queuedAt,
    audio: audio ?? this.audio,
    manifestUploadedAt: manifestUploadedAt.present
        ? manifestUploadedAt.value
        : this.manifestUploadedAt,
    manifestHash: manifestHash.present ? manifestHash.value : this.manifestHash,
  );
  TrainingUploadRow copyWithCompanion(TrainingUploadsCompanion data) {
    return TrainingUploadRow(
      day: data.day.present ? data.day.value : this.day,
      queuedAt: data.queuedAt.present ? data.queuedAt.value : this.queuedAt,
      audio: data.audio.present ? data.audio.value : this.audio,
      manifestUploadedAt: data.manifestUploadedAt.present
          ? data.manifestUploadedAt.value
          : this.manifestUploadedAt,
      manifestHash: data.manifestHash.present
          ? data.manifestHash.value
          : this.manifestHash,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TrainingUploadRow(')
          ..write('day: $day, ')
          ..write('queuedAt: $queuedAt, ')
          ..write('audio: $audio, ')
          ..write('manifestUploadedAt: $manifestUploadedAt, ')
          ..write('manifestHash: $manifestHash')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(day, queuedAt, audio, manifestUploadedAt, manifestHash);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TrainingUploadRow &&
          other.day == this.day &&
          other.queuedAt == this.queuedAt &&
          other.audio == this.audio &&
          other.manifestUploadedAt == this.manifestUploadedAt &&
          other.manifestHash == this.manifestHash);
}

class TrainingUploadsCompanion extends UpdateCompanion<TrainingUploadRow> {
  final Value<String> day;
  final Value<DateTime> queuedAt;
  final Value<TrainingAudio> audio;
  final Value<DateTime?> manifestUploadedAt;
  final Value<String?> manifestHash;
  final Value<int> rowid;
  const TrainingUploadsCompanion({
    this.day = const Value.absent(),
    this.queuedAt = const Value.absent(),
    this.audio = const Value.absent(),
    this.manifestUploadedAt = const Value.absent(),
    this.manifestHash = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TrainingUploadsCompanion.insert({
    required String day,
    required DateTime queuedAt,
    required TrainingAudio audio,
    this.manifestUploadedAt = const Value.absent(),
    this.manifestHash = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : day = Value(day),
       queuedAt = Value(queuedAt),
       audio = Value(audio);
  static Insertable<TrainingUploadRow> custom({
    Expression<String>? day,
    Expression<DateTime>? queuedAt,
    Expression<String>? audio,
    Expression<DateTime>? manifestUploadedAt,
    Expression<String>? manifestHash,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (day != null) 'day': day,
      if (queuedAt != null) 'queued_at': queuedAt,
      if (audio != null) 'audio': audio,
      if (manifestUploadedAt != null)
        'manifest_uploaded_at': manifestUploadedAt,
      if (manifestHash != null) 'manifest_hash': manifestHash,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TrainingUploadsCompanion copyWith({
    Value<String>? day,
    Value<DateTime>? queuedAt,
    Value<TrainingAudio>? audio,
    Value<DateTime?>? manifestUploadedAt,
    Value<String?>? manifestHash,
    Value<int>? rowid,
  }) {
    return TrainingUploadsCompanion(
      day: day ?? this.day,
      queuedAt: queuedAt ?? this.queuedAt,
      audio: audio ?? this.audio,
      manifestUploadedAt: manifestUploadedAt ?? this.manifestUploadedAt,
      manifestHash: manifestHash ?? this.manifestHash,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (day.present) {
      map['day'] = Variable<String>(day.value);
    }
    if (queuedAt.present) {
      map['queued_at'] = Variable<DateTime>(queuedAt.value);
    }
    if (audio.present) {
      map['audio'] = Variable<String>(
        $TrainingUploadsTable.$converteraudio.toSql(audio.value),
      );
    }
    if (manifestUploadedAt.present) {
      map['manifest_uploaded_at'] = Variable<DateTime>(
        manifestUploadedAt.value,
      );
    }
    if (manifestHash.present) {
      map['manifest_hash'] = Variable<String>(manifestHash.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TrainingUploadsCompanion(')
          ..write('day: $day, ')
          ..write('queuedAt: $queuedAt, ')
          ..write('audio: $audio, ')
          ..write('manifestUploadedAt: $manifestUploadedAt, ')
          ..write('manifestHash: $manifestHash, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $NamedMixesTable extends NamedMixes
    with TableInfo<$NamedMixesTable, NamedMixRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $NamedMixesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _themeMeta = const VerificationMeta('theme');
  @override
  late final GeneratedColumn<String> theme = GeneratedColumn<String>(
    'theme',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _layersMeta = const VerificationMeta('layers');
  @override
  late final GeneratedColumn<String> layers = GeneratedColumn<String>(
    'layers',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, name, theme, layers, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'named_mixes';
  @override
  VerificationContext validateIntegrity(
    Insertable<NamedMixRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('theme')) {
      context.handle(
        _themeMeta,
        theme.isAcceptableOrUnknown(data['theme']!, _themeMeta),
      );
    } else if (isInserting) {
      context.missing(_themeMeta);
    }
    if (data.containsKey('layers')) {
      context.handle(
        _layersMeta,
        layers.isAcceptableOrUnknown(data['layers']!, _layersMeta),
      );
    } else if (isInserting) {
      context.missing(_layersMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  NamedMixRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return NamedMixRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      theme: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}theme'],
      )!,
      layers: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}layers'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $NamedMixesTable createAlias(String alias) {
    return $NamedMixesTable(attachedDatabase, alias);
  }
}

class NamedMixRow extends DataClass implements Insertable<NamedMixRow> {
  final String id;
  final String name;
  final String theme;
  final String layers;
  final DateTime createdAt;
  const NamedMixRow({
    required this.id,
    required this.name,
    required this.theme,
    required this.layers,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['theme'] = Variable<String>(theme);
    map['layers'] = Variable<String>(layers);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  NamedMixesCompanion toCompanion(bool nullToAbsent) {
    return NamedMixesCompanion(
      id: Value(id),
      name: Value(name),
      theme: Value(theme),
      layers: Value(layers),
      createdAt: Value(createdAt),
    );
  }

  factory NamedMixRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return NamedMixRow(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      theme: serializer.fromJson<String>(json['theme']),
      layers: serializer.fromJson<String>(json['layers']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'theme': serializer.toJson<String>(theme),
      'layers': serializer.toJson<String>(layers),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  NamedMixRow copyWith({
    String? id,
    String? name,
    String? theme,
    String? layers,
    DateTime? createdAt,
  }) => NamedMixRow(
    id: id ?? this.id,
    name: name ?? this.name,
    theme: theme ?? this.theme,
    layers: layers ?? this.layers,
    createdAt: createdAt ?? this.createdAt,
  );
  NamedMixRow copyWithCompanion(NamedMixesCompanion data) {
    return NamedMixRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      theme: data.theme.present ? data.theme.value : this.theme,
      layers: data.layers.present ? data.layers.value : this.layers,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('NamedMixRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('theme: $theme, ')
          ..write('layers: $layers, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, theme, layers, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is NamedMixRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.theme == this.theme &&
          other.layers == this.layers &&
          other.createdAt == this.createdAt);
}

class NamedMixesCompanion extends UpdateCompanion<NamedMixRow> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> theme;
  final Value<String> layers;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const NamedMixesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.theme = const Value.absent(),
    this.layers = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  NamedMixesCompanion.insert({
    required String id,
    required String name,
    required String theme,
    required String layers,
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       theme = Value(theme),
       layers = Value(layers),
       createdAt = Value(createdAt);
  static Insertable<NamedMixRow> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? theme,
    Expression<String>? layers,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (theme != null) 'theme': theme,
      if (layers != null) 'layers': layers,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  NamedMixesCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String>? theme,
    Value<String>? layers,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return NamedMixesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      theme: theme ?? this.theme,
      layers: layers ?? this.layers,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (theme.present) {
      map['theme'] = Variable<String>(theme.value);
    }
    if (layers.present) {
      map['layers'] = Variable<String>(layers.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('NamedMixesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('theme: $theme, ')
          ..write('layers: $layers, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $NightsTable nights = $NightsTable(this);
  late final $NightVitalsTable nightVitals = $NightVitalsTable(this);
  late final $SettingsTable settings = $SettingsTable(this);
  late final $SoundEventsTable soundEvents = $SoundEventsTable(this);
  late final $CloudCopiesTable cloudCopies = $CloudCopiesTable(this);
  late final $TrainingUploadsTable trainingUploads = $TrainingUploadsTable(
    this,
  );
  late final $NamedMixesTable namedMixes = $NamedMixesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    nights,
    nightVitals,
    settings,
    soundEvents,
    cloudCopies,
    trainingUploads,
    namedMixes,
  ];
  @override
  DriftDatabaseOptions get options =>
      const DriftDatabaseOptions(storeDateTimeAsText: true);
}

typedef $$NightsTableCreateCompanionBuilder = NightsCompanion Function({
  required String day,
  required DateTime startAt,
  required int startOffset,
  required DateTime endAt,
  required int endOffset,
  required NightSource source,
  required int minutesAsleep,
  Value<int?> minutesAwakeAfterOnset,
  Value<int?> latency,
  Value<int?> awakenings,
  Value<double?> efficiency,
  Value<int?> awakeMinutes,
  Value<int?> lightMinutes,
  Value<int?> deepMinutes,
  Value<int?> remMinutes,
  required String timeline,
  required int scoreTotal,
  required String scoreParts,
  required int scoreVersion,
  required bool partial,
  required bool edited,
  required bool interrupted,
  required bool lowSignal,
  Value<int?> mood,
  Value<String?> note,
  Value<DateTime?> alarmAt,
  Value<int?> alarmWindow,
  Value<DateTime?> alarmRangAt,
  Value<int?> alarmSnoozes,
  Value<int?> snoringMinutes,
  Value<int?> coughs,
  Value<int?> talking,
  Value<double?> meanNoise,
  Value<String?> sourceName,
  Value<DateTime?> phoneStart,
  Value<DateTime?> sunriseAt,
  Value<DateTime?> sunsetAt,
  Value<DateTime?> civilDawnAt,
  Value<DateTime?> civilDuskAt,
  Value<String> tags,
  Value<String> soundsPlayed,
  Value<bool> reportSeen,
  Value<bool> restored,
  required DateTime updatedAt,
  Value<bool> deleted,
  Value<int> rowid,
});
typedef $$NightsTableUpdateCompanionBuilder = NightsCompanion Function({
  Value<String> day,
  Value<DateTime> startAt,
  Value<int> startOffset,
  Value<DateTime> endAt,
  Value<int> endOffset,
  Value<NightSource> source,
  Value<int> minutesAsleep,
  Value<int?> minutesAwakeAfterOnset,
  Value<int?> latency,
  Value<int?> awakenings,
  Value<double?> efficiency,
  Value<int?> awakeMinutes,
  Value<int?> lightMinutes,
  Value<int?> deepMinutes,
  Value<int?> remMinutes,
  Value<String> timeline,
  Value<int> scoreTotal,
  Value<String> scoreParts,
  Value<int> scoreVersion,
  Value<bool> partial,
  Value<bool> edited,
  Value<bool> interrupted,
  Value<bool> lowSignal,
  Value<int?> mood,
  Value<String?> note,
  Value<DateTime?> alarmAt,
  Value<int?> alarmWindow,
  Value<DateTime?> alarmRangAt,
  Value<int?> alarmSnoozes,
  Value<int?> snoringMinutes,
  Value<int?> coughs,
  Value<int?> talking,
  Value<double?> meanNoise,
  Value<String?> sourceName,
  Value<DateTime?> phoneStart,
  Value<DateTime?> sunriseAt,
  Value<DateTime?> sunsetAt,
  Value<DateTime?> civilDawnAt,
  Value<DateTime?> civilDuskAt,
  Value<String> tags,
  Value<String> soundsPlayed,
  Value<bool> reportSeen,
  Value<bool> restored,
  Value<DateTime> updatedAt,
  Value<bool> deleted,
  Value<int> rowid,
});

class $$NightsTableFilterComposer
    extends Composer<_$AppDatabase, $NightsTable> {
  $$NightsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get day => $composableBuilder(
    column: $table.day,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startAt => $composableBuilder(
    column: $table.startAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get startOffset => $composableBuilder(
    column: $table.startOffset,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get endAt => $composableBuilder(
    column: $table.endAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get endOffset => $composableBuilder(
    column: $table.endOffset,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<NightSource, NightSource, String> get source =>
      $composableBuilder(
        column: $table.source,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<int> get minutesAsleep => $composableBuilder(
    column: $table.minutesAsleep,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get minutesAwakeAfterOnset => $composableBuilder(
    column: $table.minutesAwakeAfterOnset,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get latency => $composableBuilder(
    column: $table.latency,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get awakenings => $composableBuilder(
    column: $table.awakenings,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get efficiency => $composableBuilder(
    column: $table.efficiency,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get awakeMinutes => $composableBuilder(
    column: $table.awakeMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lightMinutes => $composableBuilder(
    column: $table.lightMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get deepMinutes => $composableBuilder(
    column: $table.deepMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get remMinutes => $composableBuilder(
    column: $table.remMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get timeline => $composableBuilder(
    column: $table.timeline,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get scoreTotal => $composableBuilder(
    column: $table.scoreTotal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get scoreParts => $composableBuilder(
    column: $table.scoreParts,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get scoreVersion => $composableBuilder(
    column: $table.scoreVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get partial => $composableBuilder(
    column: $table.partial,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get edited => $composableBuilder(
    column: $table.edited,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get interrupted => $composableBuilder(
    column: $table.interrupted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get lowSignal => $composableBuilder(
    column: $table.lowSignal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get mood => $composableBuilder(
    column: $table.mood,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get alarmAt => $composableBuilder(
    column: $table.alarmAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get alarmWindow => $composableBuilder(
    column: $table.alarmWindow,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get alarmRangAt => $composableBuilder(
    column: $table.alarmRangAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get alarmSnoozes => $composableBuilder(
    column: $table.alarmSnoozes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get snoringMinutes => $composableBuilder(
    column: $table.snoringMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get coughs => $composableBuilder(
    column: $table.coughs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get talking => $composableBuilder(
    column: $table.talking,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get meanNoise => $composableBuilder(
    column: $table.meanNoise,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceName => $composableBuilder(
    column: $table.sourceName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get phoneStart => $composableBuilder(
    column: $table.phoneStart,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get sunriseAt => $composableBuilder(
    column: $table.sunriseAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get sunsetAt => $composableBuilder(
    column: $table.sunsetAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get civilDawnAt => $composableBuilder(
    column: $table.civilDawnAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get civilDuskAt => $composableBuilder(
    column: $table.civilDuskAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tags => $composableBuilder(
    column: $table.tags,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get soundsPlayed => $composableBuilder(
    column: $table.soundsPlayed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get reportSeen => $composableBuilder(
    column: $table.reportSeen,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get restored => $composableBuilder(
    column: $table.restored,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnFilters(column),
  );
}

class $$NightsTableOrderingComposer
    extends Composer<_$AppDatabase, $NightsTable> {
  $$NightsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get day => $composableBuilder(
    column: $table.day,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startAt => $composableBuilder(
    column: $table.startAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get startOffset => $composableBuilder(
    column: $table.startOffset,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get endAt => $composableBuilder(
    column: $table.endAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get endOffset => $composableBuilder(
    column: $table.endOffset,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get minutesAsleep => $composableBuilder(
    column: $table.minutesAsleep,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get minutesAwakeAfterOnset => $composableBuilder(
    column: $table.minutesAwakeAfterOnset,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get latency => $composableBuilder(
    column: $table.latency,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get awakenings => $composableBuilder(
    column: $table.awakenings,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get efficiency => $composableBuilder(
    column: $table.efficiency,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get awakeMinutes => $composableBuilder(
    column: $table.awakeMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lightMinutes => $composableBuilder(
    column: $table.lightMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get deepMinutes => $composableBuilder(
    column: $table.deepMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get remMinutes => $composableBuilder(
    column: $table.remMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get timeline => $composableBuilder(
    column: $table.timeline,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get scoreTotal => $composableBuilder(
    column: $table.scoreTotal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get scoreParts => $composableBuilder(
    column: $table.scoreParts,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get scoreVersion => $composableBuilder(
    column: $table.scoreVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get partial => $composableBuilder(
    column: $table.partial,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get edited => $composableBuilder(
    column: $table.edited,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get interrupted => $composableBuilder(
    column: $table.interrupted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get lowSignal => $composableBuilder(
    column: $table.lowSignal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get mood => $composableBuilder(
    column: $table.mood,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get alarmAt => $composableBuilder(
    column: $table.alarmAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get alarmWindow => $composableBuilder(
    column: $table.alarmWindow,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get alarmRangAt => $composableBuilder(
    column: $table.alarmRangAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get alarmSnoozes => $composableBuilder(
    column: $table.alarmSnoozes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get snoringMinutes => $composableBuilder(
    column: $table.snoringMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get coughs => $composableBuilder(
    column: $table.coughs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get talking => $composableBuilder(
    column: $table.talking,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get meanNoise => $composableBuilder(
    column: $table.meanNoise,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceName => $composableBuilder(
    column: $table.sourceName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get phoneStart => $composableBuilder(
    column: $table.phoneStart,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get sunriseAt => $composableBuilder(
    column: $table.sunriseAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get sunsetAt => $composableBuilder(
    column: $table.sunsetAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get civilDawnAt => $composableBuilder(
    column: $table.civilDawnAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get civilDuskAt => $composableBuilder(
    column: $table.civilDuskAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tags => $composableBuilder(
    column: $table.tags,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get soundsPlayed => $composableBuilder(
    column: $table.soundsPlayed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get reportSeen => $composableBuilder(
    column: $table.reportSeen,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get restored => $composableBuilder(
    column: $table.restored,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$NightsTableAnnotationComposer
    extends Composer<_$AppDatabase, $NightsTable> {
  $$NightsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get day =>
      $composableBuilder(column: $table.day, builder: (column) => column);

  GeneratedColumn<DateTime> get startAt =>
      $composableBuilder(column: $table.startAt, builder: (column) => column);

  GeneratedColumn<int> get startOffset => $composableBuilder(
    column: $table.startOffset,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get endAt =>
      $composableBuilder(column: $table.endAt, builder: (column) => column);

  GeneratedColumn<int> get endOffset =>
      $composableBuilder(column: $table.endOffset, builder: (column) => column);

  GeneratedColumnWithTypeConverter<NightSource, String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumn<int> get minutesAsleep => $composableBuilder(
    column: $table.minutesAsleep,
    builder: (column) => column,
  );

  GeneratedColumn<int> get minutesAwakeAfterOnset => $composableBuilder(
    column: $table.minutesAwakeAfterOnset,
    builder: (column) => column,
  );

  GeneratedColumn<int> get latency =>
      $composableBuilder(column: $table.latency, builder: (column) => column);

  GeneratedColumn<int> get awakenings => $composableBuilder(
    column: $table.awakenings,
    builder: (column) => column,
  );

  GeneratedColumn<double> get efficiency => $composableBuilder(
    column: $table.efficiency,
    builder: (column) => column,
  );

  GeneratedColumn<int> get awakeMinutes => $composableBuilder(
    column: $table.awakeMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<int> get lightMinutes => $composableBuilder(
    column: $table.lightMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<int> get deepMinutes => $composableBuilder(
    column: $table.deepMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<int> get remMinutes => $composableBuilder(
    column: $table.remMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<String> get timeline =>
      $composableBuilder(column: $table.timeline, builder: (column) => column);

  GeneratedColumn<int> get scoreTotal => $composableBuilder(
    column: $table.scoreTotal,
    builder: (column) => column,
  );

  GeneratedColumn<String> get scoreParts => $composableBuilder(
    column: $table.scoreParts,
    builder: (column) => column,
  );

  GeneratedColumn<int> get scoreVersion => $composableBuilder(
    column: $table.scoreVersion,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get partial =>
      $composableBuilder(column: $table.partial, builder: (column) => column);

  GeneratedColumn<bool> get edited =>
      $composableBuilder(column: $table.edited, builder: (column) => column);

  GeneratedColumn<bool> get interrupted => $composableBuilder(
    column: $table.interrupted,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get lowSignal =>
      $composableBuilder(column: $table.lowSignal, builder: (column) => column);

  GeneratedColumn<int> get mood =>
      $composableBuilder(column: $table.mood, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<DateTime> get alarmAt =>
      $composableBuilder(column: $table.alarmAt, builder: (column) => column);

  GeneratedColumn<int> get alarmWindow => $composableBuilder(
    column: $table.alarmWindow,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get alarmRangAt => $composableBuilder(
    column: $table.alarmRangAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get alarmSnoozes => $composableBuilder(
    column: $table.alarmSnoozes,
    builder: (column) => column,
  );

  GeneratedColumn<int> get snoringMinutes => $composableBuilder(
    column: $table.snoringMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<int> get coughs =>
      $composableBuilder(column: $table.coughs, builder: (column) => column);

  GeneratedColumn<int> get talking =>
      $composableBuilder(column: $table.talking, builder: (column) => column);

  GeneratedColumn<double> get meanNoise =>
      $composableBuilder(column: $table.meanNoise, builder: (column) => column);

  GeneratedColumn<String> get sourceName => $composableBuilder(
    column: $table.sourceName,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get phoneStart => $composableBuilder(
    column: $table.phoneStart,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get sunriseAt =>
      $composableBuilder(column: $table.sunriseAt, builder: (column) => column);

  GeneratedColumn<DateTime> get sunsetAt =>
      $composableBuilder(column: $table.sunsetAt, builder: (column) => column);

  GeneratedColumn<DateTime> get civilDawnAt => $composableBuilder(
    column: $table.civilDawnAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get civilDuskAt => $composableBuilder(
    column: $table.civilDuskAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get tags =>
      $composableBuilder(column: $table.tags, builder: (column) => column);

  GeneratedColumn<String> get soundsPlayed => $composableBuilder(
    column: $table.soundsPlayed,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get reportSeen => $composableBuilder(
    column: $table.reportSeen,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get restored =>
      $composableBuilder(column: $table.restored, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<bool> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);
}

class $$NightsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $NightsTable,
          NightRow,
          $$NightsTableFilterComposer,
          $$NightsTableOrderingComposer,
          $$NightsTableAnnotationComposer,
          $$NightsTableCreateCompanionBuilder,
          $$NightsTableUpdateCompanionBuilder,
          (NightRow, BaseReferences<_$AppDatabase, $NightsTable, NightRow>),
          NightRow,
          PrefetchHooks Function()
        > {
  $$NightsTableTableManager(_$AppDatabase db, $NightsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$NightsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$NightsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$NightsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> day = const Value.absent(),
                Value<DateTime> startAt = const Value.absent(),
                Value<int> startOffset = const Value.absent(),
                Value<DateTime> endAt = const Value.absent(),
                Value<int> endOffset = const Value.absent(),
                Value<NightSource> source = const Value.absent(),
                Value<int> minutesAsleep = const Value.absent(),
                Value<int?> minutesAwakeAfterOnset = const Value.absent(),
                Value<int?> latency = const Value.absent(),
                Value<int?> awakenings = const Value.absent(),
                Value<double?> efficiency = const Value.absent(),
                Value<int?> awakeMinutes = const Value.absent(),
                Value<int?> lightMinutes = const Value.absent(),
                Value<int?> deepMinutes = const Value.absent(),
                Value<int?> remMinutes = const Value.absent(),
                Value<String> timeline = const Value.absent(),
                Value<int> scoreTotal = const Value.absent(),
                Value<String> scoreParts = const Value.absent(),
                Value<int> scoreVersion = const Value.absent(),
                Value<bool> partial = const Value.absent(),
                Value<bool> edited = const Value.absent(),
                Value<bool> interrupted = const Value.absent(),
                Value<bool> lowSignal = const Value.absent(),
                Value<int?> mood = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<DateTime?> alarmAt = const Value.absent(),
                Value<int?> alarmWindow = const Value.absent(),
                Value<DateTime?> alarmRangAt = const Value.absent(),
                Value<int?> alarmSnoozes = const Value.absent(),
                Value<int?> snoringMinutes = const Value.absent(),
                Value<int?> coughs = const Value.absent(),
                Value<int?> talking = const Value.absent(),
                Value<double?> meanNoise = const Value.absent(),
                Value<String?> sourceName = const Value.absent(),
                Value<DateTime?> phoneStart = const Value.absent(),
                Value<DateTime?> sunriseAt = const Value.absent(),
                Value<DateTime?> sunsetAt = const Value.absent(),
                Value<DateTime?> civilDawnAt = const Value.absent(),
                Value<DateTime?> civilDuskAt = const Value.absent(),
                Value<String> tags = const Value.absent(),
                Value<String> soundsPlayed = const Value.absent(),
                Value<bool> reportSeen = const Value.absent(),
                Value<bool> restored = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => NightsCompanion(
                day: day,
                startAt: startAt,
                startOffset: startOffset,
                endAt: endAt,
                endOffset: endOffset,
                source: source,
                minutesAsleep: minutesAsleep,
                minutesAwakeAfterOnset: minutesAwakeAfterOnset,
                latency: latency,
                awakenings: awakenings,
                efficiency: efficiency,
                awakeMinutes: awakeMinutes,
                lightMinutes: lightMinutes,
                deepMinutes: deepMinutes,
                remMinutes: remMinutes,
                timeline: timeline,
                scoreTotal: scoreTotal,
                scoreParts: scoreParts,
                scoreVersion: scoreVersion,
                partial: partial,
                edited: edited,
                interrupted: interrupted,
                lowSignal: lowSignal,
                mood: mood,
                note: note,
                alarmAt: alarmAt,
                alarmWindow: alarmWindow,
                alarmRangAt: alarmRangAt,
                alarmSnoozes: alarmSnoozes,
                snoringMinutes: snoringMinutes,
                coughs: coughs,
                talking: talking,
                meanNoise: meanNoise,
                sourceName: sourceName,
                phoneStart: phoneStart,
                sunriseAt: sunriseAt,
                sunsetAt: sunsetAt,
                civilDawnAt: civilDawnAt,
                civilDuskAt: civilDuskAt,
                tags: tags,
                soundsPlayed: soundsPlayed,
                reportSeen: reportSeen,
                restored: restored,
                updatedAt: updatedAt,
                deleted: deleted,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String day,
                required DateTime startAt,
                required int startOffset,
                required DateTime endAt,
                required int endOffset,
                required NightSource source,
                required int minutesAsleep,
                Value<int?> minutesAwakeAfterOnset = const Value.absent(),
                Value<int?> latency = const Value.absent(),
                Value<int?> awakenings = const Value.absent(),
                Value<double?> efficiency = const Value.absent(),
                Value<int?> awakeMinutes = const Value.absent(),
                Value<int?> lightMinutes = const Value.absent(),
                Value<int?> deepMinutes = const Value.absent(),
                Value<int?> remMinutes = const Value.absent(),
                required String timeline,
                required int scoreTotal,
                required String scoreParts,
                required int scoreVersion,
                required bool partial,
                required bool edited,
                required bool interrupted,
                required bool lowSignal,
                Value<int?> mood = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<DateTime?> alarmAt = const Value.absent(),
                Value<int?> alarmWindow = const Value.absent(),
                Value<DateTime?> alarmRangAt = const Value.absent(),
                Value<int?> alarmSnoozes = const Value.absent(),
                Value<int?> snoringMinutes = const Value.absent(),
                Value<int?> coughs = const Value.absent(),
                Value<int?> talking = const Value.absent(),
                Value<double?> meanNoise = const Value.absent(),
                Value<String?> sourceName = const Value.absent(),
                Value<DateTime?> phoneStart = const Value.absent(),
                Value<DateTime?> sunriseAt = const Value.absent(),
                Value<DateTime?> sunsetAt = const Value.absent(),
                Value<DateTime?> civilDawnAt = const Value.absent(),
                Value<DateTime?> civilDuskAt = const Value.absent(),
                Value<String> tags = const Value.absent(),
                Value<String> soundsPlayed = const Value.absent(),
                Value<bool> reportSeen = const Value.absent(),
                Value<bool> restored = const Value.absent(),
                required DateTime updatedAt,
                Value<bool> deleted = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => NightsCompanion.insert(
                day: day,
                startAt: startAt,
                startOffset: startOffset,
                endAt: endAt,
                endOffset: endOffset,
                source: source,
                minutesAsleep: minutesAsleep,
                minutesAwakeAfterOnset: minutesAwakeAfterOnset,
                latency: latency,
                awakenings: awakenings,
                efficiency: efficiency,
                awakeMinutes: awakeMinutes,
                lightMinutes: lightMinutes,
                deepMinutes: deepMinutes,
                remMinutes: remMinutes,
                timeline: timeline,
                scoreTotal: scoreTotal,
                scoreParts: scoreParts,
                scoreVersion: scoreVersion,
                partial: partial,
                edited: edited,
                interrupted: interrupted,
                lowSignal: lowSignal,
                mood: mood,
                note: note,
                alarmAt: alarmAt,
                alarmWindow: alarmWindow,
                alarmRangAt: alarmRangAt,
                alarmSnoozes: alarmSnoozes,
                snoringMinutes: snoringMinutes,
                coughs: coughs,
                talking: talking,
                meanNoise: meanNoise,
                sourceName: sourceName,
                phoneStart: phoneStart,
                sunriseAt: sunriseAt,
                sunsetAt: sunsetAt,
                civilDawnAt: civilDawnAt,
                civilDuskAt: civilDuskAt,
                tags: tags,
                soundsPlayed: soundsPlayed,
                reportSeen: reportSeen,
                restored: restored,
                updatedAt: updatedAt,
                deleted: deleted,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$NightsTable, NightRow>(table),
                  BaseReferences<_$AppDatabase, $NightsTable, NightRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$NightsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $NightsTable,
      NightRow,
      $$NightsTableFilterComposer,
      $$NightsTableOrderingComposer,
      $$NightsTableAnnotationComposer,
      $$NightsTableCreateCompanionBuilder,
      $$NightsTableUpdateCompanionBuilder,
      (NightRow, BaseReferences<_$AppDatabase, $NightsTable, NightRow>),
      NightRow,
      PrefetchHooks Function()
    >;
typedef $$NightVitalsTableCreateCompanionBuilder =
    NightVitalsCompanion Function({
      required String day,
      Value<int?> lowestHeartRate,
      Value<int?> averageHeartRate,
      Value<double?> hrvSdnn,
      Value<double?> hrvRmssd,
      Value<double?> respiratoryRate,
      Value<double?> oxygenSaturation,
      Value<double?> wristTemperature,
      Value<int> rowid,
    });
typedef $$NightVitalsTableUpdateCompanionBuilder =
    NightVitalsCompanion Function({
      Value<String> day,
      Value<int?> lowestHeartRate,
      Value<int?> averageHeartRate,
      Value<double?> hrvSdnn,
      Value<double?> hrvRmssd,
      Value<double?> respiratoryRate,
      Value<double?> oxygenSaturation,
      Value<double?> wristTemperature,
      Value<int> rowid,
    });

class $$NightVitalsTableFilterComposer
    extends Composer<_$AppDatabase, $NightVitalsTable> {
  $$NightVitalsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get day => $composableBuilder(
    column: $table.day,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lowestHeartRate => $composableBuilder(
    column: $table.lowestHeartRate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get averageHeartRate => $composableBuilder(
    column: $table.averageHeartRate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get hrvSdnn => $composableBuilder(
    column: $table.hrvSdnn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get hrvRmssd => $composableBuilder(
    column: $table.hrvRmssd,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get respiratoryRate => $composableBuilder(
    column: $table.respiratoryRate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get oxygenSaturation => $composableBuilder(
    column: $table.oxygenSaturation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get wristTemperature => $composableBuilder(
    column: $table.wristTemperature,
    builder: (column) => ColumnFilters(column),
  );
}

class $$NightVitalsTableOrderingComposer
    extends Composer<_$AppDatabase, $NightVitalsTable> {
  $$NightVitalsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get day => $composableBuilder(
    column: $table.day,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lowestHeartRate => $composableBuilder(
    column: $table.lowestHeartRate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get averageHeartRate => $composableBuilder(
    column: $table.averageHeartRate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get hrvSdnn => $composableBuilder(
    column: $table.hrvSdnn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get hrvRmssd => $composableBuilder(
    column: $table.hrvRmssd,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get respiratoryRate => $composableBuilder(
    column: $table.respiratoryRate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get oxygenSaturation => $composableBuilder(
    column: $table.oxygenSaturation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get wristTemperature => $composableBuilder(
    column: $table.wristTemperature,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$NightVitalsTableAnnotationComposer
    extends Composer<_$AppDatabase, $NightVitalsTable> {
  $$NightVitalsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get day =>
      $composableBuilder(column: $table.day, builder: (column) => column);

  GeneratedColumn<int> get lowestHeartRate => $composableBuilder(
    column: $table.lowestHeartRate,
    builder: (column) => column,
  );

  GeneratedColumn<int> get averageHeartRate => $composableBuilder(
    column: $table.averageHeartRate,
    builder: (column) => column,
  );

  GeneratedColumn<double> get hrvSdnn =>
      $composableBuilder(column: $table.hrvSdnn, builder: (column) => column);

  GeneratedColumn<double> get hrvRmssd =>
      $composableBuilder(column: $table.hrvRmssd, builder: (column) => column);

  GeneratedColumn<double> get respiratoryRate => $composableBuilder(
    column: $table.respiratoryRate,
    builder: (column) => column,
  );

  GeneratedColumn<double> get oxygenSaturation => $composableBuilder(
    column: $table.oxygenSaturation,
    builder: (column) => column,
  );

  GeneratedColumn<double> get wristTemperature => $composableBuilder(
    column: $table.wristTemperature,
    builder: (column) => column,
  );
}

class $$NightVitalsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $NightVitalsTable,
          NightVitalsRow,
          $$NightVitalsTableFilterComposer,
          $$NightVitalsTableOrderingComposer,
          $$NightVitalsTableAnnotationComposer,
          $$NightVitalsTableCreateCompanionBuilder,
          $$NightVitalsTableUpdateCompanionBuilder,
          (
            NightVitalsRow,
            BaseReferences<_$AppDatabase, $NightVitalsTable, NightVitalsRow>,
          ),
          NightVitalsRow,
          PrefetchHooks Function()
        > {
  $$NightVitalsTableTableManager(_$AppDatabase db, $NightVitalsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$NightVitalsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$NightVitalsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$NightVitalsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> day = const Value.absent(),
                Value<int?> lowestHeartRate = const Value.absent(),
                Value<int?> averageHeartRate = const Value.absent(),
                Value<double?> hrvSdnn = const Value.absent(),
                Value<double?> hrvRmssd = const Value.absent(),
                Value<double?> respiratoryRate = const Value.absent(),
                Value<double?> oxygenSaturation = const Value.absent(),
                Value<double?> wristTemperature = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => NightVitalsCompanion(
                day: day,
                lowestHeartRate: lowestHeartRate,
                averageHeartRate: averageHeartRate,
                hrvSdnn: hrvSdnn,
                hrvRmssd: hrvRmssd,
                respiratoryRate: respiratoryRate,
                oxygenSaturation: oxygenSaturation,
                wristTemperature: wristTemperature,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String day,
                Value<int?> lowestHeartRate = const Value.absent(),
                Value<int?> averageHeartRate = const Value.absent(),
                Value<double?> hrvSdnn = const Value.absent(),
                Value<double?> hrvRmssd = const Value.absent(),
                Value<double?> respiratoryRate = const Value.absent(),
                Value<double?> oxygenSaturation = const Value.absent(),
                Value<double?> wristTemperature = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => NightVitalsCompanion.insert(
                day: day,
                lowestHeartRate: lowestHeartRate,
                averageHeartRate: averageHeartRate,
                hrvSdnn: hrvSdnn,
                hrvRmssd: hrvRmssd,
                respiratoryRate: respiratoryRate,
                oxygenSaturation: oxygenSaturation,
                wristTemperature: wristTemperature,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$NightVitalsTable, NightVitalsRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $NightVitalsTable,
                    NightVitalsRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$NightVitalsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $NightVitalsTable,
      NightVitalsRow,
      $$NightVitalsTableFilterComposer,
      $$NightVitalsTableOrderingComposer,
      $$NightVitalsTableAnnotationComposer,
      $$NightVitalsTableCreateCompanionBuilder,
      $$NightVitalsTableUpdateCompanionBuilder,
      (
        NightVitalsRow,
        BaseReferences<_$AppDatabase, $NightVitalsTable, NightVitalsRow>,
      ),
      NightVitalsRow,
      PrefetchHooks Function()
    >;
typedef $$SettingsTableCreateCompanionBuilder = SettingsCompanion Function({
  required String key,
  required String value,
  Value<int> rowid,
});
typedef $$SettingsTableUpdateCompanionBuilder = SettingsCompanion Function({
  Value<String> key,
  Value<String> value,
  Value<int> rowid,
});

class $$SettingsTableFilterComposer
    extends Composer<_$AppDatabase, $SettingsTable> {
  $$SettingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SettingsTableOrderingComposer
    extends Composer<_$AppDatabase, $SettingsTable> {
  $$SettingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SettingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SettingsTable> {
  $$SettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);
}

class $$SettingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SettingsTable,
          SettingRow,
          $$SettingsTableFilterComposer,
          $$SettingsTableOrderingComposer,
          $$SettingsTableAnnotationComposer,
          $$SettingsTableCreateCompanionBuilder,
          $$SettingsTableUpdateCompanionBuilder,
          (
            SettingRow,
            BaseReferences<_$AppDatabase, $SettingsTable, SettingRow>,
          ),
          SettingRow,
          PrefetchHooks Function()
        > {
  $$SettingsTableTableManager(_$AppDatabase db, $SettingsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> key = const Value.absent(),
            Value<String> value = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) => SettingsCompanion(key: key, value: value, rowid: rowid),
          createCompanionCallback: ({
            required String key,
            required String value,
            Value<int> rowid = const Value.absent(),
          }) => SettingsCompanion.insert(key: key, value: value, rowid: rowid),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SettingsTable, SettingRow>(table),
                  BaseReferences<_$AppDatabase, $SettingsTable, SettingRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SettingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SettingsTable,
      SettingRow,
      $$SettingsTableFilterComposer,
      $$SettingsTableOrderingComposer,
      $$SettingsTableAnnotationComposer,
      $$SettingsTableCreateCompanionBuilder,
      $$SettingsTableUpdateCompanionBuilder,
      (SettingRow, BaseReferences<_$AppDatabase, $SettingsTable, SettingRow>),
      SettingRow,
      PrefetchHooks Function()
    >;
typedef $$SoundEventsTableCreateCompanionBuilder =
    SoundEventsCompanion Function({
      required String day,
      required String id,
      required DateTime at,
      required int lengthMs,
      required SoundKind kind,
      required double peak,
      Value<double?> confidence,
      Value<String?> model,
      Value<SoundKind?> label,
      Value<String?> clip,
      Value<bool> clipDeleted,
      Value<bool> backedUp,
      Value<bool> nightDeleted,
      Value<int> rowid,
    });
typedef $$SoundEventsTableUpdateCompanionBuilder =
    SoundEventsCompanion Function({
      Value<String> day,
      Value<String> id,
      Value<DateTime> at,
      Value<int> lengthMs,
      Value<SoundKind> kind,
      Value<double> peak,
      Value<double?> confidence,
      Value<String?> model,
      Value<SoundKind?> label,
      Value<String?> clip,
      Value<bool> clipDeleted,
      Value<bool> backedUp,
      Value<bool> nightDeleted,
      Value<int> rowid,
    });

class $$SoundEventsTableFilterComposer
    extends Composer<_$AppDatabase, $SoundEventsTable> {
  $$SoundEventsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get day => $composableBuilder(
    column: $table.day,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get at => $composableBuilder(
    column: $table.at,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lengthMs => $composableBuilder(
    column: $table.lengthMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<SoundKind, SoundKind, String> get kind =>
      $composableBuilder(
        column: $table.kind,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<double> get peak => $composableBuilder(
    column: $table.peak,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get confidence => $composableBuilder(
    column: $table.confidence,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get model => $composableBuilder(
    column: $table.model,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<SoundKind?, SoundKind, String> get label =>
      $composableBuilder(
        column: $table.label,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get clip => $composableBuilder(
    column: $table.clip,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get clipDeleted => $composableBuilder(
    column: $table.clipDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get backedUp => $composableBuilder(
    column: $table.backedUp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get nightDeleted => $composableBuilder(
    column: $table.nightDeleted,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SoundEventsTableOrderingComposer
    extends Composer<_$AppDatabase, $SoundEventsTable> {
  $$SoundEventsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get day => $composableBuilder(
    column: $table.day,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get at => $composableBuilder(
    column: $table.at,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lengthMs => $composableBuilder(
    column: $table.lengthMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get peak => $composableBuilder(
    column: $table.peak,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get confidence => $composableBuilder(
    column: $table.confidence,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get model => $composableBuilder(
    column: $table.model,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get clip => $composableBuilder(
    column: $table.clip,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get clipDeleted => $composableBuilder(
    column: $table.clipDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get backedUp => $composableBuilder(
    column: $table.backedUp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get nightDeleted => $composableBuilder(
    column: $table.nightDeleted,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SoundEventsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SoundEventsTable> {
  $$SoundEventsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get day =>
      $composableBuilder(column: $table.day, builder: (column) => column);

  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get at =>
      $composableBuilder(column: $table.at, builder: (column) => column);

  GeneratedColumn<int> get lengthMs =>
      $composableBuilder(column: $table.lengthMs, builder: (column) => column);

  GeneratedColumnWithTypeConverter<SoundKind, String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<double> get peak =>
      $composableBuilder(column: $table.peak, builder: (column) => column);

  GeneratedColumn<double> get confidence => $composableBuilder(
    column: $table.confidence,
    builder: (column) => column,
  );

  GeneratedColumn<String> get model =>
      $composableBuilder(column: $table.model, builder: (column) => column);

  GeneratedColumnWithTypeConverter<SoundKind?, String> get label =>
      $composableBuilder(column: $table.label, builder: (column) => column);

  GeneratedColumn<String> get clip =>
      $composableBuilder(column: $table.clip, builder: (column) => column);

  GeneratedColumn<bool> get clipDeleted => $composableBuilder(
    column: $table.clipDeleted,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get backedUp =>
      $composableBuilder(column: $table.backedUp, builder: (column) => column);

  GeneratedColumn<bool> get nightDeleted => $composableBuilder(
    column: $table.nightDeleted,
    builder: (column) => column,
  );
}

class $$SoundEventsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SoundEventsTable,
          SoundEventRow,
          $$SoundEventsTableFilterComposer,
          $$SoundEventsTableOrderingComposer,
          $$SoundEventsTableAnnotationComposer,
          $$SoundEventsTableCreateCompanionBuilder,
          $$SoundEventsTableUpdateCompanionBuilder,
          (
            SoundEventRow,
            BaseReferences<_$AppDatabase, $SoundEventsTable, SoundEventRow>,
          ),
          SoundEventRow,
          PrefetchHooks Function()
        > {
  $$SoundEventsTableTableManager(_$AppDatabase db, $SoundEventsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SoundEventsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SoundEventsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SoundEventsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> day = const Value.absent(),
                Value<String> id = const Value.absent(),
                Value<DateTime> at = const Value.absent(),
                Value<int> lengthMs = const Value.absent(),
                Value<SoundKind> kind = const Value.absent(),
                Value<double> peak = const Value.absent(),
                Value<double?> confidence = const Value.absent(),
                Value<String?> model = const Value.absent(),
                Value<SoundKind?> label = const Value.absent(),
                Value<String?> clip = const Value.absent(),
                Value<bool> clipDeleted = const Value.absent(),
                Value<bool> backedUp = const Value.absent(),
                Value<bool> nightDeleted = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SoundEventsCompanion(
                day: day,
                id: id,
                at: at,
                lengthMs: lengthMs,
                kind: kind,
                peak: peak,
                confidence: confidence,
                model: model,
                label: label,
                clip: clip,
                clipDeleted: clipDeleted,
                backedUp: backedUp,
                nightDeleted: nightDeleted,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String day,
                required String id,
                required DateTime at,
                required int lengthMs,
                required SoundKind kind,
                required double peak,
                Value<double?> confidence = const Value.absent(),
                Value<String?> model = const Value.absent(),
                Value<SoundKind?> label = const Value.absent(),
                Value<String?> clip = const Value.absent(),
                Value<bool> clipDeleted = const Value.absent(),
                Value<bool> backedUp = const Value.absent(),
                Value<bool> nightDeleted = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SoundEventsCompanion.insert(
                day: day,
                id: id,
                at: at,
                lengthMs: lengthMs,
                kind: kind,
                peak: peak,
                confidence: confidence,
                model: model,
                label: label,
                clip: clip,
                clipDeleted: clipDeleted,
                backedUp: backedUp,
                nightDeleted: nightDeleted,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SoundEventsTable, SoundEventRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $SoundEventsTable,
                    SoundEventRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SoundEventsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SoundEventsTable,
      SoundEventRow,
      $$SoundEventsTableFilterComposer,
      $$SoundEventsTableOrderingComposer,
      $$SoundEventsTableAnnotationComposer,
      $$SoundEventsTableCreateCompanionBuilder,
      $$SoundEventsTableUpdateCompanionBuilder,
      (
        SoundEventRow,
        BaseReferences<_$AppDatabase, $SoundEventsTable, SoundEventRow>,
      ),
      SoundEventRow,
      PrefetchHooks Function()
    >;
typedef $$CloudCopiesTableCreateCompanionBuilder =
    CloudCopiesCompanion Function({
      required String kind,
      required String key,
      required String copy,
      Value<int> rowid,
    });
typedef $$CloudCopiesTableUpdateCompanionBuilder =
    CloudCopiesCompanion Function({
      Value<String> kind,
      Value<String> key,
      Value<String> copy,
      Value<int> rowid,
    });

class $$CloudCopiesTableFilterComposer
    extends Composer<_$AppDatabase, $CloudCopiesTable> {
  $$CloudCopiesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get copy => $composableBuilder(
    column: $table.copy,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CloudCopiesTableOrderingComposer
    extends Composer<_$AppDatabase, $CloudCopiesTable> {
  $$CloudCopiesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get copy => $composableBuilder(
    column: $table.copy,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CloudCopiesTableAnnotationComposer
    extends Composer<_$AppDatabase, $CloudCopiesTable> {
  $$CloudCopiesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get copy =>
      $composableBuilder(column: $table.copy, builder: (column) => column);
}

class $$CloudCopiesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CloudCopiesTable,
          CloudCopyRow,
          $$CloudCopiesTableFilterComposer,
          $$CloudCopiesTableOrderingComposer,
          $$CloudCopiesTableAnnotationComposer,
          $$CloudCopiesTableCreateCompanionBuilder,
          $$CloudCopiesTableUpdateCompanionBuilder,
          (
            CloudCopyRow,
            BaseReferences<_$AppDatabase, $CloudCopiesTable, CloudCopyRow>,
          ),
          CloudCopyRow,
          PrefetchHooks Function()
        > {
  $$CloudCopiesTableTableManager(_$AppDatabase db, $CloudCopiesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CloudCopiesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CloudCopiesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CloudCopiesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> kind = const Value.absent(),
                Value<String> key = const Value.absent(),
                Value<String> copy = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CloudCopiesCompanion(
                kind: kind,
                key: key,
                copy: copy,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String kind,
                required String key,
                required String copy,
                Value<int> rowid = const Value.absent(),
              }) => CloudCopiesCompanion.insert(
                kind: kind,
                key: key,
                copy: copy,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CloudCopiesTable, CloudCopyRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $CloudCopiesTable,
                    CloudCopyRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CloudCopiesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CloudCopiesTable,
      CloudCopyRow,
      $$CloudCopiesTableFilterComposer,
      $$CloudCopiesTableOrderingComposer,
      $$CloudCopiesTableAnnotationComposer,
      $$CloudCopiesTableCreateCompanionBuilder,
      $$CloudCopiesTableUpdateCompanionBuilder,
      (
        CloudCopyRow,
        BaseReferences<_$AppDatabase, $CloudCopiesTable, CloudCopyRow>,
      ),
      CloudCopyRow,
      PrefetchHooks Function()
    >;
typedef $$TrainingUploadsTableCreateCompanionBuilder =
    TrainingUploadsCompanion Function({
      required String day,
      required DateTime queuedAt,
      required TrainingAudio audio,
      Value<DateTime?> manifestUploadedAt,
      Value<String?> manifestHash,
      Value<int> rowid,
    });
typedef $$TrainingUploadsTableUpdateCompanionBuilder =
    TrainingUploadsCompanion Function({
      Value<String> day,
      Value<DateTime> queuedAt,
      Value<TrainingAudio> audio,
      Value<DateTime?> manifestUploadedAt,
      Value<String?> manifestHash,
      Value<int> rowid,
    });

class $$TrainingUploadsTableFilterComposer
    extends Composer<_$AppDatabase, $TrainingUploadsTable> {
  $$TrainingUploadsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get day => $composableBuilder(
    column: $table.day,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get queuedAt => $composableBuilder(
    column: $table.queuedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<TrainingAudio, TrainingAudio, String>
  get audio => $composableBuilder(
    column: $table.audio,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<DateTime> get manifestUploadedAt => $composableBuilder(
    column: $table.manifestUploadedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get manifestHash => $composableBuilder(
    column: $table.manifestHash,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TrainingUploadsTableOrderingComposer
    extends Composer<_$AppDatabase, $TrainingUploadsTable> {
  $$TrainingUploadsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get day => $composableBuilder(
    column: $table.day,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get queuedAt => $composableBuilder(
    column: $table.queuedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get audio => $composableBuilder(
    column: $table.audio,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get manifestUploadedAt => $composableBuilder(
    column: $table.manifestUploadedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get manifestHash => $composableBuilder(
    column: $table.manifestHash,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TrainingUploadsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TrainingUploadsTable> {
  $$TrainingUploadsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get day =>
      $composableBuilder(column: $table.day, builder: (column) => column);

  GeneratedColumn<DateTime> get queuedAt =>
      $composableBuilder(column: $table.queuedAt, builder: (column) => column);

  GeneratedColumnWithTypeConverter<TrainingAudio, String> get audio =>
      $composableBuilder(column: $table.audio, builder: (column) => column);

  GeneratedColumn<DateTime> get manifestUploadedAt => $composableBuilder(
    column: $table.manifestUploadedAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get manifestHash => $composableBuilder(
    column: $table.manifestHash,
    builder: (column) => column,
  );
}

class $$TrainingUploadsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TrainingUploadsTable,
          TrainingUploadRow,
          $$TrainingUploadsTableFilterComposer,
          $$TrainingUploadsTableOrderingComposer,
          $$TrainingUploadsTableAnnotationComposer,
          $$TrainingUploadsTableCreateCompanionBuilder,
          $$TrainingUploadsTableUpdateCompanionBuilder,
          (
            TrainingUploadRow,
            BaseReferences<
              _$AppDatabase,
              $TrainingUploadsTable,
              TrainingUploadRow
            >,
          ),
          TrainingUploadRow,
          PrefetchHooks Function()
        > {
  $$TrainingUploadsTableTableManager(
    _$AppDatabase db,
    $TrainingUploadsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TrainingUploadsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TrainingUploadsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TrainingUploadsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> day = const Value.absent(),
                Value<DateTime> queuedAt = const Value.absent(),
                Value<TrainingAudio> audio = const Value.absent(),
                Value<DateTime?> manifestUploadedAt = const Value.absent(),
                Value<String?> manifestHash = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TrainingUploadsCompanion(
                day: day,
                queuedAt: queuedAt,
                audio: audio,
                manifestUploadedAt: manifestUploadedAt,
                manifestHash: manifestHash,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String day,
                required DateTime queuedAt,
                required TrainingAudio audio,
                Value<DateTime?> manifestUploadedAt = const Value.absent(),
                Value<String?> manifestHash = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TrainingUploadsCompanion.insert(
                day: day,
                queuedAt: queuedAt,
                audio: audio,
                manifestUploadedAt: manifestUploadedAt,
                manifestHash: manifestHash,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TrainingUploadsTable, TrainingUploadRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $TrainingUploadsTable,
                    TrainingUploadRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TrainingUploadsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TrainingUploadsTable,
      TrainingUploadRow,
      $$TrainingUploadsTableFilterComposer,
      $$TrainingUploadsTableOrderingComposer,
      $$TrainingUploadsTableAnnotationComposer,
      $$TrainingUploadsTableCreateCompanionBuilder,
      $$TrainingUploadsTableUpdateCompanionBuilder,
      (
        TrainingUploadRow,
        BaseReferences<_$AppDatabase, $TrainingUploadsTable, TrainingUploadRow>,
      ),
      TrainingUploadRow,
      PrefetchHooks Function()
    >;
typedef $$NamedMixesTableCreateCompanionBuilder = NamedMixesCompanion Function({
  required String id,
  required String name,
  required String theme,
  required String layers,
  required DateTime createdAt,
  Value<int> rowid,
});
typedef $$NamedMixesTableUpdateCompanionBuilder = NamedMixesCompanion Function({
  Value<String> id,
  Value<String> name,
  Value<String> theme,
  Value<String> layers,
  Value<DateTime> createdAt,
  Value<int> rowid,
});

class $$NamedMixesTableFilterComposer
    extends Composer<_$AppDatabase, $NamedMixesTable> {
  $$NamedMixesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get theme => $composableBuilder(
    column: $table.theme,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get layers => $composableBuilder(
    column: $table.layers,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$NamedMixesTableOrderingComposer
    extends Composer<_$AppDatabase, $NamedMixesTable> {
  $$NamedMixesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get theme => $composableBuilder(
    column: $table.theme,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get layers => $composableBuilder(
    column: $table.layers,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$NamedMixesTableAnnotationComposer
    extends Composer<_$AppDatabase, $NamedMixesTable> {
  $$NamedMixesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get theme =>
      $composableBuilder(column: $table.theme, builder: (column) => column);

  GeneratedColumn<String> get layers =>
      $composableBuilder(column: $table.layers, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$NamedMixesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $NamedMixesTable,
          NamedMixRow,
          $$NamedMixesTableFilterComposer,
          $$NamedMixesTableOrderingComposer,
          $$NamedMixesTableAnnotationComposer,
          $$NamedMixesTableCreateCompanionBuilder,
          $$NamedMixesTableUpdateCompanionBuilder,
          (
            NamedMixRow,
            BaseReferences<_$AppDatabase, $NamedMixesTable, NamedMixRow>,
          ),
          NamedMixRow,
          PrefetchHooks Function()
        > {
  $$NamedMixesTableTableManager(_$AppDatabase db, $NamedMixesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$NamedMixesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$NamedMixesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$NamedMixesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> theme = const Value.absent(),
                Value<String> layers = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => NamedMixesCompanion(
                id: id,
                name: name,
                theme: theme,
                layers: layers,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                required String theme,
                required String layers,
                required DateTime createdAt,
                Value<int> rowid = const Value.absent(),
              }) => NamedMixesCompanion.insert(
                id: id,
                name: name,
                theme: theme,
                layers: layers,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$NamedMixesTable, NamedMixRow>(table),
                  BaseReferences<_$AppDatabase, $NamedMixesTable, NamedMixRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$NamedMixesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $NamedMixesTable,
      NamedMixRow,
      $$NamedMixesTableFilterComposer,
      $$NamedMixesTableOrderingComposer,
      $$NamedMixesTableAnnotationComposer,
      $$NamedMixesTableCreateCompanionBuilder,
      $$NamedMixesTableUpdateCompanionBuilder,
      (
        NamedMixRow,
        BaseReferences<_$AppDatabase, $NamedMixesTable, NamedMixRow>,
      ),
      NamedMixRow,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$NightsTableTableManager get nights =>
      $$NightsTableTableManager(_db, _db.nights);
  $$NightVitalsTableTableManager get nightVitals =>
      $$NightVitalsTableTableManager(_db, _db.nightVitals);
  $$SettingsTableTableManager get settings =>
      $$SettingsTableTableManager(_db, _db.settings);
  $$SoundEventsTableTableManager get soundEvents =>
      $$SoundEventsTableTableManager(_db, _db.soundEvents);
  $$CloudCopiesTableTableManager get cloudCopies =>
      $$CloudCopiesTableTableManager(_db, _db.cloudCopies);
  $$TrainingUploadsTableTableManager get trainingUploads =>
      $$TrainingUploadsTableTableManager(_db, _db.trainingUploads);
  $$NamedMixesTableTableManager get namedMixes =>
      $$NamedMixesTableTableManager(_db, _db.namedMixes);
}
