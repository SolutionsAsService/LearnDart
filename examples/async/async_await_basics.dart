// Async functions return a Future; await unwraps it inside another async
// function. Future.delayed only simulates slow work here: each step awaits
// the previous one, so the order never depends on timing.
Future<String> fetchName(int id) async {
  await Future<void>.delayed(const Duration(milliseconds: 10));
  return 'user$id';
}

Future<int> nameLength(int id) async {
  final name = await fetchName(id);
  return name.length;
}

void main() async {
  final pending = fetchName(1);
  print('pending is a ${pending.runtimeType}');

  print('awaited: ${await pending}');
  print('length: ${await nameLength(42)}');

  // await on a plain value just yields that value.
  final plain = await 7;
  print('plain: $plain');

  // then() does the same job as await, with a callback.
  final done = nameLength(5).then((n) => 'then got $n');
  print(await done);
}
