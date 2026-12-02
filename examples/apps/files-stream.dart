import 'dart:convert';
import 'dart:io';

Future<void> main() async {
  final dir = await Directory.systemTemp.createTemp('learndart_stream_');
  try {
    final file = File('${dir.path}/numbers.txt');

    // Write through a sink: many small writes, one open file.
    final sink = file.openWrite();
    for (var i = 1; i <= 5; i++) {
      sink.writeln('line $i: ${'*' * i}');
    }
    await sink.close();

    // Read as a stream of byte chunks -> text -> lines.
    final lines = file
        .openRead()
        .transform(utf8.decoder)
        .transform(const LineSplitter());
    var count = 0;
    await for (final line in lines) {
      count++;
      print('${line.length.toString().padLeft(2)} chars | $line');
    }
    print('lines streamed: $count');

    // Count raw bytes without holding the file in memory at once.
    var bytes = 0;
    await for (final chunk in file.openRead()) {
      bytes += chunk.length;
    }
    print('total bytes: $bytes (length on disk: ${await file.length()})');
  } finally {
    await dir.delete(recursive: true);
  }
}
