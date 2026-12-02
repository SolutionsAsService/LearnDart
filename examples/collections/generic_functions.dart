// Generic functions let the argument types decide the result type.
T firstOr<T>(List<T> items, T fallback) =>
    items.isEmpty ? fallback : items.first;

List<R> mapAll<T, R>(List<T> items, R Function(T) f) => [
  for (final item in items) f(item),
];

T largest<T extends Comparable<T>>(List<T> items) {
  var best = items.first;
  for (final item in items) {
    if (item.compareTo(best) > 0) best = item;
  }
  return best;
}

void main() {
  print(firstOr([5, 6], 0));
  print(firstOr(<String>[], 'empty'));
  print(mapAll([1, 2, 3], (n) => 'n$n'));
  print(mapAll<String, int>(['a', 'bcd'], (s) => s.length));
  print(largest([3, 9, 4]));
  print(largest(['pear', 'apple', 'zebra']));
  print(largest<num>([1.5, 7, 0.5])); // double alone is not Comparable<double>
}
