sealed class Shape {}

class Square implements Shape {
  final double length;
  Square(this.length);
}

class Circle implements Shape {
  final double radius;
  Circle(this.radius);
}

double area(Shape shape) => switch (shape) {
      Square(length: var l) => l * l,
      Circle(radius: var r) => 3 * r * r,
    };

String classify(Object? o) => switch (o) {
      null => 'null',
      int n when n < 0 => 'negative int',
      int() => 'int',
      String s => 'string of ${s.length}',
      [] => 'empty list',
      [var only] => 'list with one: $only',
      [_, _] => 'list of two',
      (int a, int b) => 'record sum ${a + b}',
      _ => 'other',
    };

void main() {
  print(area(Square(2)));
  print(area(Circle(2)));
  for (final o in [null, -3, 4, 'hey', [], [1], [1, 2], (1, 2), 2.5]) {
    print(classify(o));
  }

  Object data = {'user': ['Lily', 13]};
  if (data case {'user': [String name, int age]}) {
    print('User $name is $age years old.');
  }
  Object bad = {'user': ['Lily']};
  if (bad case {'user': [String name, int age]}) {
    print('unexpected $name $age');
  } else {
    print('did not match');
  }
}
