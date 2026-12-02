import 'package:learndart_tooling/platform.dart';

// platform.dart is a conditional export: the compiler picks one of three
// files (stub, native or web) based on which core libraries are available.
// The call below is the same on every target; the answer is not.
void main() {
  final name = platformName();
  print(name);
  print('starts with "native": ${name.startsWith('native')}');
}
