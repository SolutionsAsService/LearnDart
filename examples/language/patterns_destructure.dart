class Point {
  final int x, y;
  const Point(this.x, this.y);
}

void main() {
  var [a, b, c] = [1, 2, 3];
  print(a + b + c);

  var (s, [p, q]) = ('str', [1, 2]);
  print('$s $p $q');

  var (left, right) = ('left', 'right');
  (left, right) = (right, left);
  print('$left $right');

  var Point(:x, :y) = const Point(3, 4);
  print('x=$x y=$y');

  var {'user': [name, age]} = {
    'user': ['Lily', 13],
  };
  print('$name is $age');

  Map<String, int> hist = {'a': 23, 'b': 100};
  for (var MapEntry(:key, value: count) in hist.entries) {
    print('$key occurred $count times');
  }

  var [first, ...rest] = [10, 20, 30];
  print('$first $rest');
}
