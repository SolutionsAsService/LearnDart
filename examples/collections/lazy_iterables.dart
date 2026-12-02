// where and map are lazy: nothing runs until something iterates the result.
void main() {
  final numbers = [1, 2, 3, 4];

  final evens = numbers.where((n) {
    print('  testing $n');
    return n.isEven;
  });
  print('where called, nothing tested yet');

  final doubled = evens.map((n) {
    print('  doubling $n');
    return n * 2;
  });
  print('map called, still nothing');

  print('first: ${doubled.first}');
  print('--- iterating all');
  for (final d in doubled) {
    print('got $d');
  }

  // Iterating again repeats the work.
  print('--- toList');
  print(doubled.toList());
}
