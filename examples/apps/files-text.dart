import 'dart:io';

Future<void> main() async {
  final dir = await Directory.systemTemp.createTemp('learndart_text_');
  try {
    final file = File('${dir.path}${Platform.pathSeparator}notes.txt');
    print('exists before write: ${await file.exists()}');

    await file.writeAsString('first line\nsecond line\n');
    print('exists after write: ${await file.exists()}');

    await file.writeAsString('third line\n', mode: FileMode.append);

    final text = await file.readAsString();
    print('characters: ${text.length}');

    final lines = await file.readAsLines();
    print('lines: ${lines.length}');
    for (var i = 0; i < lines.length; i++) {
      print('  ${i + 1}: ${lines[i]}');
    }

    await file.writeAsString('overwritten\n');
    print('after overwrite: ${(await file.readAsLines()).join('|')}');

    await file.delete();
    print('exists after delete: ${await file.exists()}');
  } finally {
    await dir.delete(recursive: true);
  }
  print('cleaned up: ${!await dir.exists()}');
}
