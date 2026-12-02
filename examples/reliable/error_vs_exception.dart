// Exceptions describe things that can go wrong at run time and are meant
// to be caught. Errors describe bugs in the program. Catch the first
// kind by type; fix the second kind instead of catching it.
class InsufficientFunds implements Exception {
  InsufficientFunds(this.balance, this.requested);

  final int balance;
  final int requested;

  @override
  String toString() =>
      'InsufficientFunds: balance $balance, requested $requested';
}

int withdraw(int balance, int amount) {
  if (amount <= 0) {
    throw ArgumentError.value(amount, 'amount', 'must be positive');
  }
  if (amount > balance) throw InsufficientFunds(balance, amount);
  return balance - amount;
}

void main() {
  print(withdraw(100, 30));

  try {
    withdraw(100, 500);
  } on InsufficientFunds catch (e) {
    print('expected failure -> ${e.requested - e.balance} short');
  }

  try {
    withdraw(100, -5);
  } on ArgumentError catch (e) {
    print('programmer error -> $e');
  }

  final thrown = <Object>[
    InsufficientFunds(1, 2),
    ArgumentError('x'),
    const FormatException(),
    StateError('s'),
  ];
  for (final t in thrown) {
    final kind = t is Exception ? 'Exception' : (t is Error ? 'Error' : 'other');
    print('${t.runtimeType} is an $kind');
  }

  // Parsing user input: prefer tryParse over catching FormatException.
  print(int.tryParse('42'));
  print(int.tryParse('forty-two'));
  try {
    int.parse('forty-two');
  } on FormatException catch (e) {
    print('parse threw: ${e.message}');
  }
}
