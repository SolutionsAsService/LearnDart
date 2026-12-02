---
title: "Compilation targets"
summary: "Compile one Dart program to a native executable, a snapshot, JavaScript or WebAssembly, and know which behaviours can differ between those targets."
level: "intermediate"
minutes: 16
order: 4
sources: [{"title":"dart compile","url":"https://dart.dev/tools/dart-compile"},{"title":"Numbers in Dart","url":"https://dart.dev/resources/language/number-representation"},{"title":"Libraries & imports","url":"https://dart.dev/language/libraries"},{"title":"dart: The Dart command-line tool","url":"https://dart.dev/tools/dart-tool"},{"title":"Dart overview","url":"https://dart.dev/overview"}]
see_also: ["libraries-and-imports","the-dart-command","strings-and-numbers","install-and-run"]
terms: ["JIT","AOT","snapshot","kernel","executable","conditional import","environment declaration"]
---

Until now you have run programs with `dart run`. That is one way to execute Dart, and it is the one you use while you develop. `dart compile` turns the same source into other forms: a standalone executable, a module for the Dart runtime, JavaScript, or WebAssembly. Which one you pick decides where the program can run, and it can decide what a few expressions print.

This lesson does not compare speed or size; nothing here measures either. It shows what each command produced, what each output needs in order to run, and where the behaviour of one program really did differ between targets when I ran it.

Every shell block below is real output from Dart SDK 3.14.2 compiling the `hello_cli` project that `dart create -t console` makes (it prints `Hello world: 42!`). Absolute paths on my machine are replaced with `...`.

## Run without compiling: the JIT

`dart run` does not need a separate compile step. The documentation says it uses the Dart VM's just-in-time (JIT) compiler, and calls that especially useful during development. The compile subcommands exist for when you want something to hand to a user or a server.

## The subcommands

`dart compile --help` lists six:

```sh
$ dart compile --help
Available subcommands:
  js             Compile Dart to JavaScript.
  jit-snapshot   Compile Dart to a JIT snapshot.
  kernel         Compile Dart to a kernel snapshot.
  exe            Compile Dart to a self-contained executable.
  aot-snapshot   Compile Dart to an AOT snapshot.
  wasm           Compile Dart to a WebAssembly/WasmGC module.
```

The documentation's table says what each one produces and what is inside:

| Subcommand | Output | What the documentation says about it |
| --- | --- | --- |
| `exe` | self-contained executable | machine code for one architecture plus a small Dart runtime |
| `aot-snapshot` | AOT module | machine code for one architecture, without a runtime |
| `jit-snapshot` | JIT module | intermediate representation plus what ran in a training run, architecture-specific |
| `kernel` | kernel module | a portable intermediate form |
| `js` | JavaScript | a `.js` file and a source map |
| `wasm` | WebAssembly | a `.wasm` module, a companion `.mjs` runtime and a source map |

"AOT" means ahead of time: the machine code is made before the program starts, rather than while it runs.

## Native: exe, aot-snapshot, kernel

Compile and run the executable. It needs no `dart` command to run:

```sh
$ dart compile exe bin/hello_cli.dart -o o/app
Generated: .../o/app
$ ./o/app
Hello world: 42!
```

The AOT snapshot has no runtime inside it, so you run it with `dartaotruntime`, which the SDK provides:

```sh
$ dart compile aot-snapshot bin/hello_cli.dart -o o/app.aot
Generated: .../o/app.aot
$ dartaotruntime o/app.aot
Hello world: 42!
```

The documentation says AOT modules are specific to the architecture they were compiled on: one built on macOS runs on macOS only. It also says `exe` and `aot-snapshot` have known limitations, including no support for `dart:mirrors` and `dart:developer`, and they do not run build hooks. For cross-compilation, `exe` accepts `--target-os=linux` and a `--target-arch` of `arm`, `arm64`, `riscv64` or `x64`, and the documentation says Linux is the only target operating system. I compiled with `--target-os linux --target-arch arm64` on this x64 Linux machine and it printed `Generated:`. I could not run the result here, so I cannot say more.

The kernel module is portable, and `dart run` accepts it:

```sh
$ dart compile kernel bin/hello_cli.dart -o o/app.dill
Compiling bin/hello_cli.dart to kernel file o/app.dill.
$ dart run o/app.dill
Hello world: 42!
```

I also tried `dart compile jit-snapshot bin/hello_cli.dart -o app.jit`. It printed `Compiling bin/hello_cli.dart to jit-snapshot file bin/hello_cli.jit.` and ran the program for its training run, but the file it wrote was `bin/hello_cli.jit`, not the name I passed with `-o`, and `dart run app.jit` then failed with `Could not find package ...`. I got the same result with `-o o/x.jit`, although `dart compile jit-snapshot --help` lists `-o`. Check where the file lands on your version.

## Web: js and wasm

```sh
$ dart compile js bin/hello_cli.dart -o o/app.js
$ ls o/app.js*
o/app.js  o/app.js.deps  o/app.js.map
$ dart compile wasm bin/hello_cli.dart -o o2/app.wasm
Generated wasm module 'o2/app.wasm', and JS init file 'o2/app.mjs'.
$ ls o2
app.mjs  app.support.js  app.wasm  app.wasm.map
```

The compile step printed one summary line, which I left out. The JavaScript output can be run by a JavaScript engine. I ran it with Node. The `wasm` output is a module plus a JavaScript file that loads it. The generated `app.mjs` exports a `compile` function, and I wrote a small Node script around it that reads the `.wasm` bytes, calls `compile`, instantiates the module and calls `invokeMain()`. The `dart compile` page does not give that script, so treat mine as one way that worked in this case, not as the documented way to deploy:

```js
import { readFile } from 'node:fs/promises';
import { compile } from './app.mjs';
const app = await compile(await readFile('./app.wasm'));
const m = await app.instantiate({});
m.invokeMain();
```

It printed `Hello world: 42!`. The documentation recommends the `webdev` tool for building web apps rather than running the compiler directly. For the options and what each `-O` level does, run `dart compile js -hv` or `dart compile wasm --help`.

## Choosing code by target: conditional exports

A library can pick a different implementation depending on which core libraries exist. The `platform.dart` library in this track's package does that with a conditional export:

```dart
export 'platform/stub.dart'
    if (dart.library.io) 'platform/native.dart'
    if (dart.library.js_interop) 'platform/web.dart';
```

The compiler checks the conditions in order and uses the first that is true. Each of the three files defines `platformName()`. First on the VM:

::example tooling/platform_check

Then the same file compiled for the web targets and run with Node:

```sh
$ dart compile js platform_check.dart -o pc.js
$ node pc.js
web: dart:js_interop is available, dart:io is not
starts with "native": false
$ dart compile wasm platform_check.dart -o pc.wasm
$ node run.mjs
web: dart:js_interop is available, dart:io is not
starts with "native": false
```

One source file, three compile-time choices, no `if` at runtime. The `dart.library.io` and `dart.library.js_interop` names also work in `bool.fromEnvironment`, which you will see in the next example.

## Numbers can differ

The numbers page says that Dart has two kinds of target, native and web, and that on the web both `int` and `double` use one JavaScript number representation, a 64-bit floating-point value. Native `int` is a 64-bit signed integer. The page says behaviour that differs is platform specific and might change. This program prints some of the expressions it lists:

::example tooling/number_differences

That is the VM. The same file compiled with `dart compile js` and run with Node printed this:

```sh
$ node nd.js
dart:js_interop available: true
2
5
true
9007199254740992
```

And compiled with `dart compile wasm` and run through a script like the one above:

```sh
$ node run.mjs
dart:js_interop available: true
2.0
5.0
false
9007199254740994
```

The JavaScript build printed `2` for the double `2.0`, `identical(1.0, 1)` was `true`, and the large integer plus one lost its last digit. Each of those matches a row in the numbers page, which lists `identical(1.0, 1)` as `false` native and `true` web, and says integers lose precision past 53 bits on the web. The WebAssembly build printed what the VM did for these four lines. The numbers page only describes "native" and "web" in its tables, so I will not claim more about WebAssembly than what I saw here.

The compiler also protects you from one case at compile time. When I wrote the literal `9007199254740993` and compiled to JavaScript, it refused:

```sh
Error: The integer literal 9007199254740993 can't be represented exactly in JavaScript.
  print(9007199254740993);
        ^^^^^^^^^^^^^^^^
Error: Compilation failed.
```

That is why the example builds the value with `int.parse` instead.

## Common mistakes

- **Testing on the VM only, then shipping to the web.** Run the compiled output on every target you ship, especially if your code does arithmetic on large integers or checks `is int` and `identical`.
- **Copying a native executable to another operating system or architecture.** An `exe` is for one architecture. Use the cross-compilation flags and check that the target is Linux.
- **Expecting `dart:io` on the web.** The web build printed that it has `dart:js_interop` and not `dart:io`. Put the web-specific code behind a conditional import.
- **Forgetting that `-D` values are fixed at compile time.** For `compile`, you pass them to the compile command.
- **Assuming `jit-snapshot -o` wrote where you asked.** See the note above.

## Try it

1. Compile `hello_cli` with `exe`, `aot-snapshot` and `kernel`, and list the three files. Which ones run without the `dart` command?
2. Add a fourth condition to `platform.dart`, such as `dart.library.ffi`, and compile for the VM. Which implementation do you get, and why?
3. Compile `number_differences.dart` to JavaScript with `-O2` and compare the output with the run above.
