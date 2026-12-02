sealed class Shape {}

class Circle extends Shape {
  final double radius;
  Circle(this.radius);
}

class Square extends Shape {
  final double side;
  Square(this.side);
}

class Rectangle extends Shape {
  final double width, height;
  Rectangle(this.width, this.height);
}

// No default branch: the compiler knows every direct subtype of Shape,
// and reports an error if a case is missing.
double area(Shape shape) => switch (shape) {
  Circle(:var radius) => 3.14159 * radius * radius,
  Square(:var side) => side * side,
  Rectangle(:var width, :var height) => width * height,
};

String label(Shape shape) => switch (shape) {
  Circle() => 'circle',
  Square() => 'square',
  Rectangle(width: var w, height: var h) when w == h => 'square-shaped rectangle',
  Rectangle() => 'rectangle',
};

void main() {
  var shapes = <Shape>[Circle(1), Square(2), Rectangle(2, 3), Rectangle(3, 3)];
  for (final s in shapes) {
    print('${label(s)}: ${area(s).toStringAsFixed(2)}');
  }
}
