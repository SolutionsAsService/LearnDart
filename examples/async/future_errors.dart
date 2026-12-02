// Errors travel through futures. await rethrows them where you can use
// try/catch/finally; then/catchError/whenComplete is the callback form.
Future<int> parsePort(String text) async {
  final port = int.tryParse(text);
  if (port == null) throw FormatException('not a number', text);
  if (port < 1 || port > 65535) throw RangeError.range(port, 1, 65535, 'port');
  return port;
}

void main() async {
  for (final input in ['8080', 'http', '70000']) {
    try {
      print('ok: ${await parsePort(input)}');
    } on FormatException catch (e) {
      print('FormatException: ${e.message} (${e.source})');
    } on RangeError catch (e) {
      print(e);
    } finally {
      print('  checked "$input"');
    }
  }

  // The callback form of the same idea.
  final result = await parsePort('x')
      .then((p) => 'port $p')
      .catchError((Object e) => 'recovered from ${e.runtimeType}')
      .whenComplete(() => print('whenComplete ran'));
  print(result);
}
