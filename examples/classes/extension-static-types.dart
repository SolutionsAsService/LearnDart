extension NumberParsing on String {
  int parseInt() => int.parse(this);
}

extension IntKind on int {
  String get kind => 'int';
}

extension NumKind on num {
  String get kind => 'num';
}

extension on String? {
  String get orEmpty => this ?? '';
}

void main() {
  var v = '2';
  print(v.parseInt());

  // Extensions are resolved against the static type, so dynamic fails.
  dynamic d = '2';
  try {
    print(d.parseInt());
  } on NoSuchMethodError {
    print('dynamic receiver: NoSuchMethodError');
  }

  // The same object, two static types, two different extension members.
  int i = 3;
  num n = 3;
  print('int variable: ${i.kind}');
  print('num variable: ${n.kind}');

  // An extension on a nullable type also works on null.
  String? maybe;
  print('length of null as empty: ${maybe.orEmpty.length}');
}
