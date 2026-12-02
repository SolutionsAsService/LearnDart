class Base {
  final String label;

  Base(String label) : label = _trace('Base initializer list', label) {
    print('Base body');
  }

  static String _trace(String step, String value) {
    print(step);
    return value;
  }
}

class Derived extends Base {
  final int size = _announce('Derived field initializer', 10);
  final String detail;
  late final String summary = _build();

  Derived(String name, this.detail)
    : super(name.toUpperCase()) {
    print('Derived body: label=$label detail=$detail');
  }

  static int _announce(String step, int value) {
    print(step);
    return value;
  }

  String _build() {
    print('building summary lazily');
    return '$label/$detail/$size';
  }
}

void main() {
  print('--- constructing');
  var d = Derived('box', 'wide');
  print('--- constructed');
  print('summary not computed yet');
  print(d.summary);
  print(d.summary);
}
