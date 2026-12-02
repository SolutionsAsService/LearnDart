import 'dart:io';

// `dart run stdin_lines.dart < names.txt` feeds a file to stdin.
void main() {
  var count = 0;
  String? line;
  while ((line = stdin.readLineSync()) != null) {
    count++;
    print('$count: ${line!.toUpperCase()}');
  }
  print('read $count line(s)');
}
