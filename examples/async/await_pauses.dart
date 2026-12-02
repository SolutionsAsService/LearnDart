// An async function runs synchronously until its first await, then hands
// control back to its caller and resumes later from the event loop.
Future<void> greet(String name) async {
  print('  $name: before await');
  await null;
  print('  $name: after await');
}

void main() async {
  print('main: calling greet(A)');
  final first = greet('A');
  print('main: greet(A) returned a Future, main keeps running');
  final second = greet('B');
  print('main: greet(B) returned too');
  await Future.wait([first, second]);
  print('main: both finished');
}
