---
title: "Strings and numbers"
summary: "Write string literals and interpolation, use common String methods, and work with int and double without surprises."
level: "beginner"
minutes: 14
order: 1
sources: [{"title":"Built-in types","url":"https://dart.dev/language/built-in-types"},{"title":"String class (API)","url":"https://api.dart.dev/stable/latest/dart-core/String-class.html"},{"title":"num class (API)","url":"https://api.dart.dev/stable/latest/dart-core/num-class.html"},{"title":"int class (API)","url":"https://api.dart.dev/stable/latest/dart-core/int-class.html"},{"title":"StringBuffer class (API)","url":"https://api.dart.dev/stable/latest/dart-core/StringBuffer-class.html"}]
see_also: ["variables-and-types","control-flow"]
terms: ["string interpolation","raw string","UTF-16 code unit","int","double","num"]
---

Text and numbers are in almost every program. Dart's `String` type holds text, and its `int` and `double` types hold numbers. Both have a handful of rules that are worth learning once.

## String literals

The built-in types page says you can create a string with either single or double quotes. Use whichever lets you avoid escaping: `'It\'s'` needs a backslash, while `"it's"` does not.

You put the value of an expression inside a string with `${expression}`. When the expression is just a name, the braces can be left out. Dart calls the object's `toString()` to get the text. Adjacent literals are joined, and so is `+`. A triple quote starts a multi-line string, and an `r` before the opening quote makes a raw string, in which, as the page puts it, not even `\n` gets special treatment.

::example language/strings_basics

The last line uses two escapes the page describes: `\uXXXX` for a code point written with four hex digits, and `\u{...}` with braces for more or fewer digits.

## What a String contains

The page says a Dart string holds a sequence of UTF-16 code units, and the API page for `String` says the same. Strings are immutable: the API documentation says you cannot change a string, though you can build new ones from it. Two strings are equal under `==` when they hold the same sequence of code units.

That has a consequence for characters outside the basic range. A `String.length` counts code units, not what a reader sees as characters.

::example language/strings_unicode

The heart is one code unit, so its length is 1. The grin emoji is stored as two code units (a surrogate pair), so its length is 2, though it is one code point, which `runes` reports as `1f606`. The built-in types page adds that, to work with user-perceived characters (grapheme clusters), you use the `characters` package, and its example shows that taking the last code unit of a string that ends in a flag emoji gives an unreadable result. We do not use that package here because it is outside the SDK libraries.

## Common String methods

The `String` API has many methods. These are the ones you will use most.

| Method | What it does |
| --- | --- |
| `trim()` | removes leading and trailing whitespace |
| `toUpperCase()`, `toLowerCase()` | change case |
| `contains(x)`, `startsWith(x)`, `endsWith(x)` | test for text |
| `replaceAll(from, to)` | replaces every match |
| `split(pattern)` | returns a list of parts |
| `substring(start, end)` | slices by index |
| `padLeft(width, pad)`, `padRight(width, pad)` | pad to a width |

::example language/strings_methods

Each call returns a new string. Nothing here modified `text`. `'ab' * 3` repeats a string. When you build a long string in a loop, the `StringBuffer` class collects pieces with `write` and gives you the result with `toString()`, and the API says the pieces are concatenated into a single string only when `toString` is called.

## int, double and num

The built-in types page says Dart numbers come in two flavors. An `int` is an integer no larger than 64 bits depending on the platform: on native platforms values range from -2^63 to 2^63 - 1, and on the web they are JavaScript numbers, from -2^53 to 2^53 - 1. A `double` is a 64-bit IEEE 754 floating-point number. Both are subtypes of `num`, which has the basic operators and methods such as `abs`, `ceil` and `floor`.

A literal with a decimal point or an exponent is a `double`. An integer literal is converted to a double when the context needs one, so `double z = 1;` is the same as `1.0`. You can also write `1_000_000`: the page's version note says digit separators require a language version of at least 3.6.

::example language/numbers_basics

Read the output carefully:

- `a + b` with an `int` and a `double` gives a `double`, so `9.0`.
- `/` always returns a `double`, so `7 / 2` is `3.5`. The API lists `operator /` as returning `double`. Integer division is `~/`, which gives `3`.
- `%` is described in the API as Euclidean modulo, which is why `-7 % 3` printed `2`. The `remainder` method is documented as the remainder of truncating division, and `(-7).remainder(3)` printed `-1`. Choose `%` when you want a result in `0..n-1`, as for wrapping an index.
- `1.42e5` printed `142000.0`, because it is a `double`.

## Converting and rounding

Turn text into a number with `int.parse` and `double.parse`, and a number into text with `toString()` and `toStringAsFixed`. In our run, `int.parse('x')` threw a `FormatException`. The `tryParse` variants return `null` instead, which makes them the better choice for input you do not control.

::example language/numbers_parse_round

Things the output shows:

- `int.tryParse('forty')` is `null`. `int.tryParse('0x1F')` is `31`: the API says `parse` accepts a possibly signed integer literal, and a hexadecimal literal counts.
- `2.5.round()` printed `3` and `(-2.5).round()` printed `-3`. In our run, halves round away from zero. The API says `round` gives the integer closest to the number.
- `0.1 + 0.2` printed `0.30000000000000004`. That is how binary floating point works, not a Dart bug. Compare doubles with a tolerance, as the example does with `1e-9`.
- `0 / 0` is `NaN`, and `1 / 0` is `Infinity`. Test `NaN` with `isNaN`, since the built-in types page uses that as its example of checking a number.

## Common mistakes

- **Using `length` as a character count.** It counts UTF-16 code units. Emoji and some accented text can differ from what you see.
- **Expecting `/` to give an `int`.** It gives a `double`. Use `~/` for integer division.
- **Comparing doubles with `==` after arithmetic.** Use a tolerance.
- **Parsing user input with `parse` and no handler.** It throws on bad input. Use `tryParse` and handle `null`.
- **Building strings with `+` in a long loop.** It works, but `StringBuffer` is made for it.
- **Writing `'$a.b'` and expecting a property.** Interpolation without braces takes only the name. For `a.b`, write `'${a.b}'`.

## Try it

1. Print the `length` and `codeUnits` of `'caf\u00e9'` and of `'cafe\u0301'`. Both look like "café" when printed. Explain the difference.
2. Use `padLeft` to print the numbers 1 to 10 right-aligned in a column of width 3.
3. Read `'12'`, `'3.5'`, `'x'` with `num.tryParse` and print what each gives.
