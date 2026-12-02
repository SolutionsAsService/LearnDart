---
title: "JSON and serialization"
summary: "Turn Dart values into JSON text and back with dart:convert, convert your own classes with toJson and fromJson, and handle bad input."
level: "intermediate"
minutes: 14
order: 3
sources: [{"title":"dart:convert library tour","url":"https://dart.dev/libraries/dart-convert"},{"title":"jsonDecode function","url":"https://api.dart.dev/stable/latest/dart-convert/jsonDecode.html"},{"title":"JsonEncoder class","url":"https://api.dart.dev/stable/latest/dart-convert/JsonEncoder-class.html"},{"title":"JsonCodec class","url":"https://api.dart.dev/stable/latest/dart-convert/JsonCodec-class.html"}]
see_also: ["http-servers-and-clients", "records-and-patterns", "exceptions"]
terms: ["JSON","serialization","decoding","encoding","toJson","fromJson","reviver"]
---

JSON is a plain text format for structured data. Programs written in many languages use it to exchange information, which is why you meet it in files, configuration and web requests. Turning a Dart value into text is called encoding or serializing; turning the text back into Dart values is decoding. Both live in `dart:convert`.

## The two functions

The dart:convert tour describes it this way: decode a JSON string into a Dart object with `jsonDecode()`, and encode a supported Dart object into a JSON string with `jsonEncode()`.

The values JSON can hold map onto Dart types like this:

| JSON | Dart type after `jsonDecode` |
| --- | --- |
| object | `Map<String, dynamic>` |
| array | `List<dynamic>` |
| string | `String` |
| whole number | `int` |
| number with a fraction | `double` |
| `true` / `false` | `bool` |
| `null` | `null` |

The decoded result is typed `dynamic`: the compiler cannot know what the text contained. You get a map or list and look inside it, and when you take a value out you tell the compiler what you expect, with `as` or a pattern. The example below prints the kind of each value in a decoded object, and re-encodes data, including with indentation using `JsonEncoder.withIndent`.

::example apps/json-basics

Things to notice:

- Strings in JSON use double quotes. The documentation points this out for Dart strings that hold JSON.
- Encoding keeps a map's key order, and its output has no spaces unless you ask for them.
- A `reviver` function passed to `jsonDecode` is called once for each parsed value. The API page describes it that way; the example uses it to double every integer.
- A list taken from decoded JSON is a `List<dynamic>`. If you want a `List<String>`, convert it with `.cast<String>()` after checking the data is what you expect, as the example does for `tags`.

## Your own classes

JSON has no classes. A class you write has to be converted to maps and lists, and back. The convention the dart:convert tour describes is that when `jsonEncode` meets an object it does not know how to encode, it calls the object's `toJson()` method. So you give the class two members:

- `toJson()` returns a `Map<String, dynamic>` made only of encodable values.
- A `fromJson` factory constructor takes the decoded map and builds the object.

::example apps/json-classes

`jsonEncode(books)` works on a list of `Book` objects because each one has `toJson()`. On the way back, `fromJson` reads each field with a cast. If the data has the wrong shape, for example `year` is a string, the cast throws a `TypeError`. That is the behaviour you usually want: a clear failure at the boundary rather than a half-valid object later. If you would rather give a friendlier message, check the type first with `is` or a pattern and throw your own exception.

Writing this code by hand is plain and easy to follow, but it grows long when a model has many fields. Tools that generate it exist, but this lesson does not cover them because we did not read their documentation. For a handful of classes, the hand-written version is a perfectly good choice, and it teaches you exactly what the data looks like at each step.

## When the input is not valid

Data from outside your program is untrusted. A decoder reports malformed text by throwing `FormatException`. The encoder reports values it cannot represent with an error of its own. The example tries several broken inputs and prints what happened:

::example apps/json-errors

What the recorded output shows:

- Single quotes, a trailing comma, an empty string and a bare word are all rejected with a `FormatException`. Its `message` tells you something went wrong but not where in a form you should parse; use it for logging, not logic.
- A `DateTime` is not a JSON type. `jsonEncode` fails unless you supply a `toEncodable` function. Here the function converts it to an ISO 8601 string, which is a common convention and one that your reader has to know about, because JSON itself says nothing about dates.
- A map with an `int` key fails too. JSON object keys are strings.

Always catch `FormatException` around `jsonDecode` on input you did not write. The exceptions lesson covers `try` and `on` in more detail.

## Common mistakes

- **Trusting the shape.** `data['name']` on a decoded value compiles, but it fails at run time if `data` is a list or the key is missing. Check, or cast and handle the error.
- **Assuming one number type.** In the example `36` decodes as an `int` and `9.5` as a `double`. If a field might be written either way, handle both.
- **Expecting dates, sets or enums to encode by themselves.** Convert them yourself, for example with a `toEncodable` function.
- **Forgetting that `toJson` must return encodable values.** Maps, lists, strings, numbers, booleans and `null`, or objects that themselves have `toJson`.
- **Printing a decoded map to show JSON.** `print(map)` gives Dart's format, `{a: 1}`, without quotes. Use `jsonEncode` to produce JSON text.

## Try it

1. Add a `publisher` field that may be `null` to `Book`, and make both `toJson` and `fromJson` handle it.
2. Write a function `int? readAge(String source)` that returns `null` instead of throwing when the text is not valid JSON or has no integer `age`.
3. Encode a `Set<int>` with `jsonEncode`, see what happens, and fix it with `toEncodable`.
