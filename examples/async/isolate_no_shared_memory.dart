import 'dart:isolate';

// Each isolate has its own memory. A message is copied (or transferred),
// so changing it in the worker never changes the original.
int counter = 0;

void main() async {
  final names = ['ada', 'grace'];

  final copy = await Isolate.run(() {
    names.add('linus'); // changes the worker's copy
    counter++; // changes the worker's own global
    return names;
  });

  print('worker returned: $copy');
  print('main names: $names');
  print('main counter: $counter');
  print('same object? ${identical(copy, names)}');
}
