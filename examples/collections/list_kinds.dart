// Growable, fixed-length and unmodifiable lists behave differently.
void main() {
  final growable = [1, 2, 3];
  growable.add(4);
  print(growable);

  final fixed = List<int>.filled(3, 0);
  fixed[0] = 9;
  print(fixed);
  try {
    fixed.add(1);
  } on UnsupportedError catch (e) {
    print('fixed-length: ${e.runtimeType}');
  }

  final frozen = List<int>.unmodifiable([1, 2, 3]);
  try {
    frozen[0] = 5;
  } on UnsupportedError catch (e) {
    print('unmodifiable: ${e.runtimeType}');
  }

  const constant = [1, 2, 3];
  try {
    constant.add(4);
  } on UnsupportedError catch (e) {
    print('const: ${e.runtimeType}');
  }

  // Changing a list while looping over it breaks the loop.
  final items = [1, 2, 3];
  try {
    for (final n in items) {
      if (n == 1) items.add(99);
    }
  } on ConcurrentModificationError {
    print('modified during iteration');
  }
}
