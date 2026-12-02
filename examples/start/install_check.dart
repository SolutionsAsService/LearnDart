import 'dart:io' show Platform;

// Prints facts about the running Dart that do not depend on the machine.
void main() {
  final version = Platform.version.split(' ').first;
  final parts = version.split('.');
  print('first part is a number: ${int.tryParse(parts.first) != null}');
  print('three version parts: ${parts.length == 3}');
}
