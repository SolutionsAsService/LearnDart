mixin Musical {
  bool canPlayPiano = false;
  bool canConduct = false;

  void entertainMe() {
    if (canPlayPiano) {
      print('Playing piano');
    } else if (canConduct) {
      print('Waving hands');
    } else {
      print('Humming to self');
    }
  }
}

mixin Aggressive {
  String shout() => 'HEY';
}

class Person {
  String name;
  Person(this.name);
}

class Maestro extends Person with Musical, Aggressive {
  Maestro(super.name) {
    canConduct = true;
  }
}

// With the same method in two mixins, the LAST one listed wins.
mixin A {
  String who() => 'A';
}

mixin B {
  String who() => 'B';
}

class AB with A, B {}

class BA with B, A {}

void main() {
  var m = Maestro('Ada');
  print('${m.name} says ${m.shout()}');
  m.entertainMe();
  m.canPlayPiano = true;
  m.entertainMe();

  print('with A, B: ${AB().who()}');
  print('with B, A: ${BA().who()}');
  Object o = m;
  print('Maestro is Musical: ${o is Musical}');
  print('Maestro is Person: ${o is Person}');
}
