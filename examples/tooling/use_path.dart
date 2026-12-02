import 'package:path/path.dart' as p;

void main() {
  // posix is a fixed style, so the output does not depend on the machine.
  final style = p.posix;
  print(style.join('lib', 'src', 'shapes.dart'));
  print(style.basename('lib/src/shapes.dart'));
  print(style.extension('lib/src/shapes.dart'));
  print(style.dirname('lib/src/shapes.dart'));
  print(style.split('a/b/c.txt'));
  print(style.normalize('a/./b/../c'));
}
