class Person {
  final String _name;
  Person(this._name);

  String greet(String who) => 'Hello, $who. I am $_name.';
}

// Impostor takes only the interface of Person, none of its code.
class Impostor implements Person {
  @override
  String get _name => '';

  @override
  String greet(String who) => 'Hi $who. Do you know who I am?';
}

abstract interface class Printer {
  void printLine(String text);
}

abstract interface class Counter {
  int get count;
}

// A class can implement several interfaces.
class ConsolePrinter implements Printer, Counter {
  int _lines = 0;

  @override
  int get count => _lines;

  @override
  void printLine(String text) {
    _lines++;
    print('$_lines: $text');
  }
}

String greetBob(Person person) => person.greet('Bob');

void main() {
  print(greetBob(Person('Kathy')));
  print(greetBob(Impostor()));

  var p = ConsolePrinter();
  p.printLine('first');
  p.printLine('second');
  Printer asPrinter = p;
  asPrinter.printLine('third');
  Counter asCounter = p;
  print('counted ${asCounter.count} lines');
  Object o = p;
  print('as Object: is Printer ${o is Printer}, is Counter ${o is Counter}');
}
