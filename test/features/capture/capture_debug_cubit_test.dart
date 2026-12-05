import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:good_night/features/capture/domain/capture_entities.dart';
import 'package:good_night/features/capture/domain/capture_usecases.dart';
import 'package:good_night/features/capture/domain/night_capture_repository.dart';
import 'package:good_night/features/capture/presentation/capture_debug_cubit.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepository extends Mock implements NightCaptureRepository {}

void main() {
  late _MockRepository repository;
  final startedAt = DateTime(2026, 12, 5, 23);
  final running = CaptureSession(running: true, startedAt: startedAt);
  final stopped = CaptureSession(
    running: false,
    startedAt: startedAt,
    epochs: 2,
  );
  const log = NightLogFile(
    path: '/n/a.jsonl',
    name: 'a.jsonl',
    bytes: 10,
    end: NightLogEnd.stopped,
  );
  const labels = ClassifierLabels(
    total: 3,
    snoring: true,
    cough: true,
    speech: false,
  );
  const denied = CaptureFailure(CaptureFailureReason.microphoneDenied);

  setUpAll(() => registerFallbackValue(log));

  setUp(() {
    repository = _MockRepository();
    when(() => repository.session()).thenAnswer((_) async => Ok(running));
    when(() => repository.logs()).thenAnswer((_) async => const Ok([log]));
  });

  CaptureDebugCubit build({Duration refreshEvery = const Duration(hours: 1)}) =>
      CaptureDebugCubit(
        getMicrophoneAccess: GetMicrophoneAccess(repository),
        requestMicrophone: RequestMicrophone(repository),
        startCapture: StartCapture(repository),
        stopCapture: StopCapture(repository),
        getCaptureSession: GetCaptureSession(repository),
        checkClassifier: CheckClassifier(repository),
        listNightLogs: ListNightLogs(repository),
        exportNightLog: ExportNightLog(repository),
        refreshEvery: refreshEvery,
      );

  test('the classifier check looks for snoring, cough and speech', () async {
    when(() => repository.soundLabels())
        .thenAnswer((_) async => const Ok(['snoring', 'cough', 'dog_bark']));
    expect((await CheckClassifier(repository)()).valueOrNull, labels);
  });

  blocTest<CaptureDebugCubit, CaptureDebugState>(
    'load reads the microphone, the classifier, the session and the logs',
    setUp: () {
      when(() => repository.microphoneGranted())
          .thenAnswer((_) async => const Ok(false));
      when(() => repository.soundLabels())
          .thenAnswer((_) async => const Ok(['snoring', 'cough', 'dog_bark']));
    },
    build: build,
    act: (cubit) => cubit.load(),
    expect: () => [
      const CaptureDebugState(microphone: false, classifier: labels),
      CaptureDebugState(
        microphone: false,
        classifier: labels,
        session: running,
        logs: const [log],
      ),
    ],
  );

  blocTest<CaptureDebugCubit, CaptureDebugState>(
    'asking for the microphone shows the answer',
    setUp: () =>
        when(() => repository.requestMicrophone())
            .thenAnswer((_) async => const Ok(true)),
    build: build,
    act: (cubit) => cubit.askMicrophone(),
    expect: () => [const CaptureDebugState(microphone: true)],
  );

  blocTest<CaptureDebugCubit, CaptureDebugState>(
    'start runs busy, then refreshes',
    setUp: () =>
        when(() => repository.start()).thenAnswer((_) async => const Ok(null)),
    build: build,
    act: (cubit) => cubit.start(),
    expect: () => [
      const CaptureDebugState(busy: true),
      const CaptureDebugState(),
      CaptureDebugState(session: running, logs: const [log]),
    ],
    verify: (_) => verify(() => repository.start()).called(1),
  );

  blocTest<CaptureDebugCubit, CaptureDebugState>(
    'a refused start shows its failure',
    setUp: () =>
        when(() => repository.start())
            .thenAnswer((_) async => const Err(denied)),
    build: build,
    act: (cubit) => cubit.start(),
    expect: () => [
      const CaptureDebugState(busy: true),
      const CaptureDebugState(failure: denied),
      CaptureDebugState(session: running, logs: const [log], failure: denied),
    ],
  );

  blocTest<CaptureDebugCubit, CaptureDebugState>(
    'stop ends the session and refreshes',
    setUp: () {
      when(() => repository.stop()).thenAnswer((_) async => const Ok(null));
      when(() => repository.session()).thenAnswer((_) async => Ok(stopped));
    },
    build: build,
    seed: () => CaptureDebugState(session: running),
    act: (cubit) => cubit.stop(),
    expect: () => [
      CaptureDebugState(session: running, busy: true),
      CaptureDebugState(session: running),
      CaptureDebugState(session: stopped, logs: const [log]),
    ],
    verify: (_) => verify(() => repository.stop()).called(1),
  );

  blocTest<CaptureDebugCubit, CaptureDebugState>(
    'refresh takes the newest status',
    setUp: () => when(() => repository.session()).thenAnswer(
      (_) async =>
          Ok(CaptureSession(running: true, startedAt: startedAt, epochs: 6)),
    ),
    build: build,
    seed: () => CaptureDebugState(session: running),
    act: (cubit) => cubit.refresh(),
    expect: () => [
      CaptureDebugState(
        session: CaptureSession(running: true, startedAt: startedAt, epochs: 6),
        logs: const [log],
      ),
    ],
  );

  blocTest<CaptureDebugCubit, CaptureDebugState>(
    'a failed export shows its failure',
    setUp: () =>
        when(() => repository.export(any()))
            .thenAnswer((_) async => const Err(UnknownFailure('no sheet'))),
    build: build,
    act: (cubit) => cubit.export(log),
    expect: () => [
      isA<CaptureDebugState>().having(
        (s) => s.failure?.message,
        'failure',
        'no sheet',
      ),
    ],
  );

  blocTest<CaptureDebugCubit, CaptureDebugState>(
    'a shared log changes nothing',
    setUp: () =>
        when(() => repository.export(any()))
            .thenAnswer((_) async => const Ok(null)),
    build: build,
    act: (cubit) => cubit.export(log),
    expect: () => <CaptureDebugState>[],
    verify: (_) => verify(() => repository.export(log)).called(1),
  );

  test('the newest log gives the sound counts', () {
    const counts = SoundCounts(snoring: 3, noise: 1);
    const newest = NightLogFile(
      path: '/n/b.jsonl',
      name: 'b.jsonl',
      bytes: 10,
      end: NightLogEnd.stopped,
      sounds: counts,
    );
    expect(const CaptureDebugState().lastSounds, isNull);
    expect(const CaptureDebugState(logs: [newest, log]).lastSounds, counts);
  });

  blocTest<CaptureDebugCubit, CaptureDebugState>(
    'refresh shows a stopped night finishing',
    setUp: () => when(() => repository.session()).thenAnswer(
      (_) async => Ok(
        CaptureSession(running: false, finishing: true, startedAt: startedAt),
      ),
    ),
    build: build,
    seed: () => CaptureDebugState(session: running),
    act: (cubit) => cubit.refresh(),
    expect: () => [
      CaptureDebugState(
        session: CaptureSession(
          running: false,
          finishing: true,
          startedAt: startedAt,
        ),
        logs: const [log],
      ),
    ],
  );

  group('the periodic refresh', () {
    const every = Duration(milliseconds: 20);

    setUp(() {
      when(() => repository.microphoneGranted())
          .thenAnswer((_) async => const Ok(true));
      when(() => repository.soundLabels())
          .thenAnswer((_) async => const Ok(<String>[]));
    });

    test('runs while a session runs', () async {
      final cubit = build(refreshEvery: every);
      await cubit.load();
      clearInteractions(repository);
      await Future<void>.delayed(every * 5);
      verify(() => repository.session()).called(greaterThanOrEqualTo(2));
      await cubit.close();
    });

    test('waits while none runs', () async {
      when(() => repository.session())
          .thenAnswer((_) async => const Ok(CaptureSession.none));
      final cubit = build(refreshEvery: every);
      await cubit.load();
      clearInteractions(repository);
      await Future<void>.delayed(every * 5);
      verifyNever(() => repository.session());
      await cubit.close();
    });

    test('goes on while the night is finishing', () async {
      when(() => repository.session()).thenAnswer(
        (_) async => Ok(
          CaptureSession(running: false, finishing: true, startedAt: startedAt),
        ),
      );
      final cubit = build(refreshEvery: every);
      await cubit.load();
      clearInteractions(repository);
      await Future<void>.delayed(every * 5);
      verify(() => repository.session()).called(greaterThanOrEqualTo(2));
      await cubit.close();
    });

    test('stops when the page closes', () async {
      final cubit = build(refreshEvery: every);
      await cubit.load();
      await cubit.close();
      clearInteractions(repository);
      await Future<void>.delayed(every * 5);
      verifyNever(() => repository.session());
    });
  });
}
