---
title: "Assertions and debugging"
summary: "Use assert to check assumptions during development, know when assertions actually run, and read stack traces to find where a failure began."
level: "beginner"
minutes: 12
order: 2
sources: [{"title":"Error handling (Assert)","url":"https://dart.dev/language/error-handling"},{"title":"AssertionError class (dart:core)","url":"https://api.dart.dev/stable/dart-core/AssertionError-class.html"},{"title":"Error class (dart:core)","url":"https://api.dart.dev/stable/dart-core/Error-class.html"},{"title":"Testing and optimization (Dart testing overview)","url":"https://dart.dev/tools/testing"}]
see_also: ["exceptions", "analyzer-and-lints", "testing-with-package-test"]
terms: ["assert", "AssertionError", "enable-asserts", "invariant", "stack trace", "debugging"]
---

Some mistakes are not bad input from the outside world. They are wrong assumptions inside your own code: a ratio whose denominator should never be zero, a percentage that should stay between 0 and 100. An **assertion** states such an assumption in code and stops the program at once if it is false. Assertions are a development tool, and the most important thing to learn about them is when they run.

## The assert statement

The syntax is `assert(condition, optionalMessage);`. The Dart documentation describes `assert` as a way to disrupt normal execution during development when a boolean condition is false. The first argument can be any expression that resolves to a boolean. If it is true, execution continues. If it is false, the assertion fails and an `AssertionError` is thrown. The optional second argument is a message, which can be built with string interpolation.

```dart
assert(text != null);
assert(number < 100);
assert(urlString.startsWith('https'), 'URL ($urlString) should start with "https".');
```

`AssertionError` is a subclass of `Error`. The API documentation describes it as the error thrown by the runtime system when an `assert` statement fails, and it has a `message` property. As with every `Error`, a failed assertion means the program is wrong, not that something outside it went wrong.

## When assertions run

This is the part that surprises people. The documentation lists the cases:

- Flutter enables assertions in debug mode.
- Development-only tools such as `webdev serve` typically enable them by default.
- Some tools, such as `dart run` and `dart compile js`, support assertions through the `--enable-asserts` flag.
- In production code, assertions are ignored, and the arguments to `assert` are not evaluated.

You can find out whether they are on for a given run with a small trick. An assignment inside `assert` only executes when assertions are enabled:

::example reliable/assert_basics

The recorded output of this site comes from `dart run` without any flag. It prints `assertions enabled: false`, and `ratio(1, 0)` returns `Infinity`, because the check never ran. Starting the same program with `dart run --enable-asserts` makes the flag `true`, and the second call throws, so the `on AssertionError` clause prints the message `whole must not be zero`. When writing this lesson both runs were made and both outputs match this description.

Two consequences follow from the documented behaviour:

1. **Never put required work inside `assert`.** In production the argument is not evaluated at all. The `enabled = true` trick above is a deliberate exception that only measures the setting.
2. **Never rely on `assert` to reject bad input.** If a check must always run, use a real `throw`.

::example reliable/assert_is_not_validation

`Percent.unchecked` uses `assert` in its initializer list, and in the recorded run it accepts `250`. `Percent.checked` throws a `RangeError` and rejects the same value every time, whether or not assertions are on. Use `assert` for conditions that only a bug in your own code could break, and exceptions for everything that comes from outside.

## Where to put assertions

Good places are the points where an assumption becomes important:

- At the top of a function, to document what callers must guarantee.
- In a constructor's initializer list, as in `Percent.unchecked`, to protect an invariant of the object. An **invariant** is a condition that must be true for the whole life of an object.
- After a computation, to check a result you believe cannot be wrong.

Keep each condition cheap and free of side effects, since it may be skipped.

## Reading a stack trace

When something does go wrong, the first debugging question is how execution got to that point. A **stack trace** is the list of function calls that were active when an exception was created. As the error-handling documentation notes, `catch` can take a second parameter that receives the `StackTrace`.

Stack traces contain file paths and line numbers, which differ from machine to machine, so the example below prints only the function names, innermost first:

::example reliable/stack_traces

`level3` threw, `level2` called it, `level1` called that and `main` started it. Read a trace from the top: the first frame is where the exception was created, and the frames below show the route. `StackTrace.current` gives you the same information for the place you are in, without any exception, which is useful for a temporary log line.

## A small debugging routine

Without special tools you can already do a lot:

1. **Reproduce the failure** with the smallest program you can.
2. **Read the whole message and the first frames of the trace.** The text names the type and often the value.
3. **Print the values** just before the failure, with labels, and run again.
4. **Turn on assertions** with `--enable-asserts` while you work, so your own assumptions are checked.
5. **Fix the cause**, then keep a [test](testing-with-package-test) that fails without the fix.

The Dart testing overview also lists the IDE as your first line of defence for debugging, and mentions Dart DevTools for performance work. Both are outside this lesson.

## Common mistakes

- **Believing assertions run in production.** The documentation says they are ignored there.
- **Assuming `dart run` checks them.** The recorded output above is from a plain `dart run`, and the assertion did not fire. Pass `--enable-asserts` when you want them.
- **Side effects inside `assert`.** If the condition changes state, your program behaves differently with and without assertions.
- **Using `assert` for user input.** Use an exception, which is always checked.
- **Catching `AssertionError` to carry on.** A failed assertion is a bug report. Fix the code instead.
- **Printing whole stack traces into documentation or logs that others compare.** They contain machine-specific paths.

## Try it

1. Run `assert_basics.dart` with and without `--enable-asserts` and write down the two outputs.
2. Add an `assert` to a function you wrote earlier that states one thing you believe about its arguments. Try to break it on purpose.
3. Write three nested functions where the innermost throws a `StateError`, then print which function names appear in the trace and in what order.
