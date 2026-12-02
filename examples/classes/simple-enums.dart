enum Color { red, green, blue }

String mood(Color c) {
  // A switch over an enum must cover every value; the compiler checks.
  return switch (c) {
    Color.red => 'warm',
    Color.green => 'calm',
    Color.blue => 'cool',
  };
}

void main() {
  var favorite = Color.blue;
  print(favorite);
  print(favorite.name);
  print(favorite.index);
  print(Color.values);

  for (final c in Color.values) {
    print('${c.index}: ${c.name} is ${mood(c)}');
  }

  // Look a value up by name; byName throws if there is no match.
  print(Color.values.byName('green'));
  try {
    Color.values.byName('purple');
  } on ArgumentError {
    print('purple is not a Color');
  }

  print(Color.red == Color.red);
  print(Color.red.runtimeType);
  var counts = <Color, int>{for (final c in Color.values) c: c.index * 10};
  print(counts);
}
