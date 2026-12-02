// Collection literals can include if, for and spread elements.
bool isLoggedIn() => true;

void main() {
  final base = [1, 2, 3];
  final extra = [10, 20];

  print([0, ...base, ...extra, 99]);

  final loggedIn = isLoggedIn();
  final menu = [
    'Home',
    if (loggedIn) 'Profile' else 'Sign in',
    if (loggedIn) ...['Settings', 'Help'],
  ];
  print(menu);

  final squares = [for (var n in base) n * n];
  print(squares);

  final evens = [
    for (var n = 1; n <= 8; n++)
      if (n.isEven) n,
  ];
  print(evens);

  final pairs = {
    for (final n in base) 'n$n': n * 2,
  };
  print(pairs);

  final letters = {for (final w in ['apple', 'avocado', 'banana']) w[0]};
  print(letters);

  final merged = {...pairs, 'n9': 18};
  print(merged);
}
