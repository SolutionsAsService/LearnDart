---
title: "The event loop"
summary: "Explain in what order Dart runs synchronous code, microtasks and timers, and predict the output of small programs that mix them."
level: "intermediate"
minutes: 14
order: 1
sources: [{"title":"Concurrency in Dart","url":"https://dart.dev/language/concurrency"},{"title":"scheduleMicrotask function (dart:async)","url":"https://api.dart.dev/stable/dart-async/scheduleMicrotask.html"},{"title":"Future class (dart:async)","url":"https://api.dart.dev/stable/dart-async/Future-class.html"},{"title":"Timer class (dart:async)","url":"https://api.dart.dev/stable/dart-async/Timer-class.html"},{"title":"Asynchronous programming","url":"https://dart.dev/language/async"},{"title":"Isolates","url":"https://dart.dev/language/isolates"}]
see_also: ["futures-and-async-await", "streams", "isolates-and-concurrency"]
terms: ["event loop", "event queue", "microtask", "synchronous code", "timer", "starvation"]
---

Every asynchronous feature in Dart, from `Future` to `Stream` to `async` and `await`, sits on one mechanism: the **event loop**. If you know how it picks the next piece of work, you can predict the order in which a program prints, and you can see why some bugs only show up "later". This lesson builds that picture from small programs you can run.


Here is the whole idea in nine lines. The program is written in one order and prints in another: the numbers in the strings show the order in which the lines were written to run, and the output shows what Dart actually did.

::example async/order_demo

The rest of this lesson explains why.
## One thread, one queue

The Dart documentation describes the runtime model like this: the event loop runs your code, collects events and processes them. As your app runs, events are added to a queue called the **event queue**. Events can be anything from repaint requests to taps, keystrokes or disk I/O. Because the app cannot predict their order, the loop takes them in the order they were queued, one at a time. The documentation sketches the loop as a `while` loop that waits for an event and then processes the next one.

Two consequences follow:

- Only one piece of Dart code runs at a time inside an isolate. A callback cannot be interrupted by another callback.
- While one callback runs, nothing else in that isolate runs. A long calculation delays every other event.

Each isolate has its own event loop, and it has its own memory. This lesson stays inside a single isolate; the [isolates lesson](isolates-and-concurrency) covers how to use more than one.

## Synchronous code goes first

**Synchronous code** is code that runs straight through without giving up control, such as `main()` and every function it calls without `await`. When you start a program, `main()` runs to its end before the event loop takes a single event. The Dart documentation says the same thing: event handling happens on the main isolate after `main()` exits.

That is why a timer set to fire "now" does not fire now:

::example async/blocked_loop

The timer is already due when the `for` loop starts, yet its callback prints last. The loop is simply busy. The program's output order does not depend on how fast your machine is, only on this rule: finish the current synchronous code, then look at the queues.

## Two queues: microtasks and events

There are two places to schedule work for later.

A **microtask** is a short callback that must run soon, before the loop returns to ordinary events. You schedule one with `scheduleMicrotask`, or with `Future.microtask`. The API documentation says microtask callbacks always run in order and are guaranteed to run before other asynchronous events such as timer events.

Everything else goes to the event queue. A **timer** is the simplest event source: `Timer(duration, callback)` runs the callback after the duration has passed. The `Future` documentation says that `Future(computation)` runs its computation asynchronously with `Timer.run`, and that `Future.delayed` runs after a delay.

Put all three side by side:

::example async/queue_order

Read the numbers in the output as the story of one program:

1. `main` prints its first line and schedules five things. Nothing scheduled has run yet.
2. `main` prints "main ends" and returns. Synchronous code is over.
3. The loop drains the microtasks, in the order they were scheduled.
4. Only then does it start taking events: `Timer.run`, `Future()` and `Future.delayed(Duration.zero)` run in the order they were created. In this run they printed in creation order; the API pages do not promise more than that every timer is an event, so do not build a program that needs finer guarantees.

The table summarises where each call puts its callback.

| Call | Runs in | Runs after |
| --- | --- | --- |
| `scheduleMicrotask(f)` | microtask queue | the current synchronous code |
| `Future.microtask(f)` | microtask queue | the current synchronous code |
| `Future(f)` | event queue (via `Timer.run`) | all pending microtasks |
| `Future.delayed(d, f)` | event queue, after delay `d` | all pending microtasks |
| `Timer(d, f)` | event queue, after delay `d` | all pending microtasks |

## Microtasks can starve the loop

Because the loop empties the microtask queue before it takes the next event, a microtask that keeps scheduling another microtask never lets an event run. The API documentation for `scheduleMicrotask` warns about exactly this: a program that reschedules itself forever never gives a timer callback a chance to execute.

The next program does the same thing three times and then stops, so you can watch the order:

::example async/microtask_first

The timer was created before the first microtask, and it still prints last. If `step` never stopped, "timer callback runs last" would never print. Use microtasks for small follow-up work that must finish before anything else reacts, and use a timer or a `Future` for everything else.

## Where `await` fits

An `async` function is ordinary synchronous code up to its first `await`. The Dart documentation puts it this way: an async function executes only until it encounters its first `await` expression, then returns a `Future` and resumes after the awaited expression completes. Everything after the `await` becomes a callback that the loop runs later.

::example async/await_pauses

Follow `greet('A')`: its first line runs inside the call, immediately. Then `await null` gives control back, so `main` continues and starts `greet('B')`. Both "after await" lines run only after `main` itself reaches an `await`. The documentation does not say which internal queue a particular `await` uses, so do not depend on that. Rely on the rule you can see in the output: code after an `await` never runs before the current synchronous code ends.

## Common mistakes

- **Expecting a timer to interrupt a loop.** `Timer(Duration.zero, f)` means "as soon as the loop is free", never "now". A busy loop delays it.
- **Starving the loop with microtasks.** A chain of microtasks that never ends blocks every timer, every I/O callback and (in a Flutter app) every repaint.
- **Assuming code after an `async` call has run.** Calling an async function without `await` runs its first part and returns. Code after the call may run before the function finishes.
- **Depending on timing to order output.** If two operations must happen in a given order, make the order explicit: `await` the first, or chain with `then`. The examples in this track force order with explicit awaits and, where a delay appears, say so.
- **Long synchronous work in a callback.** The loop cannot run other events while a callback computes. Move big computations to another isolate.

## Try it

1. In `queue_order.dart`, add a `Future(() => print('x'))` and a `scheduleMicrotask` call inside the first microtask callback. Before you run it, write down where each new line will appear, then check.
2. Change the number of steps in `microtask_first.dart` to 100000 and predict whether the timer line still prints last. Explain why.
3. Write a program with an `async` function containing two `await` expressions and a `print` between each. Call it twice without awaiting and predict the interleaving of the output.
