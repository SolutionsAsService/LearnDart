extension type const Email._(String value) {
  // The representation constructor is private, so every Email passes a check.
  Email.parse(String input) : this._(_validate(input));

  static String _validate(String input) {
    final trimmed = input.trim().toLowerCase();
    final at = trimmed.indexOf('@');
    if (at < 1 || at == trimmed.length - 1) {
      throw FormatException('not an email address', input);
    }
    return trimmed;
  }

  String get domain => value.substring(value.indexOf('@') + 1);
}

extension type Celsius(double degrees) {
  Celsius.fromFahrenheit(double f) : degrees = (f - 32) * 5 / 9;
  double get fahrenheit => degrees * 9 / 5 + 32;
}

void send(Email to) => print('sending to ${to.value}');

void main() {
  var e = Email.parse('  Ada@Example.org ');
  send(e);
  print(e.domain);

  try {
    Email.parse('nobody');
  } on FormatException catch (ex) {
    print('${ex.message}: "${ex.source}"');
  }

  // send('ada@example.org') would not compile: a String is not an Email.

  var boiling = Celsius.fromFahrenheit(212);
  print('${boiling.degrees} C = ${boiling.fahrenheit} F');
}
