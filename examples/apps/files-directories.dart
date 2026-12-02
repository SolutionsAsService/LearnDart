import 'dart:io';

Future<void> main() async {
  final root = await Directory.systemTemp.createTemp('learndart_dirs_');
  try {
    final sep = Platform.pathSeparator;
    await Directory('${root.path}${sep}docs${sep}old').create(recursive: true);
    await File('${root.path}${sep}a.txt').writeAsString('a');
    await File('${root.path}${sep}b.txt').writeAsString('bb');
    await File('${root.path}${sep}docs${sep}c.md').writeAsString('ccc');
    await File('${root.path}${sep}docs${sep}old${sep}d.md').writeAsString('dddd');

    final found = <String>[];
    await for (final e in root.list(recursive: true)) {
      var rel = e.path.substring(root.path.length + 1).replaceAll(sep, '/');
      if (e is Directory) {
        rel = '$rel/';
      } else if (e is File) {
        rel = '$rel (${await e.length()} bytes)';
      }
      found.add(rel);
    }
    found.sort();
    found.forEach(print);

    final md = [
      for (final e in root.listSync(recursive: true))
        if (e is File && e.path.endsWith('.md')) e.uri.pathSegments.last,
    ]..sort();
    print('markdown files: $md');

    await Directory('${root.path}${sep}docs').delete(recursive: true);
    print('docs exists: ${await Directory('${root.path}${sep}docs').exists()}');
  } finally {
    await root.delete(recursive: true);
  }
  print('root removed: ${!await root.exists()}');
}
