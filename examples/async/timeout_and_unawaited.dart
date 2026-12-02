import 'dart:async';

// timeout() fails a future that is still pending after the given time.
// The Completer is never completed, so the timeout always wins.
// unawaited() marks a future you deliberately do not wait for.
void main() async {
  final never = Completer<int>();
  try {
    await never.future.timeout(const Duration(milliseconds: 20));
  } on TimeoutException {
    print('timed out as expected');
  }

  final fallback = await never.future.timeout(
    const Duration(milliseconds: 20),
    onTimeout: () => -1,
  );
  print('fallback value: $fallback');

  final log = <String>[];
  unawaited(Future(() => log.add('background work')));
  log.add('main continues');
  print(log);
  await Future<void>.delayed(const Duration(milliseconds: 20));
  print(log);
}
