// Named parameters are optional unless marked required.
String describe({
  required String name,
  int age = 0,
  String? note,
  required String? title,
}) {
  final parts = <String>['$name ($age)'];
  if (title != null) parts.add(title);
  if (note != null) parts.add(note);
  return parts.join(', ');
}

void main() {
  print(describe(name: 'Ada', title: 'Countess'));
  print(describe(name: 'Alan', age: 41, note: 'logician', title: null));

  // describe(name: 'Grace');  // error: the argument for 'title' is required
}
