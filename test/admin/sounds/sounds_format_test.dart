import 'package:flutter_test/flutter_test.dart';
import 'package:good_night/admin/sounds/domain/sounds_overview.dart';
import 'package:good_night/admin/sounds/presentation/sounds_format.dart';

void main() {
  test('names each kind of value', () {
    expect(modelLabel(const BuiltinModel()), 'Apple built-in (apple-sound-v1)');
    expect(
      modelLabel(const ReleasedModel(id: 'gn-3', path: 'p', sha256: 's')),
      'gn-3',
    );
    expect(modelLabel(const InvalidModel('{')), contains('Unreadable'));
  });

  test('shortens a SHA-256 and sizes files', () {
    expect(shortSha('0123456789abcdef'), '0123456789ab');
    expect(shortSha('abc'), 'abc');
    expect(sizeLabel(999), '999 B');
    expect(sizeLabel(1500), '1.5 KB');
    expect(sizeLabel(2340000), '2.3 MB');
  });

  test('rounds a share to a percentage', () {
    expect(percentLabel(2 / 3), '67%');
    expect(percentLabel(0), '0%');
  });

  test('lists the live ids once, built-in left out', () {
    const release = ReleasedModel(id: 'gn-3', path: 'p', sha256: 's');
    const model = LiveSoundModel(
      version: 1,
      defaultValue: release,
      conditional: [
        ('ios', release),
        ('beta', InvalidModel('{')),
        ('android', BuiltinModel()),
      ],
    );
    expect(model.liveIds, ['gn-3', '{']);
    expect(model.builtinEverywhere, isFalse);
    expect(
      const LiveSoundModel(
        version: 1,
        defaultValue: BuiltinModel(),
        conditional: [],
      ).builtinEverywhere,
      isTrue,
    );
  });

  test('confirms the share of same-kind answers', () {
    const count = LabelCount(
      model: 'm',
      kind: 'snoring',
      asked: 4,
      same: 3,
      other: 0,
      noise: 1,
    );
    expect(count.confirmed, 0.75);
  });
}
