---
title: "Exceptions"
summary: "Throw, catch, rethrow and clean up after exceptions, and tell Exception from Error so you know what to catch and what to fix."
level: "beginner"
minutes: 13
order: 1
sources: [{"title":"Error handling","url":"https://dart.dev/language/error-handling"},{"title":"Exception class (dart:core)","url":"https://api.dart.dev/stable/dart-core/Exception-class.html"},{"title":"Error class (dart:core)","url":"https://api.dart.dev/stable/dart-core/Error-class.html"},{"title":"Futures and error handling","url":"https://dart.dev/libraries/async/futures-error-handling"}]
see_also: ["assertions-and-debugging", "futures-and-async-await", "analyzer-and-lints"]
terms: ["exception", "throw", "catch", "on clause", "finally", "rethrow", "Error"]
---

Something unexpected happens while a program runs: a string is not a number, a list index is out of range, a file is missing. Dart signals these situations with **exceptions**. An exception interrupts normal execution and travels up the chain of calls until some code handles it. If nothing does, the Dart documentation says the isolate that raised it is suspended and typically the isolate and its program are terminated.

## Throwing

You raise an exception with `throw`:

```dart
throw FormatException('Expected at least 1 section');
```

Dart's exceptions are all unchecked, in the words of the documentation: methods do not declare which exceptions they might throw, and you are never forced to catch any. Dart can throw any non-null object, not just `Exception` and `Error` objects. The documentation adds that production-quality code usually throws types that implement `Error` or `Exception`. Since `throw` is an expression, you can use it in a `=>` function body or anywhere else an expression is allowed.

## Catching: on, catch and finally

A `try` block runs code that might throw. Handlers follow it:

- `on Type` handles only that type, without giving you the object.
- `catch (e)` handles anything and gives you the thrown object. A second parameter, `catch (e, s)`, also gives you the `StackTrace`.
- `on Type catch (e)` combines both.
- `finally` runs after the handlers whether or not an exception was thrown.

The documentation says the first matching catch clause handles the exception, and a clause with no type can handle any thrown object. So put specific clauses first.

::example reliable/throw_and_catch

Follow the four attempts:

- `none`: nothing is thrown, and `finally` still runs.
- `format`: the `on FormatException` clause matches, so the code reads the exception's own `message` and `offset`.
- `state`: a `StateError` is not an `Exception`, so the `on Exception` clause skips it and the plain `catch` takes it.
- `string`: Dart can throw a string, and only the plain `catch` can handle it.

`relay()` shows **`rethrow`**. The documentation says to use it to partially handle an exception while letting it propagate: the function logs, then `rethrow` passes the same exception on to the caller, where `main` catches it.

## Exception versus Error

Dart has two families of throwable types in `dart:core`, and the difference decides how you treat them.

| | `Exception` | `Error` |
| --- | --- | --- |
| Meant for | A failure that can happen at run time and that the caller can address | A mistake in the program that the programmer should have avoided |
| Should you catch it? | Yes, it is intended to be caught | Normally no: fix the code instead |
| Examples | `FormatException`, `TimeoutException`, `IOException` | `ArgumentError`, `StateError`, `RangeError`, `AssertionError` |

The API documentation for `Exception` says it is intended to convey information about a failure so that the error can be addressed programmatically, that it is meant to be caught, and that it should contain useful data fields. For failures that are not intended to be caught, it says to use `Error` and its subclasses. The documentation for `Error` describes it as a program failure that the programmer should have avoided, for example calling a function with invalid arguments, and says these are not errors a caller should expect or catch; terminating the program may be the safest response.

The same documentation says that creating a bare `Exception("message")` in library code is discouraged, because it gives users no precise type to catch. Define your own class instead:

::example reliable/error_vs_exception

`InsufficientFunds` implements `Exception` and carries the numbers a caller needs. Catching it by type lets the caller compute how much is missing. A negative amount, in contrast, is a bug in the caller, so `withdraw` throws an `ArgumentError`. The last lines also show a common choice for user input: `int.tryParse` returns `null` instead of throwing, which is often simpler than catching `FormatException`.

## Clean-up with finally

`finally` is for work that must happen on every path. It runs after normal completion, after a handler, and even when the `try` block leaves through an early `return`:

::example reliable/finally_and_cleanup

In the recorded log, every `open` is followed by a `close`, including the input that returns early (`1`) and the one that throws (`0`). If no catch clause matches, the documentation says the exception propagates after the `finally` clause has run.

## Exceptions and futures

The same ideas apply to asynchronous code. An `await` rethrows the error of a failed future at the point of the `await`, so `try`, `on`, `catch` and `finally` work as usual. The [futures lesson](/async/futures-and-async-await) shows this with `FormatException` and `RangeError`.

## Common mistakes

- **Catching everything with a bare `catch`.** It also catches `Error` objects that signal bugs, and hides them. Prefer `on SpecificType`.
- **Putting a general clause before a specific one.** The first matching clause wins, so the specific clause after it never runs.
- **Throwing strings.** It is legal, but no caller can catch it by a meaningful type, and a string has no fields.
- **Catching an `Error` to keep going.** `ArgumentError` and `StateError` say the program is wrong. Fix the call instead.
- **Swallowing the exception.** `catch (e) {}` makes failures invisible. Log it, handle it or `rethrow`.
- **Using exceptions for normal flow.** If failure is common, such as invalid user input, a `tryParse`-style method returning `null` is simpler.

## Try it

1. Write `Duration parseDuration(String text)` that accepts `"90"` as seconds and throws a custom `InvalidDuration` exception otherwise. Catch it in `main` by type.
2. In `throw_and_catch.dart`, swap the order of the `on FormatException` and `on Exception` clauses and explain why the output changes or does not.
3. Write a function with a `try` that contains `return`, and a `finally` that prints. Predict the order of the output, then run it.
