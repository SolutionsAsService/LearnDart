---
title: "Enums and sealed classes"
summary: "Model a fixed set of values with enums, and a fixed set of shapes of data with sealed classes, and let the compiler check your switches."
level: "intermediate"
minutes: 17
order: 4
sources: [{"title":"Enumerated types","url":"https://dart.dev/language/enums"},{"title":"Class modifiers: sealed","url":"https://dart.dev/language/class-modifiers"},{"title":"Constructors","url":"https://dart.dev/language/constructors"}]
see_also: ["records-and-patterns","inheritance-and-interfaces","generics"]
terms: ["enum","enhanced enum","sealed class","exhaustive switch","subtype","pattern"]
---
Some data has a closed set of possibilities: a traffic light is red, yellow or green; a parse either succeeds or fails. Dart has two tools for this. **Enums** fix a set of constant *values*. **Sealed classes** fix a set of *subtypes*. In both cases the compiler knows the full list, so it can tell you when a `switch` forgets a case.

## Simple enums

An enum is a special kind of class used to represent a fixed number of constant values:

```dart
enum Color { red, green, blue }
```

Every enum value has an `index` (its zero-based position in the declaration) and a `name` (the identifier as a string). The enum itself has a static `values` list. All enums extend `Enum` automatically, and they are sealed: you cannot subclass, implement, mix in or construct them.

`Color.values.byName('green')` finds a value by its name. In the program below it throws an `ArgumentError` for a name that does not exist.

::example classes/simple-enums

Look at `mood`. A `switch` over an enum has to handle every value. If you delete one case from a `switch` expression over an enum, the analyzer reports `non_exhaustive_switch_expression` and names the missing value (`E.y` in a quick test with a two-value enum). The same holds for a `switch` statement, where the documentation says you get a warning if you do not handle every value and have no `default`.

## Enhanced enums

An enum can have fields, methods, getters, `const` constructors and an `implements` clause. The documentation lists the extra rules:

- Instance variables must be `final`, including those added by mixins.
- All generative constructors must be `const`.
- Factory constructors can return only one of the known enum instances.
- You cannot extend another class (`Enum` is the superclass already).
- You cannot override `index`, `hashCode` or `==`, and you cannot declare a member named `values`.
- The instances are declared first, and there must be at least one.

Inside an instance method, `this` is the current value.

::example classes/enhanced-enums

`Vehicle` compares by carbon footprint. `Status.fromCode` uses the static `values` list to turn a stored code back into a value. This is a common way to keep a string or number from a file or database out of the rest of your program.

The documentation also mentions that in Dart 3.13 and later the same enum can be written with a primary constructor in the header. The classes-and-constructors lesson shows the primary-constructor form for a class.

## Sealed classes

An enum has one object per name. Sometimes you need different *shapes of data* that cannot be reduced to constants. For that, use a `sealed` class and subclasses. The class modifiers page describes `sealed` as the way to create a known, enumerable set of subtypes.

A sealed class:

- is implicitly abstract and cannot be constructed itself;
- can have factory constructors and constructors for its subclasses to use;
- can only be extended or implemented inside its own library, so the compiler sees every direct subtype;
- has subclasses that are *not* implicitly abstract, unless you restrict them.

The payoff is an exhaustive `switch`. The next program has a sealed `Shape` with three subclasses and two `switch` expressions with no default branch.

::example classes/sealed-shapes

Here the `switch` uses **object patterns** such as `Circle(:var radius)`, which test the type and read a property in one step. A pattern can have a `when` guard, as the `label` function shows. If you add a `Triangle` subclass to the sealed class and forget the `area` case, the compiler points at the switch. In a quick test, deleting one of two cases in a sealed switch gave "The type 'S' isn't exhaustively matched by the switch cases since it doesn't match the pattern 'B()'."

If you do not want exhaustive checking, or want to be able to add subtypes later without breaking callers, the documentation says to use `final` instead. A `final` class cannot be extended or implemented outside its library, and a `switch` over it is not checked for completeness.

## Putting them together

Sealed classes can be generic, and subclasses can add the data each case needs. A `Result<T>` with `Success` and `Failure` is a classic example. Enums and sealed types mix in a `switch` over a record, where each position is checked.

::example classes/sealed-result

`if (x case Success(:var value))` runs the block only when the pattern matches, and binds `value` there. The records and patterns lesson covers that syntax in depth.

## Choosing between them

| You need | Use |
|---|---|
| A small set of named constants, perhaps with a few fixed fields | `enum` |
| A set of alternatives where each carries different data | `sealed class` with subclasses |
| A class other libraries can use but not subclass, with no completeness check | `final` class |
| An open hierarchy that other libraries extend | a normal or `abstract` class |

## Common mistakes

- **Adding a `default` to a sealed or enum switch.** It silences the compiler's missing-case error. Leave it out so a new case is reported.
- **Relying on `index` for storage.** Reordering the values changes the numbers. Store `name` or an explicit `code` field.
- **Making enum fields mutable.** Enum instance variables must be `final`.
- **Expecting to construct a sealed class.** It is abstract. Construct a subclass.
- **Implementing a sealed class from another library.** Subtypes must be in the same library.
- **Using `values.byName` with untrusted text.** It throws on a bad name. Use `firstWhere` with `orElse`, or check first.

## Try it

1. Add a `Weekday` enum with a getter `isWeekend`. Use it in a `switch` expression with no default branch.
2. Add a `Triangle(base, height)` subclass to `sealed-shapes.dart`, run `dart analyze`, and read what it reports about `area`.
3. Write a sealed `Command` type with `Move(dx, dy)`, `Say(text)` and `Quit()` subclasses, and a function that describes each.
