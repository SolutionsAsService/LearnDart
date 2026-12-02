// Iterable has no [] operator; call toList() when you need to keep results.
void main() {
  Iterable<int> source = [10, 20, 30, 40];
  print(source.elementAt(2));
  print(source.first);
  print(source.last);

  var log = <String>[];
  final lazy = source.map((n) {
    log.add('mapped $n');
    return n + 1;
  });
  print('before toList: ${log.length} entries');
  lazy.toList();
  print('after toList: ${log.length} entries');
  lazy.toList();
  print('after a second toList: ${log.length} entries');

  log = [];
  final snapshot = source.map((n) {
    log.add('mapped $n');
    return n + 1;
  }).toList();
  print(snapshot[0] + snapshot[3]);
  print(snapshot.length + snapshot.length);
  print('log has ${log.length} entries');

  final names = {'ada': 1, 'alan': 2};
  print(names.keys.toList());
  print(names.values.reduce((a, b) => a + b));
  print(names.entries.map((e) => '${e.key}=${e.value}').join(';'));
}
