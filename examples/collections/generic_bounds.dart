// A bound limits which types a type parameter accepts.
class Shape {
  Shape(this.name, this.area);
  final String name;
  final double area;
}

class Circle extends Shape {
  Circle(double r) : super('circle', 3.14 * r * r);
}

class Square extends Shape {
  Square(double s) : super('square', s * s);
}

class Gallery<T extends Shape> {
  final List<T> _items = [];
  void add(T item) => _items.add(item);
  double get totalArea => _items.fold(0.0, (sum, s) => sum + s.area);
  String get names => _items.map((s) => s.name).join(', ');
}

class Cache<T extends Object> {
  final Map<String, T> _store = {};
  void put(String key, T value) => _store[key] = value;
  T? get(String key) => _store[key]; // T? is how "missing" is expressed
}

void main() {
  final shapes = Gallery<Shape>()
    ..add(Circle(1))
    ..add(Square(2));
  print('${shapes.names}: ${shapes.totalArea.toStringAsFixed(2)}');

  final squares = Gallery<Square>()..add(Square(3));
  print(squares.totalArea);

  final cache = Cache<int>()..put('a', 1);
  print(cache.get('a'));
  print(cache.get('b'));
}
