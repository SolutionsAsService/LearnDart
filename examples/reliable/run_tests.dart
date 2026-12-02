import 'package:learndart_reliable/slug.dart';
import 'package:test/test.dart';

// A real package:test file. The runner executes it with `dart run` and,
// when every test passes, prints one summary line. `dart test run_tests.dart`
// runs the same file with the full runner and a richer report.
void main() {
  group('slugify', () {
    test('lowercases and joins words with dashes', () {
      expect(slugify('Hello, Dart World!'), equals('hello-dart-world'));
    });

    test('trims separators at both ends', () {
      expect(slugify('  --Dart--  '), 'dart');
    });

    test('returns an empty string when nothing is left', () {
      expect(slugify('!!!'), isEmpty);
    });
  });

  group('average', () {
    late List<num> values;

    setUp(() {
      values = [2, 4, 9];
    });

    test('adds up and divides', () {
      expect(average(values), closeTo(5.0, 1e-9));
    });

    test('rejects an empty list', () {
      expect(() => average([]), throwsA(isA<ArgumentError>()));
    });
  });

  test('async tests simply return a Future', () async {
    final value = await Future.delayed(const Duration(milliseconds: 5), () => 21);
    expect(value * 2, 42);
  });
}
