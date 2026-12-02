void main() {
  int a = 7;
  double b = 2;
  print(a + b); // double
  print(a / 2); // always a double
  print(a ~/ 2); // integer division
  print(a % 3);
  print(-7 % 3); // remainder is never negative with %
  print((-7).remainder(3));

  print(1_000_000);
  print(0xFF);
  print(1.42e5);

  num n = 1;
  n += 2.5;
  print('$n ${n.runtimeType}');

  double z = 1; // int literal becomes a double
  print(z);
}
