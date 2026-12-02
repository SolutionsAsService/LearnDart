// A mixin can require members that the using class must provide.
mixin NameIdentity {
  String get name; // abstract: the class supplies it

  @override
  int get hashCode => name.hashCode;

  @override
  bool operator ==(Object other) => other is NameIdentity && name == other.name;
}

class User with NameIdentity {
  @override
  final String name;
  User(this.name);
}

// `on` restricts the mixin to subclasses of Animal and lets it call super.
class Animal {
  String describe() => 'an animal';
}

mixin Loud on Animal {
  @override
  String describe() => '${super.describe()}, loudly';
}

class Dog extends Animal with Loud {}

// A mixin class works as a class and as a mixin.
mixin class Logger {
  final List<String> lines = [];
  void log(String message) => lines.add(message);
}

class Service with Logger {
  void run() {
    log('started');
    log('finished');
  }
}

class Plain extends Logger {}

void main() {
  print(User('ada') == User('ada'));
  print({User('ada'), User('ada'), User('bob')}.length);

  print(Dog().describe());

  var s = Service()..run();
  print(s.lines);
  var p = Plain()..log('direct');
  print(p.lines);
}
