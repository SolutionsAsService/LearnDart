// Top-level function, top-level variable, and main as the entry point.
const greeting = 'Hello';

String shout(String text) => text.toUpperCase();

void main() {
  // A local variable and a call to our own function.
  var who = 'world';
  print('$greeting, $who!');
  print(shout('$greeting, $who!'));
  /* A block comment
     can span lines. */
  print('done'); // a line comment
}
