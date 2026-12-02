void main() {
  var name = 'Bob'; // inferred String
  String nickname = 'Bobby';
  int age = 30;
  double height = 1.8;
  bool admin = false;
  num either = 1;
  either += 2.5;

  print('$name / $nickname / $age / $height / $admin / $either');
  print([name.runtimeType, age.runtimeType, height.runtimeType, either.runtimeType]);

  name = 'Alice'; // a var can be reassigned, to the same type
  print(name);
}
