---
title: "What is Dart"
summary: "Describe what kind of language Dart is, where it runs, and what ships in the SDK, so you know what you are learning before you install anything."
level: "beginner"
minutes: 8
order: 1
sources: [{"title":"Dart overview","url":"https://dart.dev/overview"},{"title":"Dart tutorial","url":"https://dart.dev/tutorials/server/get-started"},{"title":"The dart command-line tool","url":"https://dart.dev/tools/dart-tool"}]
see_also: ["install-and-run","variables-and-types"]
terms: ["static typing","type inference","null safety","JIT","AOT","isolate"]
---

Dart is a programming language. The Dart overview page describes it as a client-optimized language for developing apps on any platform, and says it also forms the foundation of Flutter. This lesson explains what that means in practice, so the rest of the course has something to hang on.

## A typed language that lets you leave types out

Dart checks types before your program runs. The overview calls the language type safe: it uses static type checking so that a variable's value always matches the variable's static type. The same page says types are mandatory but type annotations are optional, because of **type inference**. When you write `var count = 3`, Dart works out that `count` is an `int`.

The type system also has a way out. The `dynamic` type lets you use runtime checks instead of static ones. The documentation says this can be useful for experimentation or for code that needs to be especially dynamic. In the built-in types page, the guidance is that you should usually use `Object` or `Object?` rather than `dynamic`.

Every example on this site shows the command that ran it, `$ dart run name.dart`, and its exit code. `exit 0` means the program finished without an error. You run these in a terminal, which is a text window where you type commands; the next lesson shows how to get one ready.

::example start/what_is_dart_typed

Read the output against the code. `count` and `label` print as you would expect. `anything` is declared as `Object`, but the value it holds is a `String`, and `runtimeType` reports the value's type. `maybeName` is declared `String?`, so it may hold `null`. `loose` starts as an `int` and then holds a string, which is only allowed because its type is `dynamic`.

## Null safety is built in

The overview says Dart has sound null safety: values cannot be `null` unless you say they can be. You say so by adding `?` to a type, as in `String?`. The page also says that when Dart decides a variable is non-nullable, that variable can never be null, and that non-nullability is kept at runtime too, which is why the safety is called sound. The Null safety track in this course covers this in depth. For now, remember that `String` and `String?` are different types.

## What a program looks like

Dart has syntax in the C family, with braces, semicolons and `//` comments. It supports things you will meet later in this course: libraries, asynchronous code with `async` and `await`, generators, streams and getters. The overview's own sample program uses most of them at once. Here is a much smaller taste.

::example start/what_is_dart_stream

`squares` is a generator: the `sync*` marker and `yield` make it produce its values one at a time, and the function returns an `Iterable`. `greet` is `async`, so it returns a `Future`, and `main` uses `await` to wait for the result. You do not need to understand these yet. The point is that they are ordinary language features, not libraries bolted on.

## Where Dart runs

The overview describes two families of platform.

| Platform | What Dart does |
| --- | --- |
| Native (mobile and desktop) | The Dart VM runs your code with a just-in-time (**JIT**) compiler, and an ahead-of-time (**AOT**) compiler can produce machine code for ARM or x64. |
| Web | Dart compiles to JavaScript or to WebAssembly. |

The page says the JIT compiler is what enables hot reload during development, and that AOT-compiled apps launch with consistent, short startup time. Whatever the platform, a Dart runtime executes your code. It manages memory with a garbage collector, enforces the type system with some dynamic checks such as casts, and manages **isolates**. The main isolate is where your code normally runs, and an app can create others.

You do not have to choose a platform to start. The next lessons run everything on the native VM with the `dart` command.

## What comes with the language

The overview lists the core libraries that ship with the SDK. Among them are `dart:core` (built-in types and collections), `dart:collection` (richer collections), `dart:convert` (JSON and UTF-8), `dart:math`, `dart:async` (`Future` and `Stream`), `dart:typed_data`, `dart:io` (files, sockets, HTTP for non-web apps) and `dart:isolate`. Beyond those there are packages published by the Dart team and by the community.

The SDK also includes tools. The `dart` command-line page lists subcommands such as `analyze`, `compile`, `create`, `format`, `pub`, `run` and `test`. Writing, checking, formatting and testing code all go through the same command.

## Where Flutter fits

Flutter is a multi-platform UI toolkit powered by Dart. The overview says Dart provides the language and runtimes that power Flutter apps. The Dart tutorial page also says that if you install the Flutter SDK, you get the full Dart SDK with it. You can learn Dart without Flutter. This course teaches the language and its tools, and its last track returns to how the two relate.

## Common mistakes

- **Thinking Dart is only for Flutter.** The overview and the tutorial both cover command-line programs, and the SDK page says the SDK is for command-line, server and web apps.
- **Reaching for `dynamic` to silence an error.** It turns off static checking for that variable. The documentation suggests `Object` or `Object?` in most cases.
- **Expecting `null` everywhere.** A plain `String` can never be `null`. If you need that, write `String?`.
- **Assuming a type annotation is required.** It is optional, because types are inferred. It is still allowed, and often clearer for public APIs.

## Try it

1. Change `count` in `what_is_dart_typed` to `3.5`. What does Dart infer now? Print `count.runtimeType` to check.
2. Add a line that assigns `null` to `label`. Read the error message the analyzer gives you, then change the declaration so it is allowed.
3. In `what_is_dart_stream`, change `squares(5)` to `squares(10)` and print only the numbers greater than 50. Hint: `where` on the iterable.
