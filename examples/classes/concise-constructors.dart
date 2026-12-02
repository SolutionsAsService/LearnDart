// These forms need a language version of at least 3.13.
class Point {
  double x, y;

  // Concise unnamed generative constructor.
  new(this.x, this.y);

  // Concise named generative constructor.
  new origin() : x = 0, y = 0;

  // Concise factory constructor, equivalent to `factory Point.clone(...)`.
  factory clone(Point other) => Point(other.x, other.y);

  @override
  String toString() => 'Point($x, $y)';
}

// A primary constructor declares the fields and the constructor in the header.
class Size(final int width, final int height) {
  int get area => width * height;
}

void main() {
  var p = Point(1, 2);
  print(p);
  print(Point.origin());
  print(Point.clone(p));
  var s = Size(3, 4);
  print('${s.width} x ${s.height} = ${s.area}');
}
