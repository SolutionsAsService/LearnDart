---
title: "Classes and constructors"
summary: "Declare a class with fields, getters and several kinds of constructor, and know what runs in which order when an object is created."
level: "beginner"
minutes: 18
order: 1
sources: [{"title":"Classes","url":"https://dart.dev/language/classes"},{"title":"Constructors","url":"https://dart.dev/language/constructors"},{"title":"Primary constructors","url":"https://dart.dev/language/primary-constructors"},{"title":"Methods","url":"https://dart.dev/language/methods"}]
see_also: ["inheritance-and-interfaces","late-and-required","nullable-types"]
terms: ["instance variable","generative constructor","initializer list","factory constructor","const constructor","redirecting constructor"]
---
A class is a blueprint for objects. It says which data each object holds and which operations the object supports. In Dart every object is an instance of a class, and all classes except `Null` descend from `Object`.

This lesson covers the parts you use every day: instance variables, the ways to write a constructor, getters and setters, and static members.

## Fields and methods

The data in an object lives in **instance variables** (also called fields). The functions that work on that data are methods. You reach both with a dot.

A non-nullable instance variable must have a value before the object is usable. You can give it one where you declare it, through a constructor parameter, or in the constructor's initializer list. A nullable instance variable that you never set holds `null`.

Every instance variable gets an implicit getter. A variable that is not `final` also gets an implicit setter. That is why `point.x = 4` and `point.x` work without you writing anything.

## Generative constructors

The usual constructor is a **generative constructor**: it creates a new instance and initializes its variables. The shortest form uses *initializing formal parameters*, where `this.x` in the parameter list copies the argument straight into the field:

```dart
class Point {
  double x;
  double y;
  Point(this.x, this.y);
}
```

If you declare no constructor at all, Dart gives you a default one with no arguments and no name. Subclasses do not inherit constructors from their superclass.

A **named constructor** adds a dot and a name, so one class can offer several ways to be built. The **initializer list** sits after a colon and runs before the constructor body. It is the place to set `final` fields from computed values, and to `assert` inputs. The right-hand side of an initializer list cannot use `this`.

A **redirecting constructor** has an empty body and forwards to another constructor of the same class with `this(...)` after the colon.

::example classes/point-basics

Notice `Point.alongXAxis(double x) : this(x, 0);`. The parameter is a plain `double`, not `this.x`, because a redirecting constructor does not initialize fields itself.

## Const and factory constructors

A **const constructor** is for classes whose objects never change. Every instance variable must be `final`. Writing `const` before the constructor call builds a compile-time constant, and two identical constants are one object. Without `const`, even a const constructor builds an ordinary object each time. Inside a constant context (such as a `const` map), you can leave out the inner `const` keywords.

A **factory constructor** is declared with `factory`. It does not have to create a new object: it can return one from a cache or an instance of a subtype, and it is the right place for work that does not fit in an initializer list. It cannot use `this`, and it cannot return `null`. Pairing a factory with a private named constructor, such as `Logger._internal`, is a common way to control who can create instances.

::example classes/const-and-factory

## Order of initialization

When you construct a subclass, several things run. The documentation lists the order as: the initializer list, then the superclass's constructor, then the main class's constructor. Initial values written at the field's declaration are set even earlier, before the initializer list. A `late` field with an initializer does not run at all until something reads it.

Run this program and read the output against the code:

::example classes/initialization-order

The `Derived` field initializer prints first, then `Base` runs its initializer list and body, and only then does the `Derived` body run. The `summary` message appears when `d.summary` is first read, and not on the second read.

## Getters, setters and static members

A getter is written with `get` and is called without parentheses. A setter uses `set` and can reject bad input. Callers cannot tell a computed getter from a field, so you can start with a field and change to a getter later without breaking the call sites.

A name that starts with an underscore is private to its library, not to its class. In a one-file program that makes no practical difference, but it matters once you split code into libraries.

`static` members belong to the class, not to an instance. They cannot use `this`. Static variables are initialized only when first used. For widely used helper functions, the style advice on the Classes page is to consider top-level functions instead of static methods.

::example classes/getters-and-statics

## Shorter constructor syntax

The documentation describes two newer forms, both marked as needing a language version of at least 3.13. **Concise constructors** drop the class name: `new(this.x, this.y);`, `new origin() : x = 0, y = 0;` and `factory clone(Point other) => ...`. **Primary constructors** put the fields and the main constructor in the class header: `class Size(final int width, final int height);`. The next program uses both and ran on the SDK installed for this site (3.14.2). Check your own SDK version before relying on them.

::example classes/concise-constructors

## Common mistakes

- **Using `this` where you cannot.** Initializer-list right-hand sides, factory bodies and superclass-constructor arguments cannot refer to `this`. Compute from parameters, or use a factory.
- **Forgetting `final` for a const constructor.** A const constructor needs every instance variable to be `final`.
- **Expecting `const` to be automatic.** `ImmutablePoint(1, 1)` and `const ImmutablePoint(1, 1)` are different objects unless you are in a constant context.
- **Giving a non-nullable field no value.** The analyzer reports it. Set it in the declaration, the parameter list or the initializer list, or make the type nullable.
- **Adding a body to a redirecting constructor.** A redirecting constructor must have an empty body, and you cannot mix `this(...)` with other initializers (the analyzer says so).
- **Expecting subclasses to inherit constructors.** They do not. Declare the constructors you need in each class.

## Try it

1. Write a `Rectangle` class with `final` width and height, a default constructor, and a named constructor `Rectangle.square(double side)` that redirects to it. Add an `area` getter.
2. Change `Logger` in the factory example so that it keeps a counter of how many distinct loggers were created, using a static variable, and print it at the end.
3. In `initialization-order.dart`, add a second field with an initializer to `Base` and predict where its message appears before you run the program.
