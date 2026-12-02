---
title: "Collection literals"
summary: "Build lists, sets and maps with spread, if, for and null-aware elements instead of loops that call add, and know how literal types are inferred."
level: "intermediate"
minutes: 14
order: 2
sources: [{"title":"Collections","url":"https://dart.dev/language/collections"},{"title":"Generics","url":"https://dart.dev/language/generics"},{"title":"The Dart type system","url":"https://dart.dev/language/type-system"}]
see_also: ["lists-sets-and-maps","generics"]
terms: ["collection literal","spread element","if element","for element","null-aware element","map entry"]
---

## Elements, not just values

A collection literal such as `[1, 2, 3]` is made of **elements**. The language documentation says that when the program runs, each element is evaluated and produces zero or more values that go into the new collection. Plain values are the simplest elements. The other kinds let you build a collection in one expression, with no temporary variable and no `add` calls:

| Element | Syntax | Adds |
| --- | --- | --- |
| expression | `x` | one value |
| map entry | `k: v` | one key-value pair |
| spread | `...c` | every element of `c` |
| null-aware spread | `...?c` | every element of `c`, or nothing if `c` is null |
| null-aware element | `?x` | `x`, unless it is null |
| if | `if (test) e` | `e` when the test is true; with `else`, one of two elements |
| for | `for (var i in c) e` | `e` once per iteration |

## Spread

The spread element iterates a sequence and inserts every value into the surrounding collection. The expression can be anything that implements `Iterable`. For a map literal, spreading a map copies its entries.

Because of null safety, you cannot spread a value that might be null with plain `...`. The documentation shows that this is a compile-time error for a nullable parameter. Use `...?` and a null collection contributes nothing:

```dart
List<String> buildCommandLine(String exe, List<String> options,
    [List<String>? extraOptions]) {
  return [exe, ...options, ...?extraOptions];
}
```

Note one detail from the documentation: if the collection itself is not null but contains null elements, those nulls are still added.

## If and for elements

An **if element** conditionally adds an element, and may have an `else`. A **for element** repeats an inner element. They can be combined and nested, which the documentation calls "a powerful alternative to list comprehensions in other languages".

::example collections/literal_elements

Read the result lines against the code. `if (loggedIn) ...['Settings', 'Help']` combines an if element with a spread, and the documentation notes this is a common idiom. The `evens` list nests an if inside a for. The last `pairs` and `letters` literals show the same syntax in a map and a set literal.

An if element can also use a pattern with `case`: `if (data case int i) 'Data is an integer: $i'`. This only adds the element when the value matches the pattern, and it binds a variable you can use in the element.

## Null-aware elements

A null-aware element, written `?expression`, adds the value only if it is not null. In a map entry you can make the key null-aware, the value null-aware, or both. The documentation states that null-aware elements require a language version of at least 3.8. Compare `['out', ?name, ?nothing]` with `['out', name, nothing]` in the output below: the first has two elements, the second has a `null` in it.

::example collections/null_aware_elements

## What type does a literal get?

Dart infers the element type of a literal from its contents, or from the context where it is used. You can also write the types yourself: `<String>[]` for a list or set, and `<String, int>{}` for a map. The generics documentation shows `var pages = <String, String>{...}`.

::example collections/literal_types

Four points to take from the output:

- A `{}` with no type arguments and no context is a `Map` (the Collections page says it creates `Map<dynamic, dynamic>`). To get an empty set, write `<int>{}` or declare the variable as a `Set`.
- A literal of mixed element types is inferred with a type that covers them, such as `List<Object>` for an `int`, a `String` and a `double`. The type-system page says that when inference lacks enough information it falls back to `dynamic`.
- Writing a type such as `List<Object?>` yourself allows `null` elements.
- Two `const` literals with the same contents are the same object, while two ordinary literals are not. `const [1, 2, 3]` cannot be modified.

## Literal or constructor?

Use a literal when you know the contents. Use a constructor when the size or source is not a fixed list of values: `List<int>.filled(100, 0)`, `Set<String>.of(names)`, or `Map.fromEntries(...)`. The two styles combine well. A collection literal with a spread, for example `[...names]`, is a quick way to copy a list, and `{...a, ...b}` merges two maps, with later entries replacing earlier ones that have the same key.

## `const` literals

Putting `const` before a literal makes a compile-time constant collection. The Collections page shows lists, sets and maps all made this way, and notes that modifying one causes an error. In the output of the last example, `identical(frozen, const [1, 2, 3])` printed `true` while two ordinary `[1, 2, 3]` literals were not identical. Use `const` for data that never changes, such as a fixed menu of option names, since it cannot be changed by accident.

## Common mistakes

- **Spreading a nullable collection with `...`.** Use `...?`.
- **Forgetting that `[for (...) ...]` needs no braces or `return`.** The loop body is a single element, not a statement block.
- **Using `if` without thinking about the missing `else`.** With no `else`, nothing is added when the test is false. That is usually what you want, and it is also why `[if (x) 1]` can give an empty list.
- **Using null-aware elements below language version 3.8.** The analyzer will report an error if your package's SDK constraint is lower.
- **Expecting `{}` to be a set.** Add the type argument.

## Try it

1. Build the list `['a', 'b', 'c']` into a list of labels like `['1: a', '2: b', '3: c']` with one `for` element.
2. Write a function `List<int> merge(List<int>? a, List<int>? b)` that returns both lists joined, with a spread and no `if` statements.
3. Use a map literal with a `for` element to make a map from each word in a list to its length, and leave out words shorter than three letters with an `if` element.
