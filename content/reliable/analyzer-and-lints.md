---
title: "The analyzer and lints"
summary: "Run dart analyze, read what it reports, configure it with analysis_options.yaml, choose lint rule sets, and silence a diagnostic on purpose."
level: "beginner"
minutes: 13
order: 3
sources: [{"title":"Customizing static analysis","url":"https://dart.dev/tools/analysis"},{"title":"Linter rules","url":"https://dart.dev/tools/linter-rules"},{"title":"unawaited function (dart:async)","url":"https://api.dart.dev/stable/dart-async/unawaited.html"},{"title":"Asynchronous programming","url":"https://dart.dev/language/async"}]
see_also: ["assertions-and-debugging", "exceptions", "type-promotion"]
terms: ["static analysis", "analyzer", "lint", "analysis_options.yaml", "strict-casts", "ignore comment", "severity"]
---

The **analyzer** reads your code without running it and reports problems. The Dart documentation calls this static analysis: it lets you find problems before executing a single line, which helps prevent bugs and keeps code in line with style guidelines. Your editor uses it to underline mistakes, and `dart analyze` runs it on the command line.

## Running dart analyze

From the folder of a package or a single file, run:

```text
dart analyze
```

Each result has a **severity**, a location, a message and the name of the diagnostic. The documentation describes three severities:

| Severity | Meaning | Example name |
| --- | --- | --- |
| error | Analysis fails | `argument_type_not_assignable` |
| warning | Does not fail analysis unless the analyzer is told to treat warnings as errors | `unused_local_variable` |
| info | Informational, does not fail analysis | `empty_statements` |

The sample file below was written to trigger several diagnostics at once. It was analyzed with the options file shown in the next section, and the results are the real output of the SDK this site uses (Dart 3.14.2):

```dart
import 'dart:convert';

void foo(List<String> lines) {}

Future<void> save() async {}

void main() async {
  var count = 0;
  if (count < 10) ;
  count++;
  foo(jsonDecode('["a"]'));
  List numbers = [1, 2, 3];
  save();
  var unused = 5;
  print(numbers);
}
```

```text
  error - bad.dart:11:7 - The argument type 'dynamic' can't be assigned to the parameter type 'List<String>'. - argument_type_not_assignable
warning - bad.dart:12:3 - The generic type 'List<dynamic>' should have explicit type arguments but doesn't. - strict_raw_type
warning - bad.dart:14:7 - The value of the local variable 'unused' isn't used. - unused_local_variable
   info - bad.dart:9:19 - Unnecessary empty statement. - empty_statements
   info - bad.dart:12:3 - Local variables should be final. - prefer_final_locals
   info - bad.dart:13:3 - Missing an 'await' for the 'Future' computed by this expression. - unawaited_futures
   info - bad.dart:14:3 - Local variables should be final. - prefer_final_locals
```

(The messages are shortened here; the tool also prints a "Try ..." hint after each one.) Without the options file, the same code reports only the `unused_local_variable` warning: the stricter findings come from configuration.

The exit code tells scripts what happened. In the runs made for this lesson, a package with an error exited with 3, one with only a warning exited with 2, and one with only an info exited with 0. Adding `--fatal-infos` made the info-only package exit with 1. The output of `dart analyze --help` lists `--fatal-infos` and `--[no-]fatal-warnings`, and marks the second as on by default. The severity names in the table come from the documentation, and the example diagnostics are the ones this SDK reported for the sample.

## The analysis options file

You configure the analyzer with a file named `analysis_options.yaml` at the root of the package, next to `pubspec.yaml`. If the analyzer does not find one there, it walks up the directory tree looking for one, and if there is none it uses standard checks. The file used for the output above was:

```yaml
include: package:lints/recommended.yaml

analyzer:
  language:
    strict-casts: true
    strict-raw-types: true

linter:
  rules:
    - unawaited_futures
    - prefer_final_locals
```

The three common top-level entries, as the documentation describes them:

- `include:` imports shared options from another file or package. Local options win over included ones.
- `analyzer:` customizes the checks: stricter type modes, excluded files, ignored rules, changed severities.
- `linter:` turns individual lint rules on or off.

YAML is sensitive to whitespace: use two spaces per level and never tabs.

## Stricter type checking

Dart's type system is lenient in places so that code is easy to write. Three language modes make the analyzer stricter, and all three default to `false`:

- `strict-casts` stops implicit casts from `dynamic`. In the sample, `jsonDecode` returns `dynamic`, so passing it to a `List<String>` parameter is an error under this mode. Without it, the same call compiles and may fail at run time.
- `strict-inference` reports places where the type system would silently fall back to `dynamic`.
- `strict-raw-types` reports a generic type written without type arguments, such as `List numbers`, which is really `List<dynamic>`.

This example shows what the strict mode is protecting you from. The first cast is explicit and succeeds; the second succeeds in the analyzer but fails when it runs:

::example reliable/static_vs_runtime

The analyzer is quiet about this file, and the wrong cast is only detected when the program executes. That is the gap between the analyzer and testing: it reports what the types can prove, nothing more. [Tests](testing-with-package-test) cover the rest.

## Lints and rule sets

A **lint** is a rule about style or likely mistakes. Lints can produce false positives and do not all agree with each other, the linter-rules page warns, so start from a curated set rather than choosing rules one by one. The `lints` package provides two sets: **core**, which flags critical issues and is used when pub.dev scores packages, and **recommended**, a superset that adds more checks and style. Flutter projects use `flutter_lints` instead, a superset of recommended.

To use a set, add the package as a dev dependency with `dart pub add --dev lints` and include it in `analysis_options.yaml`. You can then enable more rules in a list under `linter: rules:`, or switch off an inherited one by using the map form:

```yaml
linter:
  rules:
    avoid_shadowing_type_parameters: false
    await_only_futures: true
```

The documentation notes that you cannot mix the list and map forms in one `rules` entry.

Lints often encode habits you have seen in this track. `unawaited_futures` reports the un-awaited call to `save()` above; the fix is to `await` it, or, if you mean to ignore the result, to wrap it in `unawaited(...)` from `dart:async`, which the API documentation says has no effect except to tell the lint you did it on purpose:

::example reliable/lint_friendly

## Silencing a diagnostic on purpose

Sometimes the analyzer is right in general and wrong for one line. You can suppress a non-error diagnostic:

- with `// ignore: name` on the line above, or at the end of the line;
- with `// ignore_for_file: name` anywhere in the file, which covers the whole file and is useful for generated code;
- with `errors: name: ignore` in the options file to ignore a rule everywhere.

A comma-separated list silences several names. You can also change severity under `analyzer: errors:`; the documentation's example sets `invalid_assignment: warning`, `missing_return: error` and `dead_code: info`.

::example reliable/ignore_comments

Without its two ignore comments, this file reports `dead_code` for the print after the `return` and `unused_local_variable` for `scratch`. With them, analysis is clean. Treat an ignore comment as a note to the next reader: say why the code is still right.

## Common mistakes

- **Assuming the default settings catch everything.** Without an options file you only get the standard checks. Add a rule set.
- **Ignoring infos forever.** They do not fail analysis, so they pile up. Decide which ones your team enforces and use `--fatal-infos` in CI.
- **Putting `analysis_options.yaml` in the wrong place.** It belongs at the package root; the analyzer searches upward if it is missing.
- **Mixing list and map syntax under `rules:`.** YAML does not allow it.
- **Suppressing instead of fixing.** An `ignore_for_file` hides every future occurrence in that file too.
- **Treating a clean analysis as proof the program is correct.** The analyzer cannot see wrong logic or a failed run-time cast.

## Try it

1. Create a small package with the options file from this lesson, paste in the sample code and run `dart analyze`. Fix the diagnostics one at a time.
2. Turn off `prefer_final_locals` with the map syntax and confirm both of its reports disappear.
3. Add `strict-inference: true` and write a line that makes it report something, such as an empty map literal with no type.
