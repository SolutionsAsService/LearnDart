---
title: "Futures and async/await"
summary: "Write async functions, await their results, handle errors with try/catch, and combine several futures without losing control of the order."
level: "intermediate"
minutes: 15
order: 2
sources: [{"title":"Asynchronous programming","url":"https://dart.dev/language/async"},{"title":"Futures and error handling","url":"https://dart.dev/libraries/async/futures-error-handling"},{"title":"dart:async library tour","url":"https://dart.dev/libraries/dart-async"},{"title":"Future class (dart:async)","url":"https://api.dart.dev/stable/dart-async/Future-class.html"},{"title":"Future.wait method","url":"https://api.dart.dev/stable/dart-async/Future/wait.html"},{"title":"unawaited function","url":"https://api.dart.dev/stable/dart-async/unawaited.html"}]
see_also: ["the-event-loop", "streams", "exceptions"]
terms: ["Future", "async", "await", "Completer", "timeout", "unawaited"]
---

A **`Future<T>`** is an object that stands for a value of type `T` that is not ready yet. The Dart documentation describes it as the result of an asynchronous operation that will eventually complete with a value or with an error. Functions in the Dart libraries that do I/O return futures: they set up the work and return at once, without waiting for it to finish.

You have two ways to use a future's result. You can register callbacks with the `Future` API (`then`, `catchError`, `whenComplete`), or you can use the language keywords **`async`** and **`await`**. The documentation points out that code using `await` looks a lot like synchronous code, and recommends considering it before the raw `Future` API. This lesson uses `await` first and shows the callback forms where they help you read older code.

## Async functions and await

Marking a function body with `async` makes the function return a `Future`. The body does not need to use the `Future` API at all: Dart creates the future for you.

Inside an `async` function, `await expression` pauses that function until the future completes, then gives you the value. The documentation adds two details worth remembering. If the awaited expression is not a future, its value is wrapped in one. And the keyword only works in functions marked `async`; to use `await` in `main()`, mark `main` as `async` too.

::example async/async_await_basics

Look at what the program shows:

- `fetchName(1)` has the type `Future<String>`. Holding the future does not give you the string.
- `await` turns the `Future<String>` into a `String`.
- `await 7` is allowed and produces `7`.
- `then` is the callback form of the same step: it returns a new future of whatever the callback returns.

The `Future.delayed` call in `fetchName` is only a stand-in for slow work. Every step awaits the one before it, so the printed order is fixed by the program and never by how long the delay really takes.

## What an async function does when you call it

An async function does not wait for its time-consuming work. As the language documentation says, it executes only until its first `await`, then returns a future, and resumes after the awaited expression completes. The [event loop lesson](the-event-loop) shows the ordering in detail. The practical rule is: **a call to an async function gives you a future, and only `await` (or `then`) turns that into a result.**

## Errors in futures

A future can complete with an error instead of a value. With `await`, that error is thrown at the `await` expression, so ordinary `try`, `on`, `catch` and `finally` work, exactly as in synchronous code.

::example async/future_errors

The loop runs three inputs. The first succeeds, the other two throw different exception types and each reaches the matching `on` clause. `finally` runs every time.

The last part of the program shows the callback form. The Dart guide to futures and error handling explains the rules: `then()`'s callback runs when the future completes with a value, `catchError()`'s callback runs when it completes with an error, and an error produced anywhere earlier in a chain skips later `then()` callbacks until a `catchError()` handles it. `whenComplete()` is the equivalent of `finally`: it runs whether the future finished with a value or an error. The same guide says you do not need that page if your code uses `async`, `await` and `try`/`catch`, so prefer those in new code.

Note the type of the argument to `catchError` in the example: `(Object e)`. The handler must accept the error object, and what it returns becomes the new value of the chain.

## Completers and Future.wait

Sometimes you need to complete a future yourself, for example when you wrap a callback-style API. A **`Completer<T>`** owns a future (`completer.future`) and finishes it with `complete(value)` or `completeError(error)`.

`Future.wait` takes several futures and returns one future. According to the API documentation, its value is a list of all the values in the order the futures were provided, not in the order they finished. If any future fails, the returned future completes with that error. The other futures still run; their errors are dropped.

::example async/completer_and_wait

The three completers are finished in the order c, a, b, yet the result list is `[first, second, third]`. The program uses completers instead of timers on purpose: it controls the exact order of completion, so the output is the same on every run. The last lines show a failure making the whole wait fail, and a second `complete` call throwing a `StateError`, because a future can complete only once.

Use `Future.wait` when the operations are independent and you need all of their results. Use sequential `await` when each step needs the previous result.

## Timeouts and futures you do not wait for

`future.timeout(duration)` returns a future that fails with a `TimeoutException` if the original has not completed after the duration. With the `onTimeout` argument you can return a fallback value instead of failing. The example below never completes its completer, so the timeout always wins, and the only timing involved is that the timeout is shorter than infinity.

::example async/timeout_and_unawaited

The last part of the example starts a future and does not wait for it. The documentation for `unawaited` says it explicitly ignores a future so that the optional `unawaited_futures` lint does not complain, and that it has no other effect. If that future later fails, the documentation says the error still occurs and is considered unhandled unless the future is handled elsewhere, so use `unawaited` only for futures that are expected to complete with a value.

## Common mistakes

- **Forgetting `await`.** `final name = fetchName(1);` gives you a `Future<String>`, not a `String`. Calling `.length` on it will not compile, but calling an async function whose result you do not need is silent. The `unawaited_futures` lint exists to catch that.
- **Using `await` outside an `async` function.** The compiler reports an error. Mark the enclosing function `async`, and make its return type `Future<...>`.
- **Awaiting in a loop when the work is independent.** Three sequential `await`s take the sum of their times; `Future.wait` lets them overlap.
- **Mixing `then` chains and `await` in the same function.** Both work, but the code is harder to read than one style used consistently.
- **Assuming `Future.wait` returns results in completion order.** It returns them in the order of its argument list.
- **Completing a completer twice.** The second `complete` throws a `StateError`.

## Try it

1. Write `Future<int> slowDouble(int n)` that awaits a short delay and returns `n * 2`. Call it three times with sequential `await` and then with `Future.wait`, and print the results of both.
2. Make `parsePort` in `future_errors.dart` throw a custom exception class. Add an `on` clause for it and show that `finally` still runs.
3. Wrap a function that takes a callback, such as `Timer(duration, callback)`, in a function that returns a `Future<void>` using a `Completer`.
