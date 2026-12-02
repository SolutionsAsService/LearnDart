// Class modifiers need a language version of at least 3.0.
// Inside one library, the restrictions apply only to OTHER libraries,
// so this single file shows what each modifier still allows.

abstract class Vehicle {
  void moveForward(int meters);
}

abstract interface class Engine {
  int get horsepower;
}

base class Machine {
  final String id;
  Machine(this.id);
}

final class Robot extends Machine {
  Robot(super.id);
}

sealed class Light {}

class Red extends Light {}

class Green extends Light {}

class Car implements Vehicle, Engine {
  int travelled = 0;

  @override
  int get horsepower => 90;

  @override
  void moveForward(int meters) => travelled += meters;
}

String action(Light light) => switch (light) {
  Red() => 'stop',
  Green() => 'go',
};

void main() {
  var car = Car();
  car.moveForward(30);
  car.moveForward(12);
  print('travelled ${car.travelled} m with ${car.horsepower} hp');

  print(Robot('r2').id);
  print(action(Red()));
  print(action(Green()));

  // Vehicle() would be an error: abstract classes cannot be constructed.
  Vehicle v = car;
  print('v is Engine too: ${v is Engine}');
}
