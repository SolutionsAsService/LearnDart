import 'dart:math' as math;

abstract class Shape {
  double get area;
  String get name;

  /// Names starting with an underscore are private to this library (file).
  String get label => _format(name, area);
}

class Circle extends Shape {
  Circle(this.radius);
  final double radius;
  @override
  String get name => 'circle';
  @override
  double get area => math.pi * radius * radius;
}

class Square extends Shape {
  Square(this.side);
  final double side;
  @override
  String get name => 'square';
  @override
  double get area => side * side;

  // Same library, so Circle-or-Square code could read this directly.
  String get secretNote => 'private to the library: $_hidden';
}

const _hidden = 'only code in shapes.dart can name me';

String _format(String name, double area) => '$name with area ${area.toStringAsFixed(2)}';

/// Not exported by geometry.dart, so a package user cannot import it from there.
String internalHelper() => 'internalHelper from lib/src/shapes.dart';
