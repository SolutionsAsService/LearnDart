---
title: "Mixins and extensions"
summary: "Reuse behavior across class hierarchies with mixins, and add members to existing types with extension methods, knowing what each can and cannot do."
level: "intermediate"
minutes: 17
order: 3
sources: [{"title":"Mixins","url":"https://dart.dev/language/mixins"},{"title":"Extension methods","url":"https://dart.dev/language/extension-methods"},{"title":"Classes","url":"https://dart.dev/language/classes"},{"title":"Class modifiers","url":"https://dart.dev/language/class-modifiers"}]
see_also: ["inheritance-and-interfaces","extension-types","generics"]
terms: ["mixin","mixin class","on clause","extension method","static type","unnamed extension"]
---
Two features let you share code without a deep class tree. A **mixin** packages members that many unrelated classes can reuse. An **extension** adds members to a type you do not own. They look similar, and they solve different problems.

## Mixins

The documentation describes mixins as a way of defining code that can be reused in multiple class hierarchies, intended to provide member implementations en masse. A class uses them with `with`:

```dart
class Maestro extends Person with Musical, Aggressive {}
```

You declare one with `mixin`. A mixin cannot have an `extends` clause and must not declare any generative constructor. That makes sense: a mixin has no constructor to run, so it cannot take constructor parameters to set up its own fields.

A class still has exactly one superclass. Mixins add implementation on top of it. The mixin's type also becomes a supertype of the class, so a `Maestro` can be passed where a `Musical` is expected.

::example classes/mixins-basics

When two mixins define the same member, the one listed last wins. In the output, `AB` (with `A, B`) answers `B` and `BA` answers `A`.

## Telling a mixin what it can rely on

A mixin often needs something from the class that uses it. Dart gives you three ways to say so:

- **Abstract members.** Declare a method or getter without a body. Any class that uses the mixin must supply it. This is also how a mixin reads state of the class, as `NameIdentity` does with `String get name`.
- **An `implements` clause.** The mixin lists an interface it does not implement. Classes that use the mixin must.
- **An `on` clause.** `mixin Loud on Animal` restricts the mixin to subclasses of `Animal`, and lets the mixin make `super` calls that resolve against `Animal`. The documentation says to use `on` only if you need a `super` call inside the mixin.

A third declaration, `mixin class`, makes a type that works as both a regular class and a mixin. It needs language version 3.0 and follows the limits of both: no `extends` or `with` clause (a mixin rule), and no `on` clause (a class rule).

::example classes/mixin-requirements

Run it and check two things. First, two `User` objects with the same name are equal and collapse to one set element, even though `User` never wrote `==` itself. Second, `Plain extends Logger` uses the same code as a class, while `Service with Logger` uses it as a mixin.

## Extension methods

An extension adds members to an existing type without changing it or subclassing it. The documentation's motivating case is turning `int.parse('42')` into `'42'.parseInt()`. An extension can add methods, getters, setters and operators, and it can also have static fields and helper methods.

```dart
extension NumberParsing on String {
  int parseInt() => int.parse(this);
}
```

Inside the extension, `this` is the receiver. Extensions can be generic (`extension MyFancyList<T> on List<T>`), and the type variable is bound from the static type of the receiver at each call. You can omit the name to make an **unnamed extension**, which is visible only in the library that declares it and cannot be applied explicitly.

::example classes/extension-methods

An extension is not a mixin: it adds no instance variables and an object does not become a subtype of anything. The documentation says extension methods are resolved statically, so they are as fast as calling a static function.

## Static types decide

Because extensions are resolved against the **static type** of the receiver, they do not work on a variable of type `dynamic`. The call compiles and then fails with `NoSuchMethodError` when it runs. A `var` is fine, because inference gives it a real type.

The static type also chooses between competing extensions. In the next program the same value `3` is seen as `int` and as `num`, and each view finds a different `kind`.

::example classes/extension-static-types

## When names collide

If an extension member clashes with an interface member or with another extension, the documentation offers these options:

- Import with `show` or `hide` to expose only one of the extensions.
- Apply an extension explicitly, which makes it look like a wrapper class: `NumberParsing('42').parseInt()`.
- If two extensions share a name, import one with a prefix (`import 'x.dart' as rad;`) and write `rad.NumberParsing('42')`.

You only need the prefix to disambiguate an explicit application. Implicit calls work through a prefixed import.

## Common mistakes

- **Calling an extension on `dynamic`.** It fails at run time. Give the variable a static type.
- **Adding state to a mixin that needs constructor input.** Mixins have no generative constructors. Use an abstract member and let the class supply the value.
- **Forgetting that list order matters.** In `with A, B`, `B` overrides `A`.
- **Using `on` when you do not call `super`.** It restricts users of the mixin for no gain.
- **Expecting an extension to override a real member.** When the type already has a member with that name, the type's own member is used. A quick check with an extension declaring `length` and `toUpperCase` on `String` still called the built-in ones. Give extension members distinct names.
- **Expecting extensions to be visible everywhere.** They live in libraries and must be imported, and unnamed ones stay in their own library.

## Try it

1. Write a mixin `Timestamped` with an abstract `String get id` and a method `stamp()` that returns the id with a fixed text. Use it in two unrelated classes.
2. Add an extension `on Iterable<int>` with a `sum` getter and an `average` that returns `null` when the iterable is empty.
3. Write a mixin with an `on Animal` clause that calls `super.describe()`, then try to apply it to a class that does not extend `Animal`. Read the analyzer's message.
