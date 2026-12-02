// What type does a literal get? Empty braces and mixed elements surprise people.
String kind(Object o) => switch (o) {
  Map() => 'a Map',
  Set() => 'a Set',
  List() => 'a List',
  _ => 'something else',
};

void main() {
  var empty = {};
  var emptySet = <int>{};
  print('{} is ${kind(empty)}');
  print('<int>{} is ${kind(emptySet)}');
  print('{1} is ${kind({1})}');
  print('{1: "one"} is ${kind({1: 'one'})}');

  var ints = [1, 2, 3];
  var mixed = [1, 'two', 3.0];
  var numbers = [1, 2.5];
  print('${ints.runtimeType} ${mixed.runtimeType} ${numbers.runtimeType}');

  List<Object?> loose = [1, null, 'x'];
  print(loose.runtimeType);

  const frozen = [1, 2, 3];
  print(identical(frozen, const [1, 2, 3]));
  print(identical([1, 2, 3], [1, 2, 3]));
}
