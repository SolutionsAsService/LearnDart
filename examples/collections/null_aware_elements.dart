// ...? skips a null collection; ?element skips a null element (Dart 3.8+).
List<String>? optionalFlags(bool present) =>
    present ? ['--verbose', '--color'] : null;
String? optionalName(bool present) => present ? 'report.txt' : null;

void main() {
  final withFlags = optionalFlags(true);
  final withoutFlags = optionalFlags(false);

  print(['dart', 'run', ...?withFlags]);
  print(['dart', 'run', ...?withoutFlags]);

  final name = optionalName(true);
  final nothing = optionalName(false);
  print(['out', ?name, ?nothing]);
  print(['out', name, nothing]);

  final env = {'HOME': '/home/a', 'USER': ?optionalName(false)};
  print(env);
  final key = optionalName(false);
  print({?key: 1, 'x': ?optionalName(true)});
}
