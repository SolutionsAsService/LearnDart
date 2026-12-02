// Pure Dart sketch of "UI is a function of state". Not Flutter code.

class Counter {
  final int value;
  final bool dark;
  const Counter(this.value, {this.dark = false});

  Counter copyWith({int? value, bool? dark}) =>
      Counter(value ?? this.value, dark: dark ?? this.dark);
}

// A node is (type, props, children), built fresh from the state each time.
class Node {
  final String type;
  final String? text;
  final List<Node> children;
  const Node(this.type, {this.text, this.children = const []});

  String show([int depth = 0]) {
    final label = text == null ? type : '$type "$text"';
    final lines = [
      '${'  ' * depth}$label',
      for (final c in children) c.show(depth + 1),
    ];
    return lines.join('\n');
  }
}

Node build(Counter s) => Node('Screen', children: [
      Node('Label', text: 'Count: ${s.value}'),
      Node('Theme', text: s.dark ? 'dark' : 'light'),
      if (s.value >= 3) const Node('Banner', text: 'three or more!'),
    ]);

// Report which lines differ between two descriptions.
List<String> changes(Node a, Node b) {
  final x = a.show().split('\n'), y = b.show().split('\n');
  final out = <String>[];
  for (var i = 0; i < (x.length > y.length ? x.length : y.length); i++) {
    final l = i < x.length ? x[i] : '(none)';
    final r = i < y.length ? y[i] : '(none)';
    if (l != r) out.add('line ${i + 1}: ${l.trim()} => ${r.trim()}');
  }
  return out;
}

void main() {
  var state = const Counter(1);
  var tree = build(state);
  print(tree.show());

  for (final step in [
    (Counter s) => s.copyWith(value: s.value + 1),
    (Counter s) => s.copyWith(value: s.value + 1),
    (Counter s) => s.copyWith(dark: true),
  ]) {
    final next = step(state);
    final nextTree = build(next);
    print('--- state changed: value ${state.value} -> ${next.value}, '
        'dark ${state.dark} -> ${next.dark}');
    for (final c in changes(tree, nextTree)) {
      print(c);
    }
    state = next;
    tree = nextTree;
  }
}
