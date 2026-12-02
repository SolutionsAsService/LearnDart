extension type IdNumber(int id) {
  // Wraps the int '<' operator; '+' is deliberately left out.
  bool operator <(IdNumber other) => id < other.id;

  // New members are ordinary members of the extension type.
  String get label => 'ID-${id.toString().padLeft(6, '0')}';
}

void main() {
  var a = IdNumber(42);
  var b = IdNumber(1000);

  print(a < b);
  print(b < a);
  print(a.label);
  print(b.label);

  // The representation object is reachable through the getter.
  print(a.id + 1);

  // These lines would not compile:
  //   a + 10;          // no '+' operator on IdNumber
  //   int n = a;       // IdNumber is not assignable to int
  //   a.isEven;        // int members are not available
  int n = a as int;
  print('cast back to int: ${n.isEven}');
}
