import 'dart:convert';
import 'dart:io';

// `dart pub get` writes .dart_tool/package_config.json, which maps every
// package name to a directory. This program reads it like any other file.
void main() {
  final text = File('.dart_tool/package_config.json').readAsStringSync();
  final config = jsonDecode(text) as Map<String, dynamic>;
  final names = [
    for (final pkg in config['packages'] as List) (pkg as Map)['name'] as String,
  ]..sort();
  print('configVersion: ${config['configVersion']}');
  print('packages: $names');

  final lines = File('pubspec.yaml').readAsLinesSync();
  print('pubspec name line: ${lines.firstWhere((l) => l.startsWith('name:'))}');
}
