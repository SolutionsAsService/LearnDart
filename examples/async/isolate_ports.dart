import 'dart:async';
import 'dart:isolate';

// A long-lived worker talking over ports. Main sends requests and the
// worker answers each one before main sends the next, so the output order
// is fixed by the program, not by timing.
void worker(SendPort toMain) {
  final inbox = ReceivePort();
  toMain.send(inbox.sendPort); // hand main a way to reach us

  inbox.listen((message) {
    if (message == null) {
      toMain.send('worker: bye');
      inbox.close(); // no open port left, so the worker isolate can exit
      return;
    }
    final word = message as String;
    toMain.send('worker: $word -> ${word.toUpperCase()}');
  });
}

void main() async {
  final fromWorker = ReceivePort();
  await Isolate.spawn(worker, fromWorker.sendPort);

  // StreamIterator reads one message at a time from the port.
  final replies = StreamIterator<Object?>(fromWorker);
  await replies.moveNext();
  final toWorker = replies.current as SendPort;

  for (final word in ['dart', 'isolate', 'port']) {
    toWorker.send(word);
    await replies.moveNext();
    print(replies.current);
  }

  toWorker.send(null);
  await replies.moveNext();
  print(replies.current);
  await replies.cancel(); // stop listening so main can exit
}
