import 'package:test/test.dart';

// A matcher can describe itself and explain why a value did not match.
// That text is what a failing expect() shows you. Here we ask matchers
// for it directly, so no test has to fail.
void explain(String label, Matcher matcher, Object? actual) {
  final expected = StringDescription();
  matcher.describe(expected);
  final state = <Object?, Object?>{};
  final matched = matcher.matches(actual, state);
  print(label);
  print('  expects: $expected');
  print('  matches: $matched');
  if (!matched) {
    final why = StringDescription();
    matcher.describeMismatch(actual, why, state, false);
    print('  why not: ${why.toString().replaceAll('\n', ' | ')}');
  }
}

void main() {
  explain('equals', equals('a-b'), 'a-b');
  explain('equals (different)', equals('a_b'), 'a-b');
  explain('range', allOf(greaterThan(1), lessThan(5)), 7);
  explain('contains', contains(5), [1, 2, 3]);
  explain('isA', isA<String>(), 12);
}
