import 'dart:math';

class Point {
  final double x;
  final double y;

  // Generative constructor with initializing formal parameters.
  Point(this.x, this.y);

  // Named constructor with an initializer list.
  Point.origin() : x = 0, y = 0;

  // Redirecting constructor: empty body, forwards to Point(x, y).
  Point.alongXAxis(double x) : this(x, 0);

  // Named constructor that validates with an assert.
  Point.polar(double radius, double angle)
    : assert(radius >= 0),
      x = radius * cos(angle),
      y = radius * sin(angle);

  double distanceTo(Point other) {
    final dx = x - other.x;
    final dy = y - other.y;
    return sqrt(dx * dx + dy * dy);
  }

  // A getter looks like a field to the caller.
  double get lengthFromOrigin => distanceTo(Point.origin());

  @override
  String toString() => 'Point(${x.toStringAsFixed(2)}, ${y.toStringAsFixed(2)})';
}

void main() {
  var a = Point(3, 4);
  var b = Point.origin();
  var c = Point.alongXAxis(5);
  var d = Point.polar(2, pi / 2);

  print(a);
  print(b);
  print(c);
  print(d);
  print('a to b: ${a.distanceTo(b)}');
  print('length of a: ${a.lengthFromOrigin}');
}
