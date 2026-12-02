extension type Meters(double value) {
  Meters operator +(Meters other) => Meters(value + other.value);
}

extension type Feet(double value) {
  Meters toMeters() => Meters(value * 0.3048);
}

void main() {
  var m = Meters(2.5);
  // An extension type without 'implements Object' is not an Object statically,
  // so a cast is needed to ask runtime questions about it.
  Object o = m as Object;

  // At run time there is no trace of the extension type.
  print(o.runtimeType);
  print(o is double);
  print(o is Meters);

  // A double also passes an 'is Meters' test: only the static type changes.
  Object plain = 1.5;
  print(plain is Meters);
  if (plain case Meters v) {
    print('matched as Meters: ${v.value}');
  }

  // List<Meters> is List<double> at run time.
  var lengths = [Meters(1), Meters(2)];
  print(lengths.runtimeType);
  Object asObject = lengths;
  print(asObject is List<double>);

  // Both extension types are doubles underneath, so the compiler
  // keeps them apart but the runtime cannot.
  var f = Feet(10);
  print(f.toMeters().value);
  print((m + f.toMeters()).value);
}
