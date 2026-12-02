import 'dart:io';

// Returns an exit code, the way a real tool reports success or failure.
int run(List<String> args) {
  var shout = false;
  var times = 1;
  final names = <String>[];
  for (var i = 0; i < args.length; i++) {
    final a = args[i];
    if (a == '--shout' || a == '-s') {
      shout = true;
    } else if (a == '--times') {
      if (i + 1 >= args.length) {
        stdout.writeln('error: --times needs a value');
        return 64;
      }
      final n = int.tryParse(args[++i]);
      if (n == null || n < 1) {
        stdout.writeln('error: --times must be a positive integer');
        return 64;
      }
      times = n;
    } else if (a.startsWith('-')) {
      stdout.writeln('error: unknown option $a');
      return 64;
    } else {
      names.add(a);
    }
  }
  if (names.isEmpty) names.add('world');
  for (final name in names) {
    for (var t = 0; t < times; t++) {
      final line = 'Hello, $name!';
      stdout.writeln(shout ? line.toUpperCase() : line);
    }
  }
  return 0;
}

void main(List<String> arguments) {
  print('real arguments received: ${arguments.length}');
  // A real program would pass `arguments`; here we feed fixed lists.
  final cases = <List<String>>[
    [],
    ['Ada', 'Grace'],
    ['--shout', '--times', '2', 'Dart'],
    ['--times'],
    ['--times', 'zero'],
    ['--color'],
  ];
  for (final c in cases) {
    final code = run(c);
    print('args=$c -> exit code $code');
  }
}
