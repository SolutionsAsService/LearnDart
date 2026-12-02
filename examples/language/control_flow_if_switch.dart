String describe(int n) {
  if (n < 0) {
    return 'negative';
  } else if (n == 0) {
    return 'zero';
  } else {
    return 'positive';
  }
}

String command(String c) {
  switch (c) {
    case 'open':
      return 'opening';
    case 'close' || 'shut':
      return 'closing';
    default:
      return 'unknown';
  }
}

String grade(int score) => switch (score) {
      >= 90 => 'A',
      >= 80 => 'B',
      >= 70 => 'C',
      _ => 'F',
    };

void main() {
  print([describe(-1), describe(0), describe(5)]);
  print([command('open'), command('shut'), command('x')]);
  print([grade(95), grade(85), grade(72), grade(10)]);

  var pair = [3, 4];
  if (pair case [int x, int y]) {
    print('point $x,$y');
  }
  var n = 3;
  print(n.isOdd ? 'odd' : 'even');
}
