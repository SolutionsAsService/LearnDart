void main() {
  print(int.parse('42') + 1);
  print(double.parse('1.5') * 2);
  print(int.tryParse('forty'));
  print(int.tryParse('0x1F'));
  print(num.tryParse('3.25'));

  print(3.14159.toStringAsFixed(2));
  print(2.5.round());
  print(3.5.round());
  print((-2.5).round());
  print(2.7.floor());
  print(2.1.ceil());
  print(2.7.truncate());
  print(10.abs() + (-10).abs());
  print(7.clamp(0, 5));

  print(0.1 + 0.2);
  print((0.1 + 0.2 - 0.3).abs() < 1e-9);
  print(0 / 0);
  print((0 / 0).isNaN);
  print(1 / 0);
  print(255.toRadixString(2));
  print((3 << 1) | 1);
}
