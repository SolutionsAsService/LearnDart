---
title: "Hello, Dart"
summary: "Read and write a first Dart program: main, statements, comments, print and string interpolation."
level: "beginner"
minutes: 9
order: 3
sources: [{"title":"Functions: the main() function","url":"https://dart.dev/language/functions"},{"title":"Built-in types: strings","url":"https://dart.dev/language/built-in-types"},{"title":"Dart tutorial","url":"https://dart.dev/tutorials/server/get-started"},{"title":"Variables","url":"https://dart.dev/language/variables"}]
see_also: ["variables-and-types","strings-and-numbers"]
terms: ["main","statement","expression","print","interpolation","comment"]
---

The shortest useful Dart program has one function called `main` and one line that prints text. This lesson reads that program closely, then adds the pieces most programs have: other functions, variables and comments.

## The smallest program

::example start/hello_basic

Three things to notice.

- **`void main()`** is the entry point. The functions documentation says every app must have a top-level `main()` function, that it returns `void`, and that it has an optional `List<String>` parameter for arguments. Execution starts there.
- **`print(...)`** takes any object. The API documentation says that on native platforms the object is converted to a string, terminated by a line feed and written to stdout. You can pass it a string, as in the first two lines, or any other value, as in the third line, which prints `3`.
- **`;`** ends each statement. Braces `{ }` group the statements of a function body.

`1 + 2` is an **expression**: it evaluates to a value. `print(1 + 2);` is a **statement**: it does something. Dart code is made of statements that contain expressions.

## What print shows

`print` converts what you give it to a string. The built-in types page describes the same step for string interpolation: to get the string that corresponds to an object, Dart calls the object's `toString()` method. In practice any value can be printed.

::example start/hello_printing

Look at the details. The value `null` prints as the word `null`. A list prints with square brackets and a map with braces, and their strings are not quoted. `\t` and `\n` are escape sequences for a tab and a new line. A string that starts with `r` is a raw string, where, in the words of the built-in types page, not even `\n` gets special treatment.

## A program with more than `main`

Real programs are made of several functions and values. This one has a constant, a helper function, a local variable and two kinds of comment.

::example start/hello_structure

Reading it from the top:

- `const greeting = 'Hello';` is a top-level constant. Any code in the file can use it.
- `String shout(String text) => text.toUpperCase();` is a function that takes one `String` and returns one. The `=>` form is a shorthand for a body with a single expression. The functions page says it is a shorthand for `{ return expr; }`.
- Inside `main`, `var who = 'world';` declares a local variable. The type `String` is inferred.
- `'$greeting, $who!'` is a string with **interpolation**. A `$` followed by a name puts that variable's value into the string. For anything more than a name, use braces, as in `${text.toUpperCase()}`.
- `//` starts a comment that runs to the end of the line. `/* ... */` can span lines.

We checked by running a small file that `main` can call a top-level function written below it, so you do not have to define helpers before `main`.

## Run, change, run

The quickest way to learn is to change a program and run it again. From the previous lesson you know the command:

```sh
dart run hello.dart
```

The Dart tutorial on dart.dev uses this same approach: it starts with creating a blank Dart application and builds it up in steps, with a command-line app as the running project. You can follow it after this course, or alongside it.

## Layout and formatting

Braces, not indentation, group statements in Dart, so layout does not change what a program means. Layout still matters for readers. The `dart` tool has a `format` subcommand, listed on the tool's page as the command that formats Dart source code (`dart format <DIRECTORY|DART_FILE>`). Try it on one of the examples once you have the SDK installed.

## Reading error messages

When your program does not compile, `dart run` prints an error that names the file, the line and the column, and gives a message. Read the first one first, since later messages can follow from it. The analyzer, which the reliable track covers, reports the same problems in your editor before you run anything.

A minimal example of a compile error is calling a function that does not exist:

```dart
void main() {
  printt('typo');
}
```

With the SDK used for this course, `dart run` printed `Error: Method not found: 'printt'.` pointing at line 2, column 3, and exited with a non-zero code (254). We do not add it as an example, because a program that does not compile has no output to record.

## Common mistakes

- **Forgetting the semicolon.** Every statement needs one, including the last line of a block.
- **Using the wrong quotes in a string.** A string that opens with `'` must close with `'`. Use `"` when the text contains an apostrophe, or escape it as `\'`.
- **Writing `$` where you meant a dollar sign.** In a normal string, `$name` is interpolation. To print a literal `$`, escape it as `\$`, or use a raw string.
- **Mixing up `print` and a return value inside a function.** A function that must hand a value to its caller uses `return`, or `=>`. Printing inside the function does not give the value back.
- **Naming the entry point something else.** The documentation says every app must have a top-level `main()` function. Rename it and the program has no starting point.

## Try it

1. Change `hello_structure` so `who` is your name, and add a third `print` that joins the greeting and the name with `+` instead of interpolation.
2. Write a function `triple` that takes an `int` and returns it times three, then print `triple(14)`.
3. Add a `/* ... */` comment around one of the `print` lines in `hello_basic` and check that it no longer prints.
