String _secret = 'Hello';

String get secret {
  print('getter used');
  return _secret.toUpperCase();
}

set secret(String value) {
  print('setter used');
  if (value.isNotEmpty) _secret = value;
}

foo() {}

(String, int) pair() => ('something', 42);

Iterable<int> countTo(int n) sync* {
  for (var i = 1; i <= n; i++) {
    yield i;
  }
}

void main() {
  print(secret);
  secret = 'Dart is fun';
  print(secret);

  print(foo());

  var (text, number) = pair();
  print('$text $number');

  print(countTo(4).toList());
}
