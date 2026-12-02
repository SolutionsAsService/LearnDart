// Dart checks types before the program runs, and also keeps values null-free
// unless a type says otherwise.
void main() {
  var count = 3; // inferred as int
  String label = 'items';
  print('$count $label');

  Object anything = 'text';
  print('anything holds a ${anything.runtimeType}');

  String? maybeName; // the ? allows null
  print('maybeName is $maybeName');

  dynamic loose = 5; // static checking is off for this variable
  loose = 'now a string';
  print('loose holds a ${loose.runtimeType}');
}
