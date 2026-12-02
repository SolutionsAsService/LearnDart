// An assignment can end a promotion, and a Never function keeps analysis happy.
String? read(String key) => key.isEmpty ? null : key;

void main() {
  String? name = read('dart');

  if (name != null) {
    print(name.length); // promoted to String
    name = read(''); // assigning a String? ends the promotion
    print(name); // plain String? again
  }

  String? maybe = read('ok');
  if (maybe == null) fail('maybe was null'); // fail returns Never
  print(maybe.length); // promoted: the null case cannot get here

  String? later = read('x');
  void clear() {
    later = null;
  }

  clear();
  print(later);
  if (later != null) {
    print('still set');
  } else {
    print('cleared by the closure');
  }
}

Never fail(String message) {
  throw StateError(message);
}
