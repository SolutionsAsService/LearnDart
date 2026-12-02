---
title: "The dart command"
summary: "Use the dart command to create, run, format, fix, analyze and document a project, and read its help to find a subcommand you have not used yet."
level: "beginner"
minutes: 14
order: 1
sources: [{"title":"dart: The Dart command-line tool","url":"https://dart.dev/tools/dart-tool"},{"title":"dart run","url":"https://dart.dev/tools/dart-run"},{"title":"dart format","url":"https://dart.dev/tools/dart-format"},{"title":"dart fix","url":"https://dart.dev/tools/dart-fix"},{"title":"dart doc","url":"https://dart.dev/tools/dart-doc"},{"title":"dart create","url":"https://dart.dev/tools/dart-create"}]
see_also: ["install-and-run","packages-and-pub","compilation-targets","analyzer-and-lints"]
terms: ["subcommand","dart run","dart format","dart fix","environment declaration","exit code"]
---

Everything you do with Dart outside your editor goes through one program: `dart`. The documentation calls it the command-line interface to the Dart SDK. It is the same program whether you downloaded the Dart SDK on its own or got it inside the Flutter SDK. This lesson tours it. You do not need to memorise the subcommands. You need to know that they exist, that each one has its own `--help`, and which ones you will reach for every day.

Everything shown below in a shell block was produced by running the real command with Dart SDK 3.14.2 in a scratch directory. Where a program printed an absolute path to my machine, that part is replaced with `...`.

## Ask the tool what it can do

Run `dart --help`. This is the list it printed under "Available commands":

```sh
$ dart --help
Available commands:

Global
  install     Install or upgrade a Dart CLI tool for global use.
  installed   List globally installed Dart CLI tools.
  uninstall   Remove a globally installed Dart CLI tool.

Project
  build       Build a Dart application including code assets.
  compile     Compile Dart to various formats.
  create      Create a new Dart project.
  pub         Work with packages.
  run         Run a Dart program from a file or a local or remote package.
  test        Run tests for a project.

Source code
  analyze     Analyze Dart code in a directory.
  doc         Generate API documentation for Dart projects.
  fix         Apply automated fixes to Dart source code.
  format      Idiomatically format Dart source code.
  migrate     Migrate Dart packages to newer SDK versions.

Tools
  devtools    Open DevTools (optionally connecting to an existing application).
  info        Show diagnostic information about the installed tooling.
```

The tool grouped them for you. For help on one command, either add `--help` after it (`dart format --help`) or write `dart help format`. The dart.dev page for the tool also lists each command with a link to its own page, so the program and the website describe the same set.

## Create and run a project

`dart create` makes a new directory with a working program in it. The `-t console` option picks the "console" template. This is what it listed for me with `--no-pub` (which skips the first `dart pub get`):

```sh
$ dart create -t console --no-pub hello_cli
  .gitignore
  analysis_options.yaml
  CHANGELOG.md
  pubspec.yaml
  README.md
  bin/hello_cli.dart
  lib/hello_cli.dart
  test/hello_cli_test.dart
```

Then `cd hello_cli`, run `dart pub get` once (the next lessons explain it), and run the program:

```sh
$ dart run
Hello world: 42!
```

With no file name, `dart run` runs the program named after the package. You can also give it a file (`dart run bin/hello_cli.dart`) or the name of a package you depend on. The documentation notes that plain `dart file.dart` also works but says to prefer `dart run`. The rest of this lesson uses `dart run`.

## Arguments, environment declarations and exit codes

Anything after the file name is handed to your program as the list in `main(List<String> args)`. Options that come before the file name are for the tool, not for your program. Mixing the two up is an easy mistake to make. This example prints both its arguments and a value that the tool can supply with `-D`.

::example tooling/command_args

The recorded run above passes nothing, so it prints the default `hello`. From a shell you can pass both kinds of input. Here is what that printed for me, run from the examples directory:

```sh
$ dart run -DGREETING=hi command_args.dart one two
hi, got 2 argument(s): [one, two]
asserts enabled: false
$ dart run --enable-asserts command_args.dart
hello, got 0 argument(s): []
asserts enabled: true
```

`-DGREETING=hi` set an environment declaration: a value fixed when the program starts (or, for `dart compile`, when it is compiled) and read with `String.fromEnvironment`, `bool.fromEnvironment` or `int.fromEnvironment`. The next example reads three of them. Because they are `const`, they cannot change while the program runs.

::example tooling/compile_time_defines

```sh
$ dart run -DMODE=release -DVERBOSE=true -DRETRIES=5 compile_time_defines.dart
mode=release verbose=true retries=5
release branch
```

Notice that `assert` did nothing in the first run and worked after `--enable-asserts`. In the runs above, `dart run` did not enable assertions on its own, so do not rely on an `assert` firing unless you passed the flag.

Programs also read standard input. The site records this one with a small text file as its input; in a terminal you would write `dart run stdin_lines.dart < names.txt`, or type and finish with Ctrl-D.

::example tooling/stdin_lines

Every program ends with an exit code. `0` means success and any other number means failure, which is how shell scripts and build systems decide whether to continue. `dart format --set-exit-if-changed` and `dart analyze` use this to fail a build, as you will see next.

## Keep the code tidy: format, fix, analyze

`dart format` rewrites files into the standard layout, so nobody argues about spacing. Given a deliberately messy file, `--output show` prints the result without writing it:

```sh
$ cat bin/messy.dart
void main(){
var names=['Ada','Grace'];
for(var n in names){print('Hi, $n');}
}
$ dart format --output show bin/messy.dart
void main() {
  var names = ['Ada', 'Grace'];
  for (var n in names) {
    print('Hi, $n');
  }
}
Formatted 1 file (1 changed) in 0.00 seconds.
```

The same flag set I saw in `dart format --help` includes `--set-exit-if-changed`. Run on that file it formatted it and exited with code 1 because something changed; on the second run nothing changed and the exit code was 0:

```sh
$ dart format --set-exit-if-changed bin/messy.dart; echo "exit $?"
Formatted bin/messy.dart
Formatted 1 file (1 changed) in 0.00 seconds.
exit 1
$ dart format --set-exit-if-changed bin/messy.dart; echo "exit $?"
Formatted 1 file (0 changed) in 0.00 seconds.
exit 0
```

`dart analyze` reports problems without running anything, and `dart fix` applies the repairs that have an automatic fix. I switched on one lint rule (`prefer_single_quotes`) in `analysis_options.yaml` and wrote a file with double quotes:

```sh
$ dart analyze
Analyzing hello_cli...

   info - bin/quotes.dart:2:9 - Unnecessary use of double quotes. Try using single quotes unless the string contains single quotes. - prefer_single_quotes
   info - bin/quotes.dart:3:9 - Unnecessary use of double quotes. Try using single quotes unless the string contains single quotes. - prefer_single_quotes

2 issues found.
$ dart fix --dry-run
Computing fixes in hello_cli (dry run)...

2 proposed fixes in 1 file.

bin/quotes.dart
  prefer_single_quotes - 2 fixes
$ dart fix --apply
Computing fixes in hello_cli...
Applying fixes...

bin/quotes.dart
  prefer_single_quotes - 2 fixes

2 fixes made in 1 file.
```

`--dry-run` previews, `--apply` changes your files. Always preview first, and commit before you apply so you can see exactly what changed. The analyzer and lint rules get their own lesson, "Analyzer and lints".

## Generate documentation

`dart doc` turns the `///` comments in your public API into HTML. The documentation says the package must first have its dependencies fetched and must analyze without errors. In my scratch package it ended like this:

```sh
$ dart doc
...
Found 0 warnings and 0 errors.
Documented 1 public library in 7.4 seconds
Success! Docs generated into .../hello_cli/doc/api
```

The output goes to `doc/api` by default, and the package layout page says not to commit that directory.

## Common mistakes

- **Putting program arguments before the file name.** `dart run one two file.dart` hands `one` and `two` to the tool. Tool options go first, your arguments go after the file.
- **Expecting `-D` values to change at runtime.** They are fixed when the program starts; a `const` created from one never changes afterwards.
- **Assuming asserts run.** Pass `--enable-asserts` when you want them. "Assertions and debugging" covers the details.
- **Running `dart fix --apply` on uncommitted work.** You lose the easy way to review what it did.
- **Reading a green `dart format` as a build check.** It only fails the build when you ask it to, with `--set-exit-if-changed`.

## Try it

1. Run `dart help` and then `dart help create`. Find the list of templates it offers and create a project with a template you have not used.
2. Add an `int.fromEnvironment` constant to a program, run it with and without `-D`, and then pass a non-numeric value. Write down what the tool does.
3. Make a file with bad formatting, run `dart format --set-exit-if-changed` in a shell script, and print the exit code with `echo $?` after each run.
