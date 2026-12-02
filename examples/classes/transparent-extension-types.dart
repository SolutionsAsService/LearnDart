// 'implements int' makes the extension type transparent: all int members
// stay available, plus the ones declared here.
extension type Count(int value) implements int {
  Count get next => Count(value + 1);
  bool get isDozen => value == 12;
}

// Not transparent: only the members declared below exist.
extension type Opaque(int value) {
  Opaque get next => Opaque(value + 1);
}

// Implementing a supertype of the representation type exposes only
// that part of the interface.
extension type Words(List<String> _) implements Iterable<String> {
  String get sentence => _.join(' ');
}

void main() {
  var c = Count(11);
  print(c.next);
  print(c.next.isDozen);
  print(c.isEven);          // an int member
  print(c + 1);             // int operator, result is an int
  int plain = c;            // allowed: Count implements int
  print(plain);

  var o = Opaque(1);
  print(o.next.value);
  // o.isEven and `int x = o;` would not compile.

  var w = Words(['extension', 'types', 'wrap', 'values']);
  print(w.sentence);
  print(w.length);          // from Iterable
  print(w.map((s) => s.length).toList());
}
