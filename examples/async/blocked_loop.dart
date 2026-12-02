import 'dart:async';

// The event loop is single threaded: a timer due now still waits for
// synchronous code to finish. The output order does not depend on timing.
void main() {
  Timer(Duration.zero, () => print('timer fired'));

  var sum = 0;
  for (var i = 1; i <= 5000000; i++) {
    sum += i;
  }
  print('synchronous loop finished: $sum');
  print('main returns; now the event loop can run the timer');
}
