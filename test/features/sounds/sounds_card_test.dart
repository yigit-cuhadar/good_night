import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:good_night/core/design/design.dart';
import 'package:good_night/core/l10n/l10n.dart';
import 'package:good_night/features/night/domain/night.dart';
import 'package:good_night/features/sounds/domain/sound_event.dart';
import 'package:good_night/features/sounds/presentation/sounds_card.dart';
import 'package:good_night/features/sounds/presentation/sounds_card_cubit.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/widgets/_harness.dart';
import '../tracked_night/night_logs.dart';
import 'sound_fixtures.dart';

class _MockSoundsCardCubit extends MockCubit<List<SoundEvent>?>
    implements SoundsCardCubit {}

void main() {
  final phone = phoneNight();
  final night = Night(
    day: phone.day,
    start: phone.start,
    startOffset: phone.startOffset,
    end: phone.end,
    endOffset: phone.endOffset,
    source: phone.source,
    minutesAsleep: phone.minutesAsleep,
    score: phone.score,
    scoreVersion: phone.scoreVersion,
    sounds: const SoundSummary(snoringMinutes: 7, coughs: 2, talking: 1),
    updatedAt: phone.updatedAt,
  );
  final events = [
    sound('a', minute: 20),
    sound('b', kind: SoundKind.cough, minute: 70),
    sound('c', kind: SoundKind.cough, minute: 150),
    sound('d', kind: SoundKind.speech, minute: 200),
    sound('e', kind: SoundKind.noise, minute: 300),
  ];

  /// The heard card, a page's width on a 402-point phone, in [locale].
  Future<void> pump(WidgetTester tester, Locale locale) async {
    await loadNunito(tester);
    final cubit = _MockSoundsCardCubit();
    whenListen(
      cubit,
      const Stream<List<SoundEvent>?>.empty(),
      initialState: events,
    );
    await tester.pumpWidget(
      gnHarness(
        BlocProvider<SoundsCardCubit>.value(
          value: cubit,
          child: SoundsCard(night: night, kept: true),
        ),
        width: 402 - 2 * GnSpace.gutter,
        locale: locale,
      ),
    );
    expect(tester.takeException(), isNull);
  }

  List<String> captions(Locale locale) {
    final l10n = lookupAppLocalizations(locale);
    return [
      l10n.soundsCardSnoring,
      l10n.soundsCardCoughs(2),
      l10n.soundsCardTalking,
      l10n.soundsCardNoises(1),
    ];
  }

  /// The top of each line [text] is drawn on.
  Set<double> lineTops(WidgetTester tester, String text) => tester
      .renderObject<RenderParagraph>(
        find.descendant(of: find.text(text), matching: find.byType(RichText)),
      )
      .getBoxesForSelection(
        TextSelection(baseOffset: 0, extentOffset: text.length),
      )
      .map((box) => box.top)
      .toSet();

  testWidgets('the snoring minutes are held to their unit', (tester) async {
    await pump(tester, const Locale('en'));
    expect(find.text('7\u00A0min'), findsOneWidget);
  });

  testWidgets('a caption whose word is wider than its column shrinks with '
      'the others instead of breaking in the word', (tester) async {
    for (final locale in const [Locale('ru'), Locale('uk')]) {
      await pump(tester, locale);
      final sizes = <double>{};
      for (final caption in captions(locale)) {
        expect(lineTops(tester, caption), hasLength(1), reason: caption);
        sizes.add(tester.widget<Text>(find.text(caption)).style!.fontSize!);
      }
      expect(sizes, hasLength(1), reason: '$locale');
      expect(sizes.single, lessThan(12), reason: '$locale');
      expect(sizes.single, greaterThan(10), reason: '$locale');
    }
  });

  testWidgets('a caption of two words wraps between them, centred, and '
      'the first lines of the four stand level', (tester) async {
    const locale = Locale('de');
    await pump(tester, locale);
    final [snoring, coughs, talking, noise] = captions(locale);
    expect(lineTops(tester, noise), hasLength(2));
    final wrapped = tester.widget<Text>(find.text(noise));
    expect(wrapped.textAlign, TextAlign.center);
    expect(wrapped.style!.fontSize, 12);
    final tops = {
      for (final caption in [snoring, coughs, talking, noise])
        tester.getRect(find.text(caption)).top,
    };
    expect(tops, hasLength(1));
  });

  testWidgets('English captions keep their size on one line', (tester) async {
    const locale = Locale('en');
    await pump(tester, locale);
    for (final caption in captions(locale)) {
      expect(lineTops(tester, caption), hasLength(1), reason: caption);
      expect(tester.widget<Text>(find.text(caption)).style!.fontSize, 12);
    }
  });
}
