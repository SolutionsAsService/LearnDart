// A nullable type adds `?` and allows null; a plain type never holds null.
String? lookupNickname(String name) => name == 'Ada' ? 'Countess' : null;

void main() {
  String name = 'Ada';
  String? nickname = lookupNickname('Alan');

  print('name = $name');
  print('nickname = $nickname');
  print('nickname is null: ${nickname == null}');

  nickname = lookupNickname('Ada');
  print('nickname = $nickname');

  // Only members shared with Null are allowed on a nullable value.
  String? missing = lookupNickname('Grace');
  print(missing.toString());
  print(missing.hashCode == null.hashCode);

  // Object? accepts every value, including null; Object does not accept null.
  List<Object?> anything = [1, 'two', null, 4.0];
  for (final item in anything) {
    print('${item.runtimeType}: $item');
  }
}
