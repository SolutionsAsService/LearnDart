// Looking up a map key gives V?, because the key might be absent.
void main() {
  final stock = {'apples': 3, 'pears': 0};

  int? apples = stock['apples'];
  int? plums = stock['plums'];
  print('apples: $apples, plums: $plums');

  // A nullable int cannot be used where int is required, so check first.
  if (plums == null) {
    print('no plums on the list');
  }

  // A value can itself be nullable, which makes a missing key and a
  // stored null look the same when you only read with [].
  final nicknames = <String, String?>{'ada': 'Countess', 'alan': null};
  print(nicknames['alan']);
  print(nicknames['grace']);
  print('alan present: ${nicknames.containsKey('alan')}');
  print('grace present: ${nicknames.containsKey('grace')}');
}
