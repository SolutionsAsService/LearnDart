sealed class Result<T> {
  const Result();
}

final class Success<T> extends Result<T> {
  final T value;
  const Success(this.value);
}

final class Failure<T> extends Result<T> {
  final String message;
  const Failure(this.message);
}

Result<int> parsePositive(String input) {
  final n = int.tryParse(input);
  if (n == null) return Failure('"$input" is not a number');
  if (n <= 0) return Failure('$n is not positive');
  return Success(n);
}

String show(Result<int> r) => switch (r) {
  Success(:var value) => 'ok: $value',
  Failure(:var message) => 'error: $message',
};

enum Light { red, yellow, green }

void main() {
  for (final text in ['12', 'abc', '-4']) {
    print('$text -> ${show(parsePositive(text))}');
  }

  // Patterns also work with if-case.
  if (parsePositive('7') case Success(:var value)) {
    print('doubled: ${value * 2}');
  }

  // Combine enums and sealed types in one switch with a record.
  var pair = (Light.red, parsePositive('3'));
  var text = switch (pair) {
    (Light.red, Success()) => 'stopped, input fine',
    (Light.red, Failure()) => 'stopped, input bad',
    (_, Success()) => 'moving, input fine',
    (_, Failure()) => 'moving, input bad',
  };
  print(text);
}
