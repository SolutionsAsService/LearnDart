---
title: "Extension types"
summary: "Wrap an existing type in a new compile-time interface with no extra object at run time, and understand where that protection ends."
level: "advanced"
minutes: 16
order: 5
sources: [{"title":"Extension types","url":"https://dart.dev/language/extension-types"},{"title":"Extension methods","url":"https://dart.dev/language/extension-methods"},{"title":"Primary constructors","url":"https://dart.dev/language/primary-constructors"},{"title":"Constructors","url":"https://dart.dev/language/constructors"}]
see_also: ["mixins-and-extensions","classes-and-constructors","generics"]
terms: ["extension type","representation type","representation object","transparent extension type","erasure","redeclare"]
---
Suppose an ID number is an `int`. Nothing stops you adding 10 to it, though adding to an ID makes no sense. A wrapper class would block that, at the price of an extra object for every ID. An **extension type** gives you the new interface without the extra object.

The documentation describes an extension type as a compile-time abstraction that wraps an existing type with a different, static-only interface. The existing type is the **representation type**. The wrapped value is the **representation object**.

## A first extension type

```dart
extension type IdNumber(int id) {
  bool operator <(IdNumber other) => id < other.id;
}
```

The header `(int id)` does three jobs. It names the representation type (`int`), it declares an implicit getter `id` that returns the underlying value, and it declares an implicit constructor `IdNumber(int id)`.

Members of `int` are *not* members of `IdNumber`. To expose `<`, you write it. To leave out `+`, you just do not write it. You can add new members that have nothing to do with `int`, such as a `label` getter. Members can be methods, getters, setters and operators. Non-external instance variables and abstract members are not allowed.

::example classes/id-number

The comments in the program list lines that the compiler rejects. The cast `a as int` is allowed: it is the sanctioned way out, and it shows that the protection is a discipline, not a lock.

## Constructors that validate

The representation declaration is an implicit constructor. You can add more, but each non-redirecting generative constructor has to initialize the representation object with `this.i` in its formal parameters or its initializer list.

To force every value through a check, hide the representation constructor with a private name, `Email._(String value)`, and offer public constructors that validate before they call it. The documentation shows the same idea with `E._(int i)` and `E.fromString`. You can also write constructors that forward to another, and factory constructors.

::example classes/validated-constructors

Once an `Email` exists, code that receives one can trust it was built through `Email.parse`, as long as nobody casts around it. A `String` cannot be passed where an `Email` is required: there is no implicit conversion.

## Transparent and opaque

Whether the representation type's members show through depends on `implements`.

**Opaque (no `implements`).** The extension type is a new type, distinct from the representation type. You cannot assign it to the representation type, and none of its members are visible except those you declare. Use this to replace an interface, as `IdNumber` does.

**Transparent (`implements` the representation type).** All members of the representation type are available, plus those you add. `extension type Count(int value) implements int` can call `isEven`, and its value can be used where an `int` is expected. Use this to extend an interface.

You can also implement a *supertype* of the representation type, which exposes only that part. The documentation's example is `extension type Sequence<T>(List<T> _) implements Iterable<T>`. An extension type can implement another extension type on the same representation, too.

If a member of your extension type has the same name as one in a supertype, it is a *redeclaration*, which completely replaces the supertype member, not an override. The `@redeclare` annotation from `package:meta` documents the intent, and the analyzer then warns when the names do not really match.

::example classes/transparent-extension-types

Notice that `c + 1` printed `12` and gave an `int`: the `+` comes from `int`. And `Opaque` has no `isEven`, so the program only reads its `.value`.

## What happens at run time

An extension type exists only at compile time. At run time there is no trace of it. The documentation puts the consequences this way: type tests (`is`), casts and pattern matches all work on the underlying representation object and check against *its* run-time type. Even the type itself is erased: `List<E>` is exactly the same thing as `List<R>`.

::example classes/erasure-at-runtime

Read the output with this in mind:

- The `Meters` value reports its `runtimeType` as `double`.
- A plain `double` passes `plain is Meters`, and an `if (plain case Meters v)` pattern matches it. Casting or pattern matching changes only the static type. It runs no constructor, so no validation.
- A `List<Meters>` has the run-time type `List<double>`.

One more point from the program: a non-transparent extension type is not assignable to `Object` statically, so `Object o = m;` is a compile-time error and the program uses `m as Object`. This is a consequence of "a completely new type" and it is worth knowing before you write generic code over extension-typed values.

## When to use which tool

| Goal | Tool |
|---|---|
| Add helpers to every `String` in a program | extension method |
| Make a distinct type out of `int` or `String` that costs no extra object | extension type |
| Hold state and enforce invariants against all callers | an ordinary class |

The documentation notes that extension types are a major component of static JS interop, because they can change an existing type's interface without a wrapper. They are a safe-looking abstraction but not a safe one: because the representation can always be found at run time, a wrapper class is the stronger encapsulation.

## Common mistakes

- **Treating `Email(x)` as a guarantee.** A cast or pattern can create the static type with no constructor. Validate in a constructor, and avoid casts to the extension type.
- **Expecting `int` members to appear.** Without `implements int` they do not. Declare the ones you want.
- **Testing `is MyExtensionType` to tell kinds apart.** At run time it tests the representation type. Two extension types over `double` are indistinguishable.
- **Using `runtimeType` to find the extension type.** It reports the representation type.
- **Adding an instance variable.** Only the representation object holds data. Use a getter instead.

## Try it

1. Write `extension type Percent(double value)` with a constructor that throws a `RangeError` outside 0 to 100, and a getter `label` that returns text such as `42%`.
2. Make two extension types `Meters` and `Seconds` over `double`. Show that passing a `Seconds` to a function that takes `Meters` is a compile-time error.
3. Add `implements num` to one of them and list which new operations compile.
