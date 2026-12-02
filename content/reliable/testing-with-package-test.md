---
title: "Testing with package:test"
summary: "Write unit tests with test, group, setUp and expect, read a failure report, run tests with dart test, and know how they differ from running a file with dart run."
level: "intermediate"
minutes: 15
order: 4
sources: [{"title":"package:test on pub.dev","url":"https://pub.dev/packages/test"},{"title":"Testing (dart.dev)","url":"https://dart.dev/tools/testing"},{"title":"Customizing static analysis","url":"https://dart.dev/tools/analysis"},{"title":"Asynchronous programming","url":"https://dart.dev/language/async"}]
see_also: ["assertions-and-debugging", "exceptions", "analyzer-and-lints"]
terms: ["unit test", "test()", "group()", "expect", "matcher", "setUp", "dev dependency"]
---

A test is a small program that calls your code and checks the result, so that a broken change fails loudly instead of quietly shipping. The Dart testing guide describes **unit tests** as tests that verify the smallest testable piece of software, such as a function, a method or a class, and says a test suite should contain more of them than of other kinds. The standard Dart library for writing them is `package:test`.

## Why a library at all?

You can test without any library: call the function, compare, print. Here is that approach on two small functions in `lib/slug.dart`, a `slugify` that turns a title into a URL-friendly word string and an `average` that rejects an empty list:

::example reliable/manual_checks

It works, but you wrote the reporting yourself, a failure is just a line you have to notice, and the program's exit code is `0` even though one check failed (the last check fails on purpose). `package:test` fixes those problems: it names each test, runs them all even after a failure, shows the expected and the actual value, and exits with a failing code.

## Setting up

Tests need the package as a **dev dependency**, which means it is used while developing but not by the programs you publish. In a package, add it with `dart pub add --dev test`. The examples of this track live in a package whose `pubspec.yaml` lists:

```yaml
dev_dependencies:
  test: ^1.25.0
```

When this lesson was written, pub resolved that constraint to test 1.33.0. Test files conventionally live in a `test/` directory and end in `_test.dart`. According to the package documentation, when you give `dart test` no path it searches `test/` recursively for files matching `*_test.dart`, and it runs a file you name explicitly regardless of its name.

## Writing tests

A test is a call to the top-level `test()` function with a description and a function. Inside, you use **`expect(actual, matcher)`**. A **matcher** is an object that describes what a good value looks like: `equals(5)`, `isEmpty`, `closeTo(5.0, 0.001)`, `throwsA(isA<ArgumentError>())`. Passing a plain value instead of a matcher means "equal to this value", as in `expect(value * 2, 42)`.

`group()` collects related tests under a shared name, which is prefixed to each test's description in the report. `setUp()` runs before every test in its group or suite, and `tearDown()` runs after, even when a test fails, so it can clean up. The package documentation recommends `setUp` for sharing code between tests.

::example reliable/run_tests

Read the file from the top:

1. **`slugify` group:** three tests, each with one clear claim. Each test checks one behaviour so a failure names it.
2. **`average` group:** `setUp` creates fresh data for each test. The `throwsA(isA<ArgumentError>())` test passes a function, not a call, to `expect`, so the matcher can catch the exception.
3. **The async test:** the package documentation says tests written with `async`/`await` work automatically, and the runner does not consider the test finished until the returned `Future` completes. You write the same code you would write in `main`.

This file does not follow the `_test.dart` naming, because it is also a program the site can run. Run it with `dart run` and, because every test passes, it prints a single summary line, as the recorded output shows. The package documentation says that running a test file this way uses the Dart VM without the full test runner and lacks some features.

## Running with dart test

The normal way to run tests is the test runner:

```text
dart test run_tests.dart
```

I ran it on this file. The runner printed one progress line per test, including `+6: All tests passed!` at the end, and exited with code `0`. Each line starts with the elapsed time and a count of passed tests (`+n`), and failed ones appear as `-n`. Without a path the runner would look under `test/`. You can also pass a directory.

## Reading a failure

A failing test shows what you expected and what you got. I made a throwaway copy of `run_tests.dart`, changed the first expected value to `'a_b'` and added `expect(1, 2)` to the second test. Running `dart test` on the copy reported:

```text
  Expected: 'a_b'
    Actual: 'hello-dart-world'
     Which: is different.
            Expected: a_b
              Actual: hello-dart ...
                      ^
             Differ at offset 0

  Expected: <2>
    Actual: <1>
```

Each failure was followed by a short stack trace that names the line of the `expect` call. The runner kept going: the other four tests still passed, and the final line was `+4 -2: Some tests failed.`, with a list of the failing tests and the process exit code `1`. The second block shows that a plain value such as `2` is treated as `equals(2)`. The caret marks where two strings first differ. Where the report is not enough, the matcher's own explanation is what you read; the next example asks matchers directly for the text they would show:

::example reliable/matcher_messages

Each matcher can describe what it expects and why a value did not match. A good matcher choice gives a better message than `expect(a == b, isTrue)`, which can only say "expected true, actual false".

## What to test, and what not to

- **Behaviour at the edges:** empty input, one item, the largest allowed value, the first invalid value.
- **Each documented exception:** `average([])` must throw an `ArgumentError`. Test that.
- **One bug, one test:** when you fix a bug, first write a test that fails because of it.
- **Not private details:** test what a caller can observe. Then you can restructure the inside without breaking tests.

Tests complement the other tools in this track. The [analyzer](analyzer-and-lints) proves what types can prove; [assertions](assertions-and-debugging) check your own assumptions while developing; tests check that observable behaviour stays the same over time.

## Other things the package offers

The package documentation covers more than this lesson shows. You can **skip** a test with `skip: 'reason'`; the reason is printed, and skipping signals that the test should run but is temporarily broken. Tests time out after 30 seconds of inactivity by default, and you can change that per test, group or suite. Tags (`tags:`) let you select and configure groups of tests, `@TestOn` restricts a suite to certain platforms, and a `dart_test.yaml` file holds package-wide configuration. The Dart testing guide also describes component and integration tests, and `package:mockito` for mock objects. Those belong to larger projects than this lesson.

## Common mistakes

- **Calling the function inside `expect` when you want to test a throw.** Use `expect(() => average([]), throwsA(...))` so the matcher does the catching. `expect(average([]), ...)` throws before `expect` runs.
- **Forgetting to return or await a Future.** An `async` test function returns a future, which the runner waits for. A callback that is neither awaited nor returned can finish after the test is over.
- **Shared mutable state between tests.** Create the data in `setUp`, not at the top of `main`, so one test cannot affect another.
- **Many claims in one test.** A test containing `expect(1, 2); expect(3, 4);` reported only the first mismatch in a run made for this lesson. Keep one behaviour per test so each failure is reported separately.
- **Tests that depend on timing or order.** Use explicit completion, as in the [futures lesson](/async/futures-and-async-await), instead of sleeping.
- **Using `dart run` as your test command.** It does not load the full runner. Use `dart test`.

## Try it

1. Add a test that `slugify('Dart  &  Flutter')` equals `'dart-flutter'`, and run it with `dart test`. If it fails, decide whether the test or `slugify` is wrong.
2. Write a `group` for a function you wrote earlier, with a `setUp` that creates its input, and make one test fail on purpose to read the report.
3. Write an async test that awaits a `Future` returning a list and checks it with `containsAll` or `orderedEquals`.
