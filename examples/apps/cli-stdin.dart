import 'dart:convert';
import 'dart:io';

Future<void> main() async {
  var total = 0;
  var count = 0;
  final bad = <String>[];
  final lines = stdin.transform(utf8.decoder).transform(const LineSplitter());
  await for (final line in lines) {
    final text = line.trim();
    if (text.isEmpty) continue;
    final n = int.tryParse(text);
    if (n == null) {
      bad.add(text);
    } else {
      total += n;
      count++;
    }
  }
  print('numbers read: $count');
  print('sum: $total');
  if (bad.isNotEmpty) {
    stderr.writeln('ignored ${bad.length} line(s): ${bad.join(', ')}');
  }
  print('done');
}
