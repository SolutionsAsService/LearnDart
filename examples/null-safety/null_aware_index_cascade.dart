// More null-aware syntax: ?[ ], ?.. and ...? in collections.
List<int>? maybeList(bool present) => present ? [7, 8, 9] : null;
StringBuffer? maybeBuffer(bool present) => present ? StringBuffer() : null;
int? maybeInt(bool present) => present ? 5 : null;

void main() {
  List<int>? scores = maybeList(false);
  List<int>? other = maybeList(true);

  print(scores?[0]);
  print(other?[0]);

  StringBuffer? maybe = maybeBuffer(false);
  maybe
    ?..write('never')
    ..write('written');
  final buffer = maybeBuffer(true)!;
  buffer
    ..write('a')
    ..write('b');
  print(buffer);

  var combined = [1, ...?scores, ...?other, 10];
  print(combined);

  int? absent = maybeInt(false);
  int? present = maybeInt(true);
  print([1, ?absent, ?present]); // null-aware elements, Dart 3.8 and later
}
