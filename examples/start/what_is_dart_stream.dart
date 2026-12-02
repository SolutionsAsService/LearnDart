// A small taste of the language: a generator that yields values lazily.
Iterable<int> squares(int n) sync* {
  for (var i = 1; i <= n; i++) {
    yield i * i;
  }
}

Future<String> greet(String name) async {
  return 'Hello, $name';
}

void main() async {
  print(squares(5).toList());
  print(await greet('Dash'));
}
