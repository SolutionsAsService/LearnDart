class ImmutablePoint {
  final int x, y;
  const ImmutablePoint(this.x, this.y);
}

class Logger {
  final String name;
  static final Map<String, Logger> _cache = {};

  // A factory constructor can return an existing instance.
  factory Logger(String name) {
    return _cache.putIfAbsent(name, () {
      print('creating logger "$name"');
      return Logger._internal(name);
    });
  }

  Logger._internal(this.name);

  void log(String message) => print('[$name] $message');
}

void main() {
  // const constructors in a const context give one canonical instance.
  var a = const ImmutablePoint(1, 1);
  var b = const ImmutablePoint(1, 1);
  print('const a and b identical: ${identical(a, b)}');

  // The same constructor without const builds a new object each time.
  var c = ImmutablePoint(1, 1);
  var d = ImmutablePoint(1, 1);
  print('a and c identical: ${identical(a, c)}');
  print('c and d identical: ${identical(c, d)}');

  // Only the first const is needed inside a const context.
  const shapes = {
    'line': [ImmutablePoint(0, 0), ImmutablePoint(1, 10)],
  };
  print('line has ${shapes['line']!.length} points');

  var first = Logger('ui');
  var second = Logger('ui');
  var other = Logger('db');
  first.log('hello');
  print('first and second identical: ${identical(first, second)}');
  print('first and other identical: ${identical(first, other)}');
}
