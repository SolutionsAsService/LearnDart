import 'dart:async';

// A chain of microtasks that schedule more microtasks runs to completion
// before any timer callback, even though the timer was created first.
int remaining = 3;

void step() {
  if (remaining == 0) return;
  print('microtask, $remaining left');
  remaining--;
  scheduleMicrotask(step);
}

void main() {
  Timer.run(() => print('timer callback runs last'));
  scheduleMicrotask(step);
  print('main ends');
}
