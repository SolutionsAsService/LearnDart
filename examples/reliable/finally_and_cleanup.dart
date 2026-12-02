// finally is for cleanup that must happen on every path: normal return,
// early return and thrown exception alike.
final log = <String>[];

class Resource {
  Resource(this.name) {
    log.add('open $name');
  }

  final String name;

  void close() => log.add('close $name');
}

int work(int input) {
  final r = Resource('r$input');
  try {
    if (input == 0) throw ArgumentError('zero is not allowed');
    if (input == 1) return 100; // early return, finally still runs
    return input * 2;
  } finally {
    r.close();
  }
}

void main() {
  for (final input in [2, 1, 0]) {
    try {
      log.add('result ${work(input)}');
    } on ArgumentError catch (e) {
      log.add('caught ${e.message}');
    }
  }
  log.forEach(print);
}
