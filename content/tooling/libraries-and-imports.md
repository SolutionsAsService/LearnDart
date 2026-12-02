---
title: "Libraries and imports"
summary: "Split a program across files, choose what each file can see with import, show, hide, as and export, and know what the underscore keeps private."
level: "beginner"
minutes: 15
order: 2
sources: [{"title":"Libraries & imports","url":"https://dart.dev/language/libraries"},{"title":"Package layout conventions","url":"https://dart.dev/tools/pub/package-layout"},{"title":"dart: The Dart command-line tool","url":"https://dart.dev/tools/dart-tool"},{"title":"dart compile","url":"https://dart.dev/tools/dart-compile"}]
see_also: ["packages-and-pub","compilation-targets","classes-and-constructors"]
terms: ["library","import","prefix","export","private","deferred loading","part"]
---

A Dart program of any size lives in more than one file. The language's unit for that is the **library**. The language documentation says every Dart file (plus its parts) is a library, even if it never writes the word `library`. A library is also the unit of privacy: names that start with an underscore (`_`) are visible only inside the library. This lesson shows how libraries find each other and how to control what crosses between them.

The examples run inside a small package called `learndart_tooling`, so there are two kinds of file in it. The files with `main` sit at the top of the package directory and are the programs you run. The files they import sit in a directory called `lib/`. The "Packages and pub" lesson explains that layout. For now, read `package:learndart_tooling/greeting_en.dart` as "the file `lib/greeting_en.dart` in this package".

## Import: three kinds of address

`import` takes one required thing, a URI that names the library. The documentation describes three forms:

- `dart:` for the built-in libraries, such as `import 'dart:math';`.
- `package:` for libraries provided by a package, such as `import 'package:test/test.dart';`.
- A file system path, relative to the importing file.

Inside the package that owns them, the package layout page recommends relative imports for files within `lib/` and `package:` imports when you reach into or out of `lib/`. The programs in this lesson are outside `lib/`, so they use `package:`.

## Prefixes: when two libraries use the same name

Here are two small libraries. Each defines `greet` and `farewell`:

```dart
// lib/greeting_en.dart
String greet(String name) => 'Hello, $name';
String farewell(String name) => 'Goodbye, $name';

// lib/greeting_fr.dart
String greet(String name) => 'Bonjour, $name';
String farewell(String name) => 'Au revoir, $name';
```

If you import both without help, the name `greet` would be ambiguous. Give one of them a prefix with `as`, and refer to its names through the prefix. The documentation's own example does the same with a class called `Element`.

::example tooling/import_forms

The program also used `import 'dart:math' as math;` to keep `max` behind a prefix, and `import 'dart:convert' show jsonEncode;` to bring in one name only. Prefixes are not just for conflicts. They also show readers where a name comes from.

## Show and hide

`show` imports only the names you list. `hide` imports everything except the names you list. From the documentation: `import 'package:lib1/lib1.dart' show foo;` brings in only `foo`, and `import 'package:lib2/lib2.dart' hide foo;` brings in everything but `foo`.

::example tooling/show_and_hide

Here `greet` came from the English library because it was the only one imported with it, and `farewell` came from the French library because `hide greet` removed only one name. Use `hide` to drop a single clashing name; use `show` when you want the import to document exactly what the file depends on.

## Privacy belongs to the library, not the class

Dart has no `private` or `public` keyword. The documentation says the underscore plus the library boundary give a simple configuration mechanism and also help with tree shaking (dead code elimination). The consequence for you is that **privacy is per file** (per library), not per class. Two classes in the same file can read each other's private members. Code in another file cannot name them at all.

Here is the library that the next example imports, `lib/src/shapes.dart`, shortened to the parts that matter:

```dart
abstract class Shape {
  double get area;
  String get name;
  String get label => _format(name, area);   // calls a private function
}

class Square extends Shape {
  // ...
  String get secretNote => 'private to the library: $_hidden';
}

const _hidden = 'only code in shapes.dart can name me';
String _format(String name, double area) => '$name with area ${area.toStringAsFixed(2)}';
String internalHelper() => 'internalHelper from lib/src/shapes.dart';
```

And the public face of the package is `lib/geometry.dart`, which exports only part of it:

```dart
library;

export 'src/shapes.dart' show Circle, Square, Shape;
```

`export` makes the names from another library available to anyone who imports this one. With `show`, the package author chooses the public API, and `internalHelper` stays out of it. A program that imports `geometry.dart` can use `Circle`, `Square` and `Shape`:

::example tooling/library_privacy

When a program tries to use something that is not visible, the analyzer rejects it. I wrote scratch files that tried this and ran `dart analyze` on them. Naming the private constant:

```sh
error - bad_tmp.dart:5:9 - Undefined name '_hidden'. Try correcting the name to one that is defined, or defining the name. - undefined_identifier
```

Calling `internalHelper()` when only `geometry.dart` was imported:

```sh
error - bad_tmp.dart:4:9 - The function 'internalHelper' isn't defined. Try importing the library that defines 'internalHelper', correcting the name to the name of an existing function, or defining a function named 'internalHelper'. - undefined_function
```

Neither message says "private". The analyzer reports the name as undefined, because as far as that file is concerned it does not exist.

The package layout page puts implementation files in `lib/src` and says you should never import from another package's `lib/src` directory, because those files are not part of the public API and may change. The language does not stop you. The convention does.

## Deferred loading

`import ... deferred as name` loads a library only when you ask. You must call `loadLibrary()` through the prefix, and it returns a `Future`.

::example tooling/deferred_import

The documentation is specific about the purpose: deferred loading is for web apps, to cut initial startup time, and it says the `dart` tool does not support deferred loading for targets other than the web. The program above did run on the VM and printed the expected lines, and the `loadLibrary()` call completed without trouble; I did not measure anything else about it. Two rules from the documentation are worth remembering. A deferred library's constants are not constants in the importing file, and you cannot use its types in the importing file. If you need a type from it, move that type into a library both sides import.

## Libraries and the `library` directive

You only need the `library` directive to attach doc comments or annotations to the library itself, as in the shortened `geometry.dart` above. Without one, the library still exists. The language also has `part` and `part of` for splitting one library across files, which is rare in new code; the documentation points to the "Creating packages" guide for when to use it, and for conditional imports and exports. You will see conditional exports at work in the "Compilation targets" lesson.

## Common mistakes

- **Importing two libraries that define the same name without a prefix.** Add `as` to one, or `hide` the clash.
- **Expecting a private class member to be hidden from the same file.** The underscore guards the library boundary, not the class boundary.
- **Importing another package's `lib/src`.** It works until the author reorganises.
- **Forgetting `await` on `loadLibrary()`.** The names are not usable until the future completes.
- **Using a type from a deferred library in the importing file.** The documentation says that is not allowed.

## Try it

1. Add a third greeting library, `greeting_es.dart`, and import all three in one program using two prefixes.
2. Add a public function to `lib/src/shapes.dart` and check that it is invisible to a program that imports only `geometry.dart`. Then add it to the `show` list.
3. Write a program that imports `heavy.dart` normally instead of `deferred as`, and describe what changes in how you call it.
