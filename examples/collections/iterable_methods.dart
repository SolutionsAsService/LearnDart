// The common Iterable methods work on lists, sets, map keys and more.
void main() {
  final words = ['apple', 'fig', 'banana', 'kiwi', 'cherry'];

  print(words.where((w) => w.length > 4).toList());
  print(words.map((w) => w.length).toList());
  print(words.any((w) => w.startsWith('k')));
  print(words.every((w) => w.length >= 3));
  print(words.firstWhere((w) => w.contains('an')));
  print(words.firstWhere((w) => w.length > 10, orElse: () => 'none'));
  print(words.take(2).toList());
  print(words.skip(3).toList());
  print(words.takeWhile((w) => w != 'banana').toList());

  final total = words.fold<int>(0, (sum, w) => sum + w.length);
  print('total letters: $total');
  print(words.map((w) => w.length).reduce((a, b) => a > b ? a : b));

  final lengths = {'a': 1, 'bb': 2}.values;
  print(lengths.toList());

  try {
    print(<String>[].first);
  } on StateError catch (e) {
    print('StateError: ${e.message}');
  }
  print(words.expand((w) => [w[0], w[1]]).take(4).toList());
}
