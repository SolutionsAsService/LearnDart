import 'dart:async';

// Schedules work on the three places Dart can put it, then shows the order
// in which the event loop runs it.
void main() {
  print('1 main starts');

  Timer.run(() => print('5 Timer.run callback (event queue)'));
  Future(() => print('6 Future() callback (event queue)'));
  Future.delayed(Duration.zero, () => print('7 Future.delayed(zero) (event queue)'));

  scheduleMicrotask(() => print('3 first microtask'));
  Future.microtask(() => print('4 second microtask'));

  print('2 main ends');
}
