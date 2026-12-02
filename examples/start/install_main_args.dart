// main can take a list of command-line arguments.
// This runner passes none, so the list is empty.
void main(List<String> arguments) {
  print('argument count: ${arguments.length}');
  print('arguments: $arguments');
  print(arguments.isEmpty ? 'no arguments given' : 'first: ${arguments.first}');
}
