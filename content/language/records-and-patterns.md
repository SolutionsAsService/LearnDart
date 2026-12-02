---
title: "Records and patterns"
summary: "Bundle values in a record, then use patterns to test a value's shape and pull it apart in declarations, loops and switches."
level: "intermediate"
minutes: 15
order: 4
sources: [{"title":"Records","url":"https://dart.dev/language/records"},{"title":"Patterns","url":"https://dart.dev/language/patterns"},{"title":"Branches","url":"https://dart.dev/language/branches"}]
see_also: ["control-flow","enums-and-sealed-classes"]
terms: ["record","positional field","named field","pattern","destructuring","refutable"]
---

Records and patterns arrived together. The records page says records require a language version of at least 3.0, and the patterns page says the same for patterns. A record bundles several values into one. A pattern describes the shape of a value so you can check it and take it apart.

## Records

The records page describes a record as an anonymous, immutable, aggregate type. Unlike a list or map, it is fixed-size, heterogeneous and typed. You can store records in variables, nest them, pass them to and from functions, and keep them in lists, maps and sets.

A record expression is a comma-separated list of fields in parentheses. Fields can be positional or named:

```dart
var record = ('first', a: 2, b: true, 'last');
```

A record type is written the same way with types: `(int, int)`, or `({int a, bool b})` where named fields go in a brace section after the positional ones.

Fields are read through built-in getters. Named fields have a getter with their name. Positional fields have getters `$1`, `$2` and so on, and the numbering skips named fields. Records are immutable, so there are no setters.

::example language/records_basics

Notice the first line of output: `(first, last, a: 2, b: true)`. Even though the named fields were written in the middle, the printed form lists positional fields first. The access `record.$2` gives `last`, because `$2` means the second positional field and `a` and `b` do not count.

## Types and equality

There is no declaration for an individual record type. A record's shape, meaning its fields, their types and their names, determines its type. Two details from the page:

- The names of named fields are part of the type. `({int a, int b})` and `({int x, int y})` are different types.
- Names given to positional fields in a type annotation are only documentation and do not affect the type.

Two records are equal when they have the same shape and equal corresponding fields. The page's example shows that `(1, 2, 3)` stored as `(int x, int y, int z)` equals `(1, 2, 3)` stored as `(int r, int g, int b)`. The order of named fields does not matter for equality, which the example output confirms: `named1 == named2` printed `true` even though they list `a` and `b` in different orders.

Records fit when you only need data. The page suggests a list of records for simple tuples of the same shape, a `typedef` to name a record type, and a class when you later need methods.

## Patterns: matching and destructuring

The patterns page says a pattern can **match** a value, **destructure** it, or both. Matching checks that a value has a certain shape, is a certain constant, equals something, or has a certain type. Destructuring breaks the value into parts and can bind variables to them.

Some kinds of pattern you will see here:

| Pattern | Example | Matches |
| --- | --- | --- |
| constant | `1` | a value equal to that constant |
| variable | `var x`, `int n` | anything (or that type), binding the name |
| wildcard | `_` | anything, binds nothing |
| list | `[a, b]`, `[first, ...rest]` | a list of that length, or with a rest element |
| map | `{'user': [name, age]}` | a map with that key |
| record | `(a, b)`, `(:name, :age)` | a record with those fields |
| object | `Point(:x, :y)` | an object of that type, reading getters |
| relational | `>= 90` | a number that satisfies the comparison |
| logical-or | `a \|\| b` | either pattern |

The patterns page describes more kinds on a separate page that we do not cover here.

## Where patterns can appear

The page lists the places: local variable declarations and assignments, `for` and `for-in` loops, `if-case` and `switch`, and control flow in collection literals.

In a declaration the pattern follows `var` or `final`, and destructures the value on the right. In an assignment, a pattern on the left assigns to existing variables, which gives a swap without a temporary: `(b, a) = (a, b);`.

::example language/patterns_destructure

The record pattern `(:name, :age)` is a shorthand for `(name: name, age: age)`. The same colon-prefixed form works in object patterns, and the page's loop example `for (var MapEntry(:key, value: count) in hist.entries)` uses it. The line `var [first, ...rest] = [10, 20, 30];` shows a rest element collecting what is left, printing `10 [20, 30]`.

## Matching in switch and if-case

Case patterns in a `switch` or `if-case` are **refutable**, which the patterns page glosses as a pattern that can be tested against a value: it may fail to match, and then control flow continues. Declaration patterns are different: the pattern is expected to fit the value, and we did not read the exact rule, so check the pattern types page when you meet an error. The page says values destructured in a case become local variables, scoped to the body of that case.

Together with sealed classes (a later lesson) switches can be exhaustive over a family of types. The `Shape` example here has a sealed base class, so the compiler knows `Square` and `Circle` are the only cases.

::example language/patterns_switch

`classify` tries the cases in order. `int n when n < 0` is guarded, so only negative integers get that label and the other integers fall to `int()`. `[var only]` matches a list with exactly one element. `(int a, int b)` matches a record with two integer fields. The last `if-case` checks both the structure and the types of `data` in a single line. The page contrasts this with the longer manual validation using `is` checks and casts. The second `if-case`, with a shorter list, does not match and takes the `else` branch.

## Common mistakes

- **Expecting `$1` to count named fields.** Positional getters skip named fields.
- **Expecting two records with different named fields to be the same type.** Names are part of the type.
- **Destructuring a value of the wrong shape.** Use `if-case` or `switch` when the shape is not certain, so a mismatch takes another branch.
- **Forgetting that a guard falling through goes to the next case.** It does not leave the switch.
- **Treating a record as a mutable object.** You cannot assign to a field. Create a new record.
- **Using records where a class is clearer.** Once a tuple has many fields or behaviour, a class is easier to read and to extend.

## Try it

1. Write `(int min, int max) bounds(List<int> xs)` and destructure its result with `var (lo, hi) = bounds([3, 9, 1]);`.
2. Add a `Triangle` to the sealed `Shape` in `patterns_switch` without updating `area`. Read what the analyzer says.
3. Write a function that takes `Object?` and uses an if-case with `{'name': String name}` to print a greeting, otherwise prints `unknown`.
