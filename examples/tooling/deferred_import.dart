import 'package:learndart_tooling/heavy.dart' deferred as heavy;

Future<void> main() async {
  print('before loadLibrary');
  await heavy.loadLibrary();
  print(heavy.describe());
  // Calling loadLibrary again is fine; the library is loaded once.
  await heavy.loadLibrary();
  print('describe calls so far: ${heavy.loadCount}');
}
