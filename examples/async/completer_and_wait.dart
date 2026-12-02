import 'dart:async';

// Completers finish futures by hand, so this example controls the exact
// order of completion without relying on timers.
void main() async {
  final a = Completer<String>();
  final b = Completer<String>();
  final c = Completer<String>();

  final all = Future.wait([a.future, b.future, c.future]);

  // Complete out of order on purpose.
  c.complete('third');
  a.complete('first');
  b.complete('second');

  // Results come back in the order the futures were passed in,
  // not the order they completed.
  print(await all);

  // One failure makes Future.wait fail with that error.
  final ok = Future<int>.value(1);
  final bad = Future<int>.error(StateError('boom'));
  try {
    await Future.wait([ok, bad]);
  } on StateError catch (e) {
    print('wait failed: ${e.message}');
  }

  // A future can complete only once.
  try {
    a.complete('again');
  } on StateError catch (e) {
    print('second complete: ${e.message}');
  }
}
