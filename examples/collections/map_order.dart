// The default Map and Set remember insertion order; others sort or do not.
import 'dart:collection';

void main() {
  final byInsertion = {'pear': 1, 'apple': 2, 'fig': 3};
  print(byInsertion.keys.toList());

  byInsertion.remove('apple');
  byInsertion['apple'] = 4; // a removed key comes back at the end
  print(byInsertion.keys.toList());

  byInsertion['fig'] = 30; // updating keeps the position
  print(byInsertion);

  final sorted = SplayTreeMap<String, int>.of(byInsertion);
  print(sorted);

  final sortedSet = SplayTreeSet<int>()..addAll([5, 1, 4, 1, 3]);
  print(sortedSet);

  final keys = byInsertion.keys.toList()..sort();
  print(keys);
  print({for (final k in keys) k: byInsertion[k]});
}
