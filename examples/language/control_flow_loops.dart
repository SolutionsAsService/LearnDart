void main() {
  for (var i = 0; i < 3; i++) {
    print('i = $i');
  }
  for (final fruit in ['apple', 'pear']) {
    print(fruit);
  }

  var n = 3;
  while (n > 0) {
    print('countdown $n');
    n--;
  }
  var tries = 0;
  do {
    tries++;
  } while (tries < 3);
  print('tries = $tries');

  for (var i = 1; i <= 6; i++) {
    if (i == 5) break;
    if (i.isOdd) continue;
    print('even $i');
  }

  outer:
  for (var i = 1; i <= 3; i++) {
    for (var j = 1; j <= 3; j++) {
      if (i == 2 && j == 2) break outer;
      print('i=$i j=$j');
    }
  }

  var callbacks = <void Function()>[];
  for (var i = 0; i < 2; i++) {
    callbacks.add(() => print('captured $i'));
  }
  for (final c in callbacks) {
    c();
  }
}
