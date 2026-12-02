// A null check promotes a local variable to its non-nullable type.
String shout(String? text) {
  if (text == null) {
    return '(nothing)';
  }
  // text is a String from here on.
  return text.toUpperCase();
}

int length1(String? s) {
  if (s != null) {
    return s.length;
  }
  return 0;
}

int length2(String? s) {
  if (s == null) return 0;
  return s.length;
}

void main() {
  print(shout('dart'));
  print(shout(null));
  print(length1('abc') + length2('de'));
  print(length1(null) + length2(null));

  Object value = 'hello';
  if (value is String) {
    print(value.length); // promoted from Object to String
  }
  if (value is! int) {
    print('not an int');
  }
}
