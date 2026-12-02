void main() {
  var text = '  Dart is fun  ';
  print('[${text.trim()}]');
  print(text.trim().toUpperCase());
  print(text.contains('is'));
  print(text.trim().startsWith('Dart'));
  print(text.trim().replaceAll('fun', 'typed'));
  print(text.trim().split(' '));
  print('7'.padLeft(3, '0'));
  print('abc'.padRight(5, '.') + '|');
  print('Dart'.substring(1, 3));
  print('Dart'[0]);
  print('ab' * 3);

  var buffer = StringBuffer();
  for (var i = 1; i <= 3; i++) {
    buffer.write('$i,');
  }
  print(buffer.toString());

  var a = 'same';
  var b = 'sa' 'me';
  print(a == b);
}
