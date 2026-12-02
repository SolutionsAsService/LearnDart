// Stream methods return new streams, so you can chain them like Iterable
// methods. Nothing runs until somebody listens.
Stream<int> numbers() async* {
  for (var i = 1; i <= 10; i++) {
    print('  producing $i');
    yield i;
  }
}

Future<String> shout(int n) async => 'N$n!';

void main() async {
  final pipeline = numbers()
      .where((n) => n.isEven)
      .map((n) => n * n)
      .take(3);
  print('pipeline built, nothing produced yet');
  print('result: ${await pipeline.toList()}');

  final labels = await Stream.fromIterable([1, 2, 3]).asyncMap(shout).toList();
  print('asyncMap: $labels');

  Stream<int> flaky() async* {
    yield 1;
    yield 2;
    throw const FormatException('bad record');
  }

  try {
    await for (final v in flaky()) {
      print('flaky gave $v');
    }
  } on FormatException catch (e) {
    print('loop threw: ${e.message}');
  }

  final recovered = await flaky().handleError((Object e) {}).toList();
  print('handleError kept: $recovered');
}
