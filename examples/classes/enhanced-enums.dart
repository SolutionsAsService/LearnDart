enum Vehicle implements Comparable<Vehicle> {
  car(tires: 4, passengers: 5, carbonPerKilometer: 400),
  bus(tires: 6, passengers: 50, carbonPerKilometer: 800),
  bicycle(tires: 2, passengers: 1, carbonPerKilometer: 0);

  const Vehicle({
    required this.tires,
    required this.passengers,
    required this.carbonPerKilometer,
  });

  final int tires;
  final int passengers;
  final int carbonPerKilometer;

  int get carbonFootprint => (carbonPerKilometer / passengers).round();

  bool get isTwoWheeled => this == Vehicle.bicycle;

  @override
  int compareTo(Vehicle other) => carbonFootprint - other.carbonFootprint;
}

enum Status {
  active('A'),
  suspended('S'),
  closed('C');

  const Status(this.code);
  final String code;

  // A static lookup built on values.
  static Status fromCode(String code) =>
      values.firstWhere((s) => s.code == code);
}

void main() {
  for (final v in Vehicle.values) {
    print('${v.name}: ${v.carbonFootprint} g/km per passenger, '
        'two wheels: ${v.isTwoWheeled}');
  }
  var sorted = [...Vehicle.values]..sort();
  print(sorted.map((v) => v.name).join(' < '));

  print(Status.fromCode('S'));
  print(Status.closed.code);
}
