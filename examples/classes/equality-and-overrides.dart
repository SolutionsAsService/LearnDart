class Money {
  final int cents;
  final String currency;

  const Money(this.cents, this.currency);

  // If you override ==, override hashCode to agree with it.
  @override
  bool operator ==(Object other) =>
      other is Money && other.cents == cents && other.currency == currency;

  @override
  int get hashCode => Object.hash(cents, currency);

  Money operator +(Money other) {
    if (other.currency != currency) {
      throw ArgumentError('currency mismatch: $currency vs ${other.currency}');
    }
    return Money(cents + other.cents, currency);
  }

  @override
  String toString() {
    final units = (cents ~/ 100).toString();
    final rest = (cents % 100).toString().padLeft(2, '0');
    return '$units.$rest $currency';
  }
}

class Animal {
  String sound() => '...';
  Object? pick() => 'animal';
}

class Dog extends Animal {
  @override
  String sound() => 'woof';

  // A covariant return type: a subtype of the overridden return type.
  @override
  String pick() => 'dog';
}

void main() {
  var a = Money(250, 'EUR');
  var b = Money(250, 'EUR');
  print('a == b: ${a == b}');
  print('identical: ${identical(a, b)}');
  print('same hashCode: ${a.hashCode == b.hashCode}');
  print('set size: ${{a, b}.length}');
  print('sum: ${a + b}');
  try {
    a + Money(1, 'USD');
  } on ArgumentError catch (e) {
    print('error: ${e.message}');
  }

  Animal pet = Dog();
  print('${pet.sound()} ${pet.pick()}');
}
