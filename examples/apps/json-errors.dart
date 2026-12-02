import 'dart:convert';

Object? tryDecode(String label, String source) {
  try {
    final value = jsonDecode(source);
    print('$label: ok -> $value');
    return value;
  } on FormatException catch (e) {
    print('$label: FormatException (${e.message})');
    return null;
  }
}

void main() {
  tryDecode('valid', '{"a": [1, 2]}');
  tryDecode('single quotes', "{'a': 1}");
  tryDecode('trailing comma', '[1, 2,]');
  tryDecode('empty', '');
  tryDecode('bare word', 'hello');

  // Values JSON cannot hold.
  try {
    jsonEncode({'when': DateTime.utc(2024, 1, 2)});
  } on JsonUnsupportedObjectError {
    print('DateTime: JsonUnsupportedObjectError');
  }
  // Fix: give the encoder a way to convert unknown objects.
  print(jsonEncode({'when': DateTime.utc(2024, 1, 2)},
      toEncodable: (o) => o is DateTime ? o.toIso8601String() : o));

  // Map keys must be strings.
  try {
    jsonEncode({1: 'one'});
  } on JsonUnsupportedObjectError {
    print('int key: JsonUnsupportedObjectError');
  }
}
