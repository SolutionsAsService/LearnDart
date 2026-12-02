void main() {
  final started = 'now'; // set once, at run time
  const pressure = 1000000;
  const double atm = 1.01325 * pressure; // compile-time constant

  print('$started $atm');

  final list = [1, 2];
  list.add(3); // the object can change, the variable cannot be reassigned
  print(list);

  const frozen = [1, 2];
  try {
    final List<int> view = frozen;
    view.add(3);
  } on UnsupportedError catch (e) {
    print('const list is immutable: ${e.runtimeType}');
  }
}
