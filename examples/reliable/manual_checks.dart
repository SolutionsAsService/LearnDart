import 'package:learndart_reliable/slug.dart';

// Before a test framework: call the code, compare, print. It works, but
// you write the reporting yourself and the first failure is easy to miss.
int failures = 0;

void check(String name, Object? actual, Object? expected) {
  final ok = actual == expected;
  if (!ok) failures++;
  print('${ok ? 'PASS' : 'FAIL'} $name');
  if (!ok) print('     expected $expected, got $actual');
}

void main() {
  check('slugify joins words', slugify('Hello, Dart World!'), 'hello-dart-world');
  check('slugify trims', slugify('  --Dart--  '), 'dart');
  check('average of three', average([1, 2, 6]), 3.0);
  check('deliberate failure', slugify('A B'), 'a_b');
  print('failures: $failures');
}
