import 'dart:convert';

void main() {
  const text = '''
{
  "name": "Ada",
  "age": 36,
  "score": 9.5,
  "active": true,
  "nickname": null,
  "tags": ["math", "engines"],
  "address": {"city": "London"}
}''';

  final data = jsonDecode(text);
  print('top-level is a Map: ${data is Map<String, dynamic>}');
  final map = data as Map<String, dynamic>;
  String kind(Object? v) => switch (v) {
        null => 'null',
        String() => 'String',
        int() => 'int',
        double() => 'double',
        bool() => 'bool',
        List() => 'List',
        Map() => 'Map',
        _ => 'other',
      };
  for (final key in map.keys) {
    print('$key -> ${kind(map[key])}');
  }

  final tags = (map['tags'] as List).cast<String>();
  print('first tag: ${tags.first}');
  print('city: ${(map['address'] as Map)['city']}');

  // Encode back; maps keep insertion order.
  print(jsonEncode({'b': 1, 'a': [true, null, 2.5], 'c': 'say "hi"'}));

  const pretty = JsonEncoder.withIndent('  ');
  print(pretty.convert({'name': 'Ada', 'tags': ['x', 'y']}));

  // A reviver sees every value as it is parsed.
  final doubled = jsonDecode('{"a": 1, "b": [2, 3]}', reviver: (key, value) {
    return value is int ? value * 2 : value;
  });
  print(doubled);
}
