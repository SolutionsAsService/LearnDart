void main() {
  var heart = '♥';
  var grin = '\u{1f606}';
  print('heart: length ${heart.length}, code units ${heart.codeUnits}');
  print('grin: length ${grin.length}, code units ${grin.codeUnits}');
  print('grin runes: ${grin.runes.map((r) => r.toRadixString(16)).toList()}');

  var word = 'café';
  print('${word.length} ${word.codeUnits}');
}
