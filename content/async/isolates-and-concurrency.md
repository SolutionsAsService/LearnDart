---
title: "Isolates and concurrency"
summary: "Run heavy work in another isolate with Isolate.run, talk to a long-lived worker over ports, and explain why isolates never share memory."
level: "advanced"
minutes: 15
order: 4
sources: [{"title":"Concurrency in Dart","url":"https://dart.dev/language/concurrency"},{"title":"Isolates","url":"https://dart.dev/language/isolates"},{"title":"Isolate.run method (dart:isolate)","url":"https://api.dart.dev/stable/dart-isolate/Isolate/run.html"},{"title":"Asynchronous programming","url":"https://dart.dev/language/async"}]
see_also: ["the-event-loop", "futures-and-async-await", "streams"]
terms: ["isolate", "Isolate.run", "ReceivePort", "SendPort", "message passing", "worker"]
---

`async` and `await` let one isolate wait for I/O without blocking, but they do not make Dart code run in parallel. Computing something heavy on the main isolate still blocks its event loop, as the [event loop lesson](the-event-loop) showed. When the work itself is large, you move it to another **isolate**.

## What an isolate is

The Dart documentation says that all Dart code runs inside isolates, starting in the main isolate, and that you can create more. Each isolate has its own memory and a single thread running an event loop. Each has its own global fields, so no state in one isolate can be reached from another. Isolates can communicate only by passing messages.

The documentation draws a conclusion from this: with no shared state, concurrency problems such as mutexes, locks and data races do not occur in Dart. It then adds that isolates do not prevent race conditions altogether, so you still have to design the exchange of messages with care.

There is also a platform note: only the Dart Native platform implements isolates. The documentation points to a separate section for how concurrency works on the Dart web platform, so check that before you rely on isolates in a web app.

The documentation lists situations where isolates help, and says there are no rules about when you must use them. Examples include parsing very large JSON, processing images or audio, and complex searching or filtering over large lists.

## The short way: Isolate.run

`Isolate.run(computation)` is the simplest tool. According to the documentation it spawns an isolate, runs your function there, captures the result, returns it to the caller as a `Future`, and shuts the isolate down. If the function throws, the error is rethrown in the caller. Because the result is always a future, you `await` it like any other.

::example async/isolate_run

The first call computes a Fibonacci number in a worker; the main isolate could keep handling events while it waits. The second call starts three isolates at once and `Future.wait` collects their results in the order of the list. The third call throws inside the worker and the `StateError` arrives here, where `on StateError` catches it. The API documentation shows this pattern and notes that errors in asynchronous code that nobody handles in the worker end the computation too, but are reported as a `RemoteError`.

Two limits to know. The function you pass and its result must be sendable between isolates; the API documentation says open files and sockets, for example, cannot be sent. And starting an isolate has a cost: the guide says that if you repeatedly run the same computation with `Isolate.run`, you might improve performance with a long-lived isolate instead.

## Isolates do not share memory

What happens to variables you use inside the closure? The documentation says each isolate has its own global fields and that messages are passed between isolates. The example below changes a list and a global counter inside a worker, then looks at both in the main isolate:

::example async/isolate_no_shared_memory

The worker's version of the list has three names; the main isolate's list still has two. The worker incremented its own copy of `counter`, and the main isolate's `counter` is still 0. The result that came back is a different object from the original (`identical` prints `false`). That is the whole model: when you pass data to another isolate, the other side gets its own version, and changes do not travel back unless you send them back as a message.

The `Isolate.run` documentation adds that the result is sent using `exit`, which sends it to the calling isolate without copying. That is an optimisation for the return trip and it does not change the rule above.

## Long-lived workers and ports

When you need several exchanges with one worker, use the lower-level API. The documentation names the pieces:

| Piece | Role |
| --- | --- |
| `Isolate.spawn(entry, message)` | Starts an isolate that calls `entry` with the first message |
| `ReceivePort` | Receives messages sent to it; it is also a `Stream` |
| `SendPort` | Sends messages to exactly one `ReceivePort` |

A `ReceivePort` creates its own `SendPort`. The documented setup is: the main isolate makes a `ReceivePort` and passes its `SendPort` to the new isolate as the first argument. The worker makes its own `ReceivePort` and sends that port's `SendPort` back, and from then on each side can reach the other.

::example async/isolate_ports

The worker sends its own `SendPort` first. The main isolate then sends one word, waits for the reply and prints it, and only then sends the next. Because every request waits for its reply, the printed order is fixed by the program. A `null` message is the agreed signal for "stop"; the worker closes its port in response, and the main isolate cancels its stream iterator and so stops listening. Both sides release their ports, and the recorded run ends normally.

Production code needs more than this example does: error handling, messages that carry an id so replies can be matched to requests, and a clear shutdown. The documentation's own "robust ports" example adds those and warns that the basic example leaves out important features, including error handling and closing ports.

## Common mistakes

- **Expecting shared variables.** A global you change in a worker is a different variable from the one in the main isolate. Send results back as messages or return values.
- **Sending something that cannot be sent.** The function you pass to `Isolate.run`, and its result, must be sendable. Open files and sockets are not.
- **Using an isolate for tiny work.** Spawning one has a cost. Short tasks are better on the main isolate.
- **Forgetting to close ports.** The documentation's robust example lists closing ports among the things a production design needs. Close a `ReceivePort`, or cancel its subscription, when you are done with it.
- **Assuming message order across senders.** In this lesson one sender talks to one port and waits for each reply, so order is clear. With several senders you must design the protocol yourself.
- **Using isolates for waiting.** Waiting for I/O needs only `await`. Isolates are for computing.

## Try it

1. Replace `slowFib(27)` with a slower input such as 35 and time it with `Stopwatch` in a throwaway program, with and without `Isolate.run`. Notice that the elapsed time changes while the printed results stay the same, which is why timings do not belong in recorded output.
2. Extend `isolate_ports.dart` so the worker also understands the message `'count'` and replies with how many words it has seen so far.
3. Write a worker that throws on a negative number. Observe the difference between letting the error escape inside `Isolate.run` and sending an error message back over a port.
