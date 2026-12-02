---
title: "Streams"
summary: "Consume and create streams of asynchronous events with await for, listen and StreamController, and choose between single-subscription and broadcast streams."
level: "intermediate"
minutes: 15
order: 3
sources: [{"title":"Using streams (Asynchronous programming: Streams)","url":"https://dart.dev/libraries/async/using-streams"},{"title":"Asynchronous programming","url":"https://dart.dev/language/async"},{"title":"StreamController class (dart:async)","url":"https://api.dart.dev/stable/dart-async/StreamController-class.html"},{"title":"Stream.asBroadcastStream method","url":"https://api.dart.dev/stable/dart-async/Stream/asBroadcastStream.html"},{"title":"dart:async library tour","url":"https://dart.dev/libraries/dart-async"}]
see_also: ["futures-and-async-await", "the-event-loop", "iterables-and-lazy-sequences"]
terms: ["Stream", "await for", "async*", "StreamController", "single-subscription stream", "broadcast stream", "subscription"]
---

A **`Future`** delivers one result later. A **`Stream<T>`** delivers many. The Dart guide describes a stream as a sequence of asynchronous events, like an asynchronous `Iterable`: instead of you asking for the next item, the stream tells you when an item is ready. Typical streams are data read from a file, events from a user interface and messages arriving over a network.

A stream can deliver three kinds of event: **data** events, **error** events and one final **done** event that says nothing more will come.

## Reading a stream with await for

The easiest way to consume a stream is the asynchronous `for` loop, `await for`. The language documentation describes how it runs: wait until the stream emits a value, run the loop body with the variable set to it, and repeat until the stream is closed. The loop ends when the stream is done, and `break` or `return` leaves the loop and unsubscribes from the stream. `await for` is allowed only inside a function marked `async`.

You can create a stream with an `async*` function. Instead of `return`, it uses `yield` to emit each value:

::example async/stream_basics

The program reads the same kind of stream four ways:

- `await for` inside `sum`, adding each value.
- `listen`, which takes a callback for data events and an `onDone` callback for the end. The program uses a `Completer` to wait for `onDone`, so the later lines cannot print before it.
- Helper methods that return a future: `toList()`, `first`, `length`. The Dart guide lists many of these (`fold`, `join`, `contains`, `any` and others) and points out that each corresponds to a method on `Iterable` and could be written with an `await for` loop.
- `break` inside `await for`, which stops reading a stream that would otherwise produce a hundred values.

The language documentation adds a caution: before using `await for`, make sure it makes the code clearer and that you really want to wait for all of the results. For example, it says you usually should not use it for user-interface event listeners, because those streams never end.

## Errors in a stream

Streams can deliver error events as well. The Dart guide explains that, when you read with `await for`, the error is thrown by the loop statement and ends the loop, so you catch it with `try`/`catch` around the loop. Most streams stop after the first error, though the guide notes a stream can in principle deliver more than one error, or more data after an error.

With `listen`, you pass an `onError` callback instead. The next sections show both.

## Creating streams with StreamController

An `async*` function is the simplest way to produce events from a loop. When events come from somewhere else (a callback, a button, another part of your program), use a **`StreamController<T>`**. The API documentation describes it as a controller with the stream it controls: you push events in with `add`, `addError` and `close`, and listeners receive them on `controller.stream`.

::example async/stream_controller

Things to notice in the output:

- `onListen` runs when the first listener subscribes.
- The two events added before anyone listens are buffered and arrive first.
- After the listener is attached, the program calls `add`, `addError`, `add` and prints "all adds returned, nothing delivered yet". The events reach the listener after the current synchronous code finishes, which is the event loop at work (see [the event loop](the-event-loop)).
- The error event goes to `onError`; the stream continues and delivers `d`.
- `close()` produces the done event.
- A second `listen` on the same stream throws a `StateError`. A normal controller makes a **single-subscription stream**.

## Single-subscription and broadcast streams

The Dart guide names two kinds of stream.

A **single-subscription stream** is for a sequence of events that are parts of a larger whole, such as the bytes of a file. Events must be delivered in order and none may be missed, so the stream can be listened to only once. Listening again later could mean missing the initial events.

A **broadcast stream** is for individual messages that can be handled one at a time, such as mouse events. You can start listening at any time and you get the events fired while you listen. More than one listener can listen at the same time, and you can listen again after cancelling an earlier subscription.

Create a broadcast stream with `StreamController<T>.broadcast()`, or convert a stream with `asBroadcastStream()`. The API documentation says the converted stream subscribes to the original when its first listener is added and stays subscribed until the original ends or a callback cancels the subscription.

::example async/broadcast_streams

The first listener sees event 1 alone because the second listener did not exist yet; a broadcast stream does not replay it. Both listeners then see 2 and 3, the first listener's line printing first in the recorded run, which matches the order in which they subscribed. The `await Future.delayed(Duration.zero)` lines only give the loop a turn to deliver pending events. They do not make the output depend on elapsed time.

## Transforming streams

Methods such as `where`, `map`, `take`, `skip` and `asyncMap` return a new stream. The Dart guide says each of these waits until something listens on the new stream before listening on the original. That makes pipelines lazy, which the next example shows with print statements inside the producer:

::example async/stream_transforms

"pipeline built, nothing produced yet" prints before any "producing" line. Then, because `take(3)` stops after three results, the producer stops at 6 and never reaches 7. The last two blocks show an error event: the loop throws at the failing point, while `handleError` drops the error and lets the earlier values through.

## Common mistakes

- **Listening twice to a single-subscription stream.** The second `listen` throws. Make the stream a broadcast stream if several listeners are intended, and accept that late listeners miss earlier events.
- **Expecting a broadcast stream to remember events.** It does not replay anything for a new listener.
- **Forgetting to close a controller.** A stream whose controller is never closed never sends its done event, so an `await for` over it never ends. The analyzer has a lint, `close_sinks`, aimed at unclosed sinks.
- **Using `await for` on an endless stream and expecting the next line to run.** The code after the loop runs only after the stream is done.
- **Ignoring errors.** Without `onError` on `listen`, or `try`/`catch` around `await for`, an error event is unhandled.
- **Doing slow work for every event inside `listen`.** The callback runs on the event loop, so slow work delays everything else.

## Try it

1. Write an `async*` function `ticks(int n)` that yields `0` to `n - 1`. Print the sum of its values with `fold`.
2. Add a `StreamController<int>.broadcast()` with two listeners, and make the second listener subscribe after the first event. Predict which events it sees before you run the program.
3. Make a stream that yields two values and then throws. Read it with `listen` and an `onError` callback, and compare the result with reading it with `await for`.
