import 'dart:isolate';

int slowFib(int n) => n < 2 ? n : slowFib(n - 1) + slowFib(n - 2);

// Isolate.run starts a new isolate, runs the function there and returns
// its result as a Future. Errors thrown there are rethrown here.
void main() async {
  final fib = await Isolate.run(() => slowFib(27));
  print('fib(27) computed in another isolate: $fib');

  final inputs = [20, 21, 22];
  final results = await Future.wait(
    inputs.map((n) => Isolate.run(() => slowFib(n))),
  );
  print('three isolates at once: $results');

  try {
    await Isolate.run(() {
      throw StateError('failed inside the worker');
    });
  } on StateError catch (e) {
    print('caught here: ${e.message}');
  }
}
