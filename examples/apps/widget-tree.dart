// A tiny, Flutter-flavoured idea in pure Dart: a UI is an immutable tree of
// small objects, and you describe it by building a new tree.
// This is NOT Flutter code and uses no Flutter package.

abstract class Widget {
  const Widget();
  void describe(StringBuffer out, int depth);

  @override
  String toString() {
    final out = StringBuffer();
    describe(out, 0);
    return out.toString().trimRight();
  }
}

class Text extends Widget {
  final String data;
  const Text(this.data);
  @override
  void describe(StringBuffer out, int depth) =>
      out.writeln('${'  ' * depth}Text("$data")');
}

class Padding extends Widget {
  final int amount;
  final Widget child;
  const Padding({required this.amount, required this.child});
  @override
  void describe(StringBuffer out, int depth) {
    out.writeln('${'  ' * depth}Padding($amount)');
    child.describe(out, depth + 1);
  }
}

class Column extends Widget {
  final List<Widget> children;
  const Column({required this.children});
  @override
  void describe(StringBuffer out, int depth) {
    out.writeln('${'  ' * depth}Column');
    for (final c in children) {
      c.describe(out, depth + 1);
    }
  }
}

Widget greeting(String name, List<String> items) {
  return Padding(
    amount: 8,
    child: Column(children: [
      Text('Hello, $name'),
      for (final item in items) Text('- $item'),
    ]),
  );
}

void main() {
  print(greeting('Ada', ['milk', 'tea']));
  print('---');
  // Nothing is edited in place: a new description replaces the old one.
  print(greeting('Ada', ['milk', 'tea', 'bread']));
}
