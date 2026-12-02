// try / on / catch / finally / rethrow, in the order Dart evaluates them.
void risky(String kind) {
  switch (kind) {
    case 'format':
      throw const FormatException('bad input', 'abc', 1);
    case 'state':
      throw StateError('not ready');
    case 'string':
      throw 'a plain string is throwable too';
    default:
      print('  risky($kind): no problem');
  }
}

void attempt(String kind) {
  print('attempt $kind');
  try {
    risky(kind);
  } on FormatException catch (e) {
    print('  FormatException: ${e.message} at offset ${e.offset}');
  } on Exception catch (e) {
    print('  some other Exception: $e');
  } catch (e) {
    print('  something that is not an Exception: $e');
  } finally {
    print('  finally always runs');
  }
}

void relay() {
  try {
    risky('state');
  } catch (e) {
    print('relay saw ${e.runtimeType}, passing it on');
    rethrow;
  }
}

void main() {
  for (final kind in ['none', 'format', 'state', 'string']) {
    attempt(kind);
  }

  try {
    relay();
  } on StateError catch (e) {
    print('main caught the rethrown ${e.runtimeType}: ${e.message}');
  }
}
