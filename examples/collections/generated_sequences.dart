// A sync* function and Iterable.generate make sequences computed on demand.
Iterable<int> naturals() sync* {
  var n = 1;
  while (true) {
    print('  producing $n');
    yield n++;
  }
}

Iterable<int> countdown(int from) sync* {
  for (var i = from; i > 0; i--) {
    yield i;
  }
}

void main() {
  print(countdown(3).toList());
  print(Iterable<int>.generate(5, (i) => i * i).toList());

  // naturals() never ends, but take(3) only asks for three values.
  final firstThree = naturals().take(3);
  print('created, not run yet');
  print(firstThree.toList());

  final oddSquares = naturals().where((n) => n.isOdd).map((n) => n * n);
  print(oddSquares.take(2).toList());
}
