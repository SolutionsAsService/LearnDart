void main() {
  var single = 'single quotes';
  var double_ = "it's easy with double quotes";
  var escaped = 'It\'s escaped';
  print('$single | $double_ | $escaped');

  var s = 'interpolation';
  print('Dart has $s; upper: ${s.toUpperCase()}; length: ${s.length}');

  print('adjacent ' 'literals ' 'join');
  print('plus ' + 'works ' + 'too');

  var multi = '''
line one
line two''';
  print(multi);
  print(r'raw: \n \t $s');
  print('heart: ♥, grin: \u{1f606}');
}
