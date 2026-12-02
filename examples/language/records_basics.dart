(int, int) swap((int, int) r) {
  var (a, b) = r;
  return (b, a);
}

({String name, int age}) userInfo(Map<String, dynamic> json) {
  return (name: json['name'] as String, age: json['age'] as int);
}

void main() {
  var record = ('first', a: 2, b: true, 'last');
  print(record);
  print(record.$1);
  print(record.a);
  print(record.b);
  print(record.$2);

  print(swap((1, 2)));

  var (name: n, age: a) = userInfo({'name': 'Dash', 'age': 10});
  print('$n is $a');

  (int a, int b) ab = (1, 2);
  (int x, int y) xy = (1, 2);
  print(ab == xy);
  ({int a, int b}) named1 = (a: 1, b: 2);
  ({int b, int a}) named2 = (b: 2, a: 1);
  print(named1 == named2);

  var list = [(1, 'one'), (2, 'two')];
  for (final (id, word) in list) {
    print('$id -> $word');
  }
}
