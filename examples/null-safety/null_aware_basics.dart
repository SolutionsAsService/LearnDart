// The three everyday null-aware operators: ?. and ?? and ??=.
class Profile {
  Profile(this.city);
  final String? city;
}

Profile? find(String user) => user == 'ada' ? Profile('Oslo') : null;

void main() {
  Profile? none = find('nobody');
  Profile? some = find('ada');

  // ?. stops and gives null when the receiver is null.
  print(none?.city);
  print(some?.city);
  print(some?.city?.length);

  // ?? supplies a fallback when the left side is null.
  String label = none?.city ?? 'unknown city';
  print(label);

  // ??= assigns only when the variable is currently null.
  fill(null);
  fill('given');
}

void fill(String? value) {
  value ??= 'default';
  print(value);
}
