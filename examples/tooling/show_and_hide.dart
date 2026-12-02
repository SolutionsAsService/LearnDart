import 'package:learndart_tooling/greeting_en.dart' show greet;
import 'package:learndart_tooling/greeting_fr.dart' hide greet;

void main() {
  // greet came from the English library (the only one imported with it).
  print(greet('Grace'));
  // farewell came from the French library (hide removed only its greet).
  print(farewell('Grace'));
}
