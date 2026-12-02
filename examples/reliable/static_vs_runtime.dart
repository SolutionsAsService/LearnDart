import 'dart:convert';

// Some mistakes the analyzer reports before the program runs. Others only
// fail at run time unless you turn on stricter modes such as strict-casts.
// This file is written so the analyzer is quiet; the failing call is in
// a try block and its cast is explicit.
void printAll(List<String> lines) {
  for (final line in lines) {
    print('line: $line');
  }
}

void main() {
  // jsonDecode returns dynamic, so the analyzer accepts passing it on.
  // An explicit cast says "I know what this is" and checks it right here.
  final good = jsonDecode('["a", "b"]') as List<dynamic>;
  printAll(good.cast<String>());

  final wrong = jsonDecode('[1, 2]') as List<dynamic>;
  try {
    printAll(wrong.cast<String>());
  } on TypeError catch (e) {
    print('run-time cast failed: $e');
  }

  // With a typed variable the mistake never gets this far.
  final typed = <String>['x'];
  printAll(typed);
}
