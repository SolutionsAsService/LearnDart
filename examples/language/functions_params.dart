int add(int a, int b) {
  return a + b;
}

int twice(int x) => x * 2;

void enableFlags({bool bold = false, bool hidden = false}) {
  print('bold=$bold hidden=$hidden');
}

String say(String from, String msg, [String? device]) {
  var result = '$from says $msg';
  if (device != null) {
    result = '$result with a $device';
  }
  return result;
}

String intro({required String name, int? age}) =>
    age == null ? 'I am $name' : 'I am $name, $age';

void main() {
  print(add(2, 3));
  print(twice(add(1, 1)));
  enableFlags();
  enableFlags(bold: true);
  print(say('Bob', 'Howdy'));
  print(say('Bob', 'Howdy', 'smoke signal'));
  print(intro(name: 'Ada'));
  print(intro(age: 36, name: 'Ada'));
}
