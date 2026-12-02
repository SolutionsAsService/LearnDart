import 'dart:async';

void main() {
  print('1 main starts');
  Timer.run(() => print('5 a timer'));
  Future(() => print('6 a future'));
  scheduleMicrotask(() => print('3 a microtask'));
  Future.microtask(() => print('4 another'));
  print('2 main ends');
}
