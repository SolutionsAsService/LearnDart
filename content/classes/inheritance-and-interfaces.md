---
title: "Inheritance and interfaces"
summary: "Extend classes, override members, implement interfaces, and use class modifiers to say who may subclass or implement your types."
level: "intermediate"
minutes: 18
order: 2
sources: [{"title":"Extend a class","url":"https://dart.dev/language/extend"},{"title":"Classes: implicit interfaces","url":"https://dart.dev/language/classes"},{"title":"Class modifiers","url":"https://dart.dev/language/class-modifiers"},{"title":"Constructors","url":"https://dart.dev/language/constructors"}]
see_also: ["classes-and-constructors","mixins-and-extensions","enums-and-sealed-classes"]
terms: ["subclass","override","abstract class","implicit interface","class modifier","polymorphism"]
---
Inheritance lets one class reuse and specialize another. Interfaces let a class promise a set of members without taking any code from the type it promises to match. Dart supports both, and since language version 3.0 a library can also limit how outsiders use its classes.

## Extending a class

Use `extends` to make a **subclass**, and `super` to refer to the superclass. Every class except `Object` has exactly one superclass.

A subclass **overrides** an instance method, getter, setter or operator by declaring one with the same name. The `@override` annotation is optional but worth writing: the analyzer then tells you when the name does not match anything in the superclass.

An abstract class cannot be constructed, and it may declare members without bodies. A subclass that is not itself abstract has to supply them. Declaring a class `abstract` is how you say "this is a base for others".

::example classes/shapes-extends

Read the constructors carefully. `Circle` and `Rectangle` call `super('...')` to give `Shape` its name. `Square` passes its one `side` to `Rectangle`'s constructor twice. Since a subclass does not inherit constructors, each class declares the ones it needs, and a subclass constructor must call a constructor of its superclass, either implicitly or explicitly after a colon.

**Super parameters** forward values without repeating them: `Vector3d(super.x, super.y, this.z)`. They need language version 2.17, and you cannot combine them with redirecting constructors.

## What an override must match

An overriding method has to fit the one it replaces:

- The return type is the same or a subtype of the overridden return type.
- Each parameter type is the same or a supertype of the overridden parameter type.
- If the original takes *n* positional parameters, the override takes *n* too.
- A generic method cannot override a non-generic one, and the reverse.

The rules exist so that code written against the superclass still works with any subclass. You may narrow a parameter type with the `covariant` keyword, but that moves a possible error to run time, so use it only when you can guarantee it will not happen.

If you override `==`, also override `hashCode`, so that equal objects have equal hash codes. The next program does both for a small value class and shows a covariant return type.

::example classes/equality-and-overrides

`Dog.pick()` returns a `String` where `Animal.pick()` returns `Object?`. That is allowed because `String` is a subtype of `Object?`.

## Implicit interfaces

Every class defines an **implicit interface**: all of its instance members, plus those of any interfaces it implements. A class can implement another class's interface with `implements` and then has to provide every member itself, because no code is inherited.

This is useful when you want a different implementation behind the same API, such as a test double or an alternative backend. A class can list several interfaces after `implements`.

::example classes/implicit-interfaces

In that program, `Impostor` overrides the private `_name` getter as well, because a private member is part of the interface inside its own library.

## Class modifiers

By default, any library can construct, extend and implement a class. Class modifiers, available from language version 3.0 (`abstract` itself is older), let the library author narrow that. The documentation describes them like this:

| Modifier | Other libraries can construct | extend | implement |
|---|---|---|---|
| none | yes | yes | yes |
| `abstract` | no | yes | yes |
| `base` | yes | yes (subclass must be `base`, `final` or `sealed`) | no |
| `interface` | yes | no | yes |
| `abstract interface` | no | no | yes |
| `final` | yes | no | no |
| `sealed` | no (implicitly abstract) | no | no |

Restrictions apply to *other* libraries. Within the library that declares the class, you can still extend or implement a `final` or `interface` class, so a single-file program cannot show the errors. The next program shows what the modifiers still permit inside one file. From a second library, the documentation shows errors like these:

```dart
// b.dart, importing a.dart where Vehicle is `final`
class Car extends Vehicle {}          // error: can't be extended outside its library
class MockVehicle implements Vehicle {} // error: can't be implemented outside its library
Vehicle myVehicle = Vehicle();        // fine: a final class can be constructed
```

::example classes/class-modifiers

`sealed` is the modifier that lets the compiler know every direct subtype, so a `switch` over a sealed type can be checked for completeness. The enums and sealed classes lesson builds on that. A class declaration can combine modifiers in this order: optional `abstract`, one of `base`, `interface`, `final` or `sealed`, optional `mixin`, then `class`. Some combinations are rejected, for example `abstract` with `sealed`, because a sealed class is already abstract.

## Common mistakes

- **Using `implements` to get code.** `implements` inherits nothing. If you want the superclass's methods, use `extends`.
- **Overriding `==` without `hashCode`.** Sets and map keys then behave unpredictably.
- **Skipping `@override`.** A misspelled method name silently becomes a new method.
- **Narrowing a parameter type in an override.** It breaks the matching rules. Widen the type, or use `covariant` knowingly.
- **Assuming a modifier applies inside its own library.** The restrictions bind other libraries only.
- **Instantiating an abstract class.** The analyzer reports "Abstract classes can't be instantiated". Construct a concrete subclass, or give the abstract class a factory constructor.

## Try it

1. Add a `Triangle` to the shapes program using base and height, and print it in the same loop.
2. Make a class `Cache` with an `interface class` modifier, then write a `FakeCache` that implements it with a plain `Map`.
3. Change `Money` so that it also overrides `<` to compare amounts of the same currency, and decide what to do when the currencies differ.
