// catch (e, s) gives you the StackTrace. The raw text contains file paths,
// so this program prints only the function names, innermost first.
void level3() => throw StateError('deep failure');
void level2() => level3();
void level1() => level2();

List<String> frameNames(StackTrace trace) {
  final names = <String>[];
  for (final line in trace.toString().split('\n')) {
    final match = RegExp(r'^#\d+\s+(\S+)').firstMatch(line);
    if (match != null) names.add(match.group(1)!);
  }
  return names;
}

void main() {
  try {
    level1();
  } catch (e, s) {
    print('caught: $e');
    final names = frameNames(s);
    print('innermost frames: ${names.take(4).toList()}');
  }

  final here = frameNames(StackTrace.current);
  print('StackTrace.current starts in: ${here.first}');
}
