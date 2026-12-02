import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

Future<void> main() async {
  final dir = await Directory.systemTemp.createTemp('learndart_bytes_');
  try {
    final file = File('${dir.path}/data.bin');

    final text = 'héllo €';
    final encoded = utf8.encode(text);
    print('text: $text');
    print('characters: ${text.length}, utf-8 bytes: ${encoded.length}');
    print('bytes: $encoded');

    await file.writeAsBytes(encoded);
    final back = await file.readAsBytes();
    print('read back ${back.length} bytes: ${utf8.decode(back)}');

    // Bytes that are not text at all.
    final raw = Uint8List.fromList([0, 255, 128, 7]);
    await file.writeAsBytes(raw);
    final read = await file.readAsBytes();
    print('raw: $read');
    try {
      utf8.decode(read);
    } on FormatException {
      print('those bytes are not valid UTF-8');
    }

    // A missing file raises a FileSystemException.
    try {
      await File('${dir.path}/missing.txt').readAsString();
    } on PathNotFoundException {
      print('missing.txt: PathNotFoundException');
    } on FileSystemException {
      print('missing.txt: FileSystemException');
    }
  } finally {
    await dir.delete(recursive: true);
  }
}
