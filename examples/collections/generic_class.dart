// A generic class works with many types and keeps each one checked.
class Box<T> {
  Box(this.value);
  T value;

  Box<R> map<R>(R Function(T) f) => Box<R>(f(value));

  @override
  String toString() => 'Box<$T>($value)';
}

class Stack<E> {
  final List<E> _items = [];
  void push(E item) => _items.add(item);
  E pop() => _items.removeLast();
  bool get isEmpty => _items.isEmpty;
  int get length => _items.length;
}

void main() {
  final a = Box(42);
  final b = Box('text');
  final c = a.map((n) => n.toString().length);
  print('$a $b $c');

  final stack = Stack<String>();
  stack.push('one');
  stack.push('two');
  print(stack.pop());
  print('${stack.length} left, empty: ${stack.isEmpty}');
}
