// Lists are ordered, indexed and growable by default.
void main() {
  final fruits = ['apple', 'pear', 'plum'];
  print(fruits);
  print('length ${fruits.length}, first ${fruits.first}, last ${fruits.last}');
  print('index 1 is ${fruits[1]}');

  fruits.add('cherry');
  fruits.insert(0, 'apricot');
  fruits.remove('pear');
  print(fruits);

  fruits[0] = 'avocado';
  print(fruits.indexOf('plum'));
  print(fruits.contains('pear'));

  final copy = [...fruits]..sort();
  print(copy);
  print(fruits.sublist(1, 3));

  try {
    print(fruits[10]);
  } on RangeError catch (e) {
    print('RangeError for index ${e.invalidValue}');
  }
}
