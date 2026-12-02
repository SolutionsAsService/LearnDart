import 'package:learndart_tooling/geometry.dart';

void main() {
  final shapes = <Shape>[Circle(1), Square(2)];
  for (final s in shapes) {
    print(s.label);
  }
  // Square.secretNote is public; it reads a private constant from inside
  // its own library, which is allowed.
  print((shapes[1] as Square).secretNote);
}
