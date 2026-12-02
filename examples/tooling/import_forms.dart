import 'dart:math' as math;
import 'dart:convert' show jsonEncode;

import 'package:learndart_tooling/greeting_en.dart';
import 'package:learndart_tooling/greeting_fr.dart' as fr;

void main() {
  // Without a prefix, greet is the English one.
  print(greet('Ada'));
  // The prefix picks the French library; both define greet.
  print(fr.greet('Ada'));

  // `show` limited jsonEncode from dart:convert; `as math` names dart:math.
  print(jsonEncode({'max': math.max(3, 9)}));

  // farewell comes from greeting_en.dart (imported with no prefix).
  print(farewell('Ada'));
}
