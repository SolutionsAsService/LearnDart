import 'dart:math';

abstract class Shape {
  final String name;
  Shape(this.name);

  double get area; // abstract: subclasses must provide it

  String describe() => '$name with area ${area.toStringAsFixed(2)}';
}

class Circle extends Shape {
  final double radius;
  Circle(this.radius) : super('circle');

  @override
  double get area => pi * radius * radius;
}

class Rectangle extends Shape {
  final double width, height;
  Rectangle(this.width, this.height) : super('rectangle');

  @override
  double get area => width * height;
}

class Square extends Rectangle {
  Square(double side) : super(side, side);

  @override
  String describe() => 'square! ${super.describe()}';
}

void main() {
  List<Shape> shapes = [Circle(1.5), Rectangle(2, 3), Square(4)];
  for (final s in shapes) {
    print(s.describe());
  }
  var square = shapes.last;
  print('square is Rectangle: ${square is Rectangle}');
  print('square is Circle: ${square is Circle}');
  var sorted = shapes.toList()..sort((a, b) => b.area.compareTo(a.area));
  print('largest: ${sorted.first.describe()}');
}
