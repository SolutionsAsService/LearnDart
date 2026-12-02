extension NumberParsing on String {
  int parseInt() => int.parse(this);
  double parseDouble() => double.parse(this);
}

// An unnamed extension is visible only in this library.
extension on String {
  bool get isBlank => trim().isEmpty;
}

extension MyFancyList<T> on List<T> {
  int get doubleLength => length * 2;
  List<T> operator -() => reversed.toList();
  List<List<T>> split(int at) => [sublist(0, at), sublist(at)];
}

extension IntTimes on int {
  Iterable<int> get range => Iterable<int>.generate(this);
  String repeat(String s) => s * this;
}

void main() {
  print('42'.parseInt() + 1);
  print('2.5'.parseDouble() * 2);
  print('   '.isBlank);
  print('x'.isBlank);

  var list = [1, 2, 3, 4, 5];
  print(list.doubleLength);
  print(-list);
  print(list.split(2));
  print(['a', 'b'].doubleLength);

  print(3.range.toList());
  print(3.repeat('ab'));

  // Applying an extension explicitly, as if it were a wrapper.
  print(NumberParsing('7').parseInt());
}
