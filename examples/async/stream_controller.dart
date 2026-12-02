import 'dart:async';

// A StreamController lets ordinary code push events into a stream.
// Events are delivered after the current synchronous code finishes.
void main() async {
  final controller = StreamController<String>(
    onListen: () => print('someone started listening'),
  );

  controller.add('a'); // buffered until a listener arrives
  controller.add('b');

  controller.stream.listen(
    (event) => print('event: $event'),
    onError: (Object e) => print('error event: $e'),
    onDone: () => print('done event'),
  );

  controller.add('c');
  controller.addError(StateError('something broke'));
  controller.add('d');
  print('all adds returned, nothing delivered yet');

  await controller.close();

  // A single-subscription stream cannot be listened to twice.
  try {
    controller.stream.listen((_) {});
  } on StateError catch (e) {
    print('second listen: ${e.message}');
  }
}
