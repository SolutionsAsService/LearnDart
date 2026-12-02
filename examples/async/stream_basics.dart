import 'dart:async';

// Three ways to read the same stream: await for, listen, and helper
// methods such as toList. A stream made with async* produces its events
// one at a time, as the listener asks for them.
Stream<int> countTo(int n) async* {
  for (var i = 1; i <= n; i++) {
    yield i;
  }
}

Future<int> sum(Stream<int> events) async {
  var total = 0;
  await for (final value in events) {
    total += value;
  }
  return total;
}

void main() async {
  print('sum: ${await sum(countTo(5))}');

  final finished = Completer<void>();
  countTo(3).listen(
    (v) => print('listen got $v'),
    onDone: () {
      print('listen done');
      finished.complete();
    },
  );
  await finished.future;

  print('toList: ${await countTo(4).toList()}');
  print('first: ${await countTo(4).first}');
  print('length: ${await countTo(4).length}');

  // break leaves the loop and cancels the subscription.
  await for (final v in countTo(100)) {
    if (v > 2) break;
    print('loop saw $v');
  }
}
