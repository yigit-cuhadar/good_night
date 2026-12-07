import 'package:flutter_test/flutter_test.dart';
import 'package:good_night/core/scene/star_field.dart';

void main() {
  test('a star dims to 30% halfway through its 3.2 s twinkle', () {
    expect(starTwinkle(0), 1);
    expect(starTwinkle(1.6), closeTo(.3, 1e-5));
    expect(starTwinkle(3.2), closeTo(1, 1e-5));
    expect(starTwinkle(4.8), closeTo(.3, 1e-5));
  });

  group('starGatherAt', () {
    test('starts with the stars out and the content dissolved', () {
      final f = starGatherAt(0);
      expect(f.away, 1);
      expect(f.stars, closeTo(.7, 1e-5));
      expect(f.content, 0);
    });

    test('the stars are home and the content sharp at 0.84 s', () {
      final f = starGatherAt(.84);
      expect(f.away, closeTo(0, 1e-5));
      expect(f.stars, closeTo(.9, 1e-5));
      expect(f.content, closeTo(1, 1e-5));
    });

    test('the stars have faded by 1.4 s', () {
      expect(starGatherAt(1.4).stars, closeTo(0, 1e-5));
      expect(starGatherAt(1.12).stars, inExclusiveRange(0, .9));
    });
  });
}
