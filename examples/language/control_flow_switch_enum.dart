enum Light { red, yellow, green }

String action(Light l) => switch (l) {
      Light.red => 'stop',
      Light.yellow => 'slow',
      Light.green => 'go',
    };

void main() {
  for (final l in Light.values) {
    print('${l.name}: ${action(l)}');
  }

  var n = 15;
  var label = switch (n) {
    _ when n % 15 == 0 => 'FizzBuzz',
    _ when n % 3 == 0 => 'Fizz',
    _ when n % 5 == 0 => 'Buzz',
    _ => '$n',
  };
  print(label);
}
