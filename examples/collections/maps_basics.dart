// Maps pair each key with one value.
void main() {
  final ages = {'ada': 36, 'alan': 41};
  ages['grace'] = 85;
  ages['ada'] = 37;
  print(ages);

  print(ages['alan']); // 41
  print(ages['linus']); // null: the key is missing
  print(ages.containsKey('grace'));
  print('${ages.length} entries');

  final counts = <String, int>{};
  for (final word in 'to be or not to be'.split(' ')) {
    counts[word] = (counts[word] ?? 0) + 1;
  }
  print(counts);

  final groups = <int, List<String>>{};
  for (final word in ['one', 'two', 'three', 'four']) {
    groups.putIfAbsent(word.length, () => []).add(word);
  }
  print(groups);

  for (final MapEntry(:key, :value) in ages.entries) {
    print('$key is $value');
  }
  ages.remove('alan');
  print(ages.keys.toList()..sort());
}
