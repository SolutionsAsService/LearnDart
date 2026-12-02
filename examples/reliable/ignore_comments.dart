// ignore_for_file: unused_local_variable

// Ignore comments silence one diagnostic on purpose. The file-level
// comment above covers this whole file; the line-level comments below
// cover a single line. Each one should say why, in a nearby comment.
int classify(int n) {
  if (n < 0) return -1;
  return n == 0 ? 0 : 1;
  // ignore: dead_code
  print('never printed');
}

void main() {
  final scratch = 'kept for illustration, never read';
  print(classify(-5));
  print(classify(0));
  print(classify(9));
}
