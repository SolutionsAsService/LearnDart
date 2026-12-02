import 'dart:async';

// Code shaped the way the "recommended" lint set prefers: final locals,
// const where possible, explicit types on public members, and unawaited()
// for a future you deliberately do not wait for.
class Greeter {
  const Greeter(this.greeting);

  final String greeting;

  String greet(String name) => '$greeting, $name!';
}

Future<void> notify(List<String> sink, String message) async {
  sink.add(message);
}

Future<void> main() async {
  const greeter = Greeter('Hello');
  final sink = <String>[];

  unawaited(notify(sink, 'started')); // deliberate: no need to wait
  await notify(sink, greeter.greet('Dash'));
  await notify(sink, 'finished');

  for (final line in sink) {
    print(line);
  }
}
