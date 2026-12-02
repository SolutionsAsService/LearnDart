---
title: "Command-line programs"
summary: "Write a Dart program that reads its arguments and standard input, writes to stdout and stderr, and reports success or failure through its exit code."
level: "intermediate"
minutes: 14
order: 1
sources: [{"title":"Functions: the main() function","url":"https://dart.dev/language/functions"},{"title":"stdin property (dart:io)","url":"https://api.dart.dev/stable/latest/dart-io/stdin.html"},{"title":"Stdin class (dart:io)","url":"https://api.dart.dev/stable/latest/dart-io/Stdin-class.html"},{"title":"exitCode property (dart:io)","url":"https://api.dart.dev/stable/latest/dart-io/exitCode.html"},{"title":"exit function (dart:io)","url":"https://api.dart.dev/stable/latest/dart-io/exit.html"}]
see_also: ["files-and-streams-of-bytes", "streams", "the-dart-command"]
terms: ["argument","standard input","standard error","exit code","stream of bytes"]
---

A command-line program is a Dart program that a person (or another program) starts from a terminal. It gets some input, does a job, prints a result and stops. Everything you need for this lives in `dart:core` and `dart:io`, so nothing has to be installed.

## Three channels in, three channels out

A running program is connected to a small set of channels by the operating system:

| Channel | Dart name | Direction | Typical use |
| --- | --- | --- | --- |
| arguments | the `main` parameter | in | options and file names typed after the program name |
| standard input | `stdin` | in | data piped from another program or typed by the user |
| standard output | `stdout` | out | the results the program exists to produce |
| standard error | `stderr` | out | warnings and errors, kept apart from the results |
| exit code | `exitCode` | out | a number saying whether the run succeeded |

Keeping results on stdout and complaints on stderr matters because other programs often read stdout and the person reads stderr. If you mix them, a pipeline breaks.

## Arguments

The documentation for `main()` says it returns `void` and can take an optional `List<String>` parameter for arguments. The words you type after the program name arrive in that list, one string per word, already split by your shell:

```dart
void main(List<String> arguments) {
  print(arguments.length);
}
```

If you start it with `dart run tool.dart --shout Ada`, the list holds `['--shout', 'Ada']`. Dart does not interpret them. Deciding that `--shout` is a flag and `Ada` is a name is your job. The next example does it by hand with a loop. Because the lesson runner starts programs without arguments, the example passes fixed lists to a `run` function instead; in a real tool you would call `run(arguments)` from `main`. Separating the logic from `main` also makes it easy to try different inputs.

::example apps/cli-args

Notice that `run` returns an `int`. That number is the exit code, which we come back to below. The value 64 here is a choice the example makes, not something Dart requires.

Hand-written parsing is fine for two or three options. Argument-parsing packages exist, but this lesson does not cover one because we did not read their documentation.

## Standard input

`stdin` is the standard input stream of the process. The API page says it allows both synchronous and asynchronous reads, and that mixing the two is undefined. Pick one style and keep it.

- Synchronous: `stdin.readLineSync()` blocks until a full line is available and returns `null` if the input ended before any byte was read.
- Asynchronous: `Stdin` is a `Stream<List<int>>`, a stream of byte chunks. You decode the bytes into text and split the text into lines with `utf8.decoder` and `LineSplitter`, then loop with `await for`.

The asynchronous form is the one that fits piped data, because it handles input of any size one line at a time. The next program adds numbers read from standard input. It reads from `cli-stdin.stdin`, a file the lesson runner feeds to the program as its input, so the output is the same every time.

::example apps/cli-stdin

Two lines in the input are not numbers. The program skips them and reports them on `stderr`, so the totals on `stdout` stay clean. The recorded run for this example shows standard error separately from standard output.

## Exit codes

When a program ends, it hands a small integer to whoever started it. By convention `0` means success and anything else means failure. In `dart:io` there are two ways to set it:

- Assign to `exitCode`. The documentation says the exit code is global for the Dart VM, that the last assignment from any isolate wins on normal termination, and that the default is 0. The program keeps running, so it can still finish its cleanup.
- Call `exit(code)`. This ends the process immediately. The documentation warns that it does not wait for asynchronous operations to finish nor run `finally` blocks, so using it is "very likely to lose data".

Prefer assigning `exitCode` and letting `main` return. Keep `exit` for the rare case where you must stop at once.

The same page gives platform notes worth knowing. On Linux and macOS a normal exit code is in the range 0 to 255; a value outside it keeps only the lower 8 bits, so `-1` is reported as 255. The Dart executable itself uses 254 for compile-time errors and 255 for a runtime error such as an unhandled exception. That is a reason to avoid 254 and 255 for your own meanings.

A typical tool combines the pieces:

```dart
import 'dart:io';

Future<void> main(List<String> arguments) async {
  if (arguments.isEmpty) {
    stderr.writeln('usage: tool <name>');
    exitCode = 64;
    return;
  }
  stdout.writeln('Hello, ${arguments.first}');
}
```

## Common mistakes

- **Printing errors with `print`.** `print` writes to stdout. Use `stderr.writeln` for messages that are not results.
- **Mixing `readLineSync` with stream reads.** The documentation calls the combination undefined. Choose one.
- **Calling `exit` inside code that still has work to do.** Pending writes can be lost. Set `exitCode` and return instead.
- **Forgetting that arguments are strings.** `--times 2` gives you the text `'2'`. Parse it, and handle a value that is not a number, as the example does with `int.tryParse`.
- **Using exit codes 254 or 255 for your own errors.** The Dart executable already uses them for its own failures.
- **Assuming the user sees stdin prompts.** When input is piped, there is no one to read a prompt; check what your program prints in that case.

## Try it

1. Add a `--lower` flag to `cli-args` that prints greetings in lower case, and a case in the list that uses it.
2. Change `cli-stdin` so it also prints the largest number it saw, and say what it prints when the input holds no numbers.
3. Make a program that sets `exitCode = 2` when stdin contains a line that is not a number, then run it with `dart run` and check the code with `echo $?` in a terminal.
