// Sets keep each element once and answer "is it in here?" quickly.
void main() {
  final tags = {...['dart', 'flutter', 'dart']};
  print(tags);
  print('length ${tags.length}');

  print(tags.add('web')); // true: it was new
  print(tags.add('web')); // false: it was already there
  print(tags.contains('flutter'));

  final a = {1, 2, 3, 4};
  final b = {3, 4, 5};
  print('union ${a.union(b)}');
  print('intersection ${a.intersection(b)}');
  print('difference ${a.difference(b)}');

  // Removing duplicates from a list.
  final unique = [3, 1, 3, 2, 1].toSet().toList();
  print(unique);
}
