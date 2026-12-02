// assert checks a condition while developing. Whether it runs depends on
// how the program is started, so the first lines detect that.
bool assertsEnabled() {
  var enabled = false;
  assert(enabled = true); // the assignment only runs when asserts are on
  return enabled;
}

double ratio(int part, int whole) {
  assert(whole != 0, 'whole must not be zero');
  return part / whole;
}

void main() {
  final on = assertsEnabled();
  print('assertions enabled: $on');

  try {
    print('ratio: ${ratio(1, 4)}');
    print('ratio: ${ratio(1, 0)}');
  } on AssertionError catch (e) {
    print('AssertionError message: ${e.message}');
  }
}
