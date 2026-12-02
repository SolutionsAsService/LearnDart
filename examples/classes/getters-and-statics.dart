class Temperature {
  static const double absoluteZeroCelsius = -273.15;
  static int created = 0;

  double _celsius;

  Temperature.celsius(double value) : _celsius = value {
    created++;
  }

  Temperature.fahrenheit(double value)
    : _celsius = (value - 32) * 5 / 9 {
    created++;
  }

  double get celsius => _celsius;

  set celsius(double value) {
    if (value < absoluteZeroCelsius) {
      throw ArgumentError.value(value, 'value', 'below absolute zero');
    }
    _celsius = value;
  }

  double get fahrenheit => _celsius * 9 / 5 + 32;

  static Temperature freezing() => Temperature.celsius(0);

  @override
  String toString() => '${_celsius.toStringAsFixed(1)} C';
}

void main() {
  var t = Temperature.celsius(21.5);
  print('$t is ${t.fahrenheit.toStringAsFixed(1)} F');

  t.celsius = 100;
  print('now $t');

  try {
    t.celsius = -300;
  } on ArgumentError catch (e) {
    print('rejected: ${e.message}');
  }

  var boiling = Temperature.fahrenheit(212);
  print('212 F is $boiling');
  print('freezing is ${Temperature.freezing()}');
  print('objects created: ${Temperature.created}');
}
