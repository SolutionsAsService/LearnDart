// Run with: dart run command_args.dart one two
// The recorded run on this site passes no arguments and no -D flags.
const greeting = String.fromEnvironment('GREETING', defaultValue: 'hello');

void main(List<String> args) {
  print('$greeting, got ${args.length} argument(s): $args');

  var assertsOn = false;
  assert(assertsOn = true); // the assignment only runs when asserts are on
  print('asserts enabled: $assertsOn');
}
