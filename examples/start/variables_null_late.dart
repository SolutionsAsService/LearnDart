late String description; // assigned after declaration

late final String expensive = _compute(); // runs on first use

String _compute() {
  print('computing...');
  return 'result';
}

void main() {
  int? lineCount; // nullable: starts as null
  print('lineCount = $lineCount');
  lineCount = 4;
  print('lineCount = $lineCount');

  int total;
  if (lineCount > 3) {
    total = 10;
  } else {
    total = 0;
  }
  print('total = $total');

  description = 'Feijoada!';
  print(description);

  print('before use');
  print(expensive);
  print(expensive);
}
