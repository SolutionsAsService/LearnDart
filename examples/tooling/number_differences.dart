// Numbers are the best-documented place where a Dart program can print
// different text depending on the compile target.
void main() {
  const web = bool.fromEnvironment('dart.library.js_interop');
  print('dart:js_interop available: $web');

  print(2.0); // a double with no fraction
  print(10 / 2);
  print(identical(1.0, 1));
  // int.parse keeps the value out of a literal the web compiler would reject.
  print(int.parse('9007199254740993') + 1);
}
