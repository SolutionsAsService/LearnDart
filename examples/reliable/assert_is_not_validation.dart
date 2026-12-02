// assert is a development check: it can be switched off. Input you must
// always reject needs a real throw. This program was started without
// --enable-asserts, so the first function accepts a bad value silently.
class Percent {
  Percent.unchecked(this.value) : assert(value >= 0 && value <= 100);

  Percent.checked(this.value) {
    if (value < 0 || value > 100) {
      throw RangeError.range(value, 0, 100, 'value');
    }
  }

  final int value;
}

void main() {
  var enabled = false;
  assert(enabled = true);
  print('assertions enabled: $enabled');

  try {
    final p = Percent.unchecked(250);
    print('unchecked accepted ${p.value}');
  } on AssertionError {
    print('unchecked rejected 250 with an AssertionError');
  }

  try {
    final p = Percent.checked(250);
    print('checked accepted ${p.value}');
  } on RangeError catch (e) {
    print('checked rejected 250: $e');
  }
}
