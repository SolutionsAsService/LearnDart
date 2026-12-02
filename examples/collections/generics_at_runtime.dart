// Dart keeps type arguments at runtime, and collections are checked.
String describe(Object o) =>
    'List<String>: ${o is List<String>}, List<int>: ${o is List<int>}';

void main() {
  var names = <String>['a', 'b'];
  print(describe(names));
  print(describe([1, 2]));
  print(names.runtimeType);

  List<Object> objects = names; // allowed: List<String> is a List<Object>
  try {
    objects.add(42); // but the real list only holds strings
  } on TypeError {
    print('adding an int failed');
  }
  print(names);

  var inferred = [1, 2, 3];
  print(inferred.runtimeType);
  var widened = [...inferred, 1.5];
  print(widened.runtimeType);

  Map<String, List<int>> table = {'a': [1], 'b': [2, 3]};
  print(table.values.expand((l) => l).toList());
}
