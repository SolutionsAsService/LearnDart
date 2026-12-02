import 'dart:async';

// A broadcast stream allows many listeners, but it does not keep events
// for listeners that arrive late.
void main() async {
  final controller = StreamController<int>.broadcast();

  controller.stream.listen((v) => print('first listener: $v'));
  controller.add(1);
  await Future<void>.delayed(Duration.zero);

  controller.stream.listen((v) => print('second listener: $v'));
  controller.add(2);
  controller.add(3);
  await Future<void>.delayed(Duration.zero);

  await controller.close();
  print('isBroadcast: ${controller.stream.isBroadcast}');

  // Turn a single-subscription stream into a broadcast one.
  final single = Stream.fromIterable([10, 20, 30]);
  final shared = single.asBroadcastStream();
  print('sum: ${await shared.fold<int>(0, (a, b) => a + b)}');
}
