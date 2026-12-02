// `late` with an initializer runs it on first read, not at declaration.
int _calls = 0;

String expensiveGreeting() {
  _calls++;
  print('  computing greeting (call $_calls)');
  return 'hello';
}

late String greeting = expensiveGreeting();

class Report {
  late final int total = _sum();
  final List<int> values;
  Report(this.values);

  int _sum() {
    print('  summing');
    return values.fold(0, (a, b) => a + b);
  }
}

void main() {
  print('start of main');
  print('first read: $greeting');
  print('second read: $greeting');

  final report = Report([1, 2, 3]);
  print('report built');
  print('total: ${report.total}');
  print('total again: ${report.total}');
}
