Function makeAdder(int addBy) {
  return (int i) => addBy + i;
}

void greet(String name, {String greeting = 'Hello'}) =>
    print('$greeting $name!');

typedef Op = int Function(int, int);

int apply(Op op, int a, int b) => op(a, b);

void main() {
  var add2 = makeAdder(2);
  var add4 = makeAdder(4);
  print(add2(3));
  print(add4(3));

  const list = ['apples', 'bananas', 'oranges'];
  var upper = list.map((item) => item.toUpperCase()).toList();
  for (var item in upper) {
    print('$item: ${item.length}');
  }

  void Function(String, {String greeting}) g = greet;
  g('Dash', greeting: 'Howdy');

  print(apply((a, b) => a * b, 6, 7));
  print(apply((a, b) => a - b, 9, 4));

  [1, 2, 3].forEach(print); // tear-off

  int Function(int) counter() {
    var count = 0;
    return (int step) => count += step;
  }

  var c = counter();
  c(1);
  c(1);
  print(c(1));
}
