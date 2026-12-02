// A late variable that is read before it has a value throws an error.
class Connection {
  late String address;
  late final String id;
}

void main() {
  final c = Connection();

  try {
    print(c.address);
  } on Error catch (e) {
    print('read too early:');
    print(e);
  }

  c.address = 'localhost';
  c.address = 'example.test'; // a late non-final variable can change
  print(c.address);

  c.id = 'abc';
  try {
    c.id = 'def'; // a late final variable can be set once
  } on Error catch (e) {
    print(e);
  }
  print(c.id);
}
