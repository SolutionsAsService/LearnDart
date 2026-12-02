// `!` tells Dart "this is not null"; if you are wrong, it throws.
String? findUser(int id) => id == 1 ? 'ada' : null;

void main() {
  String found = findUser(1)!;
  print('found ${found.toUpperCase()}');

  try {
    String missing = findUser(2)!;
    print(missing);
  } on TypeError catch (e) {
    print('caught a TypeError');
    print(e);
  }

  // Often a check reads better than `!`.
  final user = findUser(2);
  print(user == null ? 'user 2 not found' : user.toUpperCase());
}
