---
title: "Generics"
summary: "Write and use generic classes and functions, add bounds with extends, and understand that type arguments are kept at runtime."
level: "intermediate"
minutes: 15
order: 4
sources: [{"title":"Generics","url":"https://dart.dev/language/generics"},{"title":"The Dart type system","url":"https://dart.dev/language/type-system"},{"title":"Understanding null safety","url":"https://dart.dev/null-safety/understanding-null-safety"}]
see_also: ["collection-literals","nullable-types"]
terms: ["generic type","type parameter","type argument","bound","generic function","reified"]
---

## Types with a hole in them

If you read the API page for the basic array type, `List`, you find it is written `List<E>`. The `<...>` marks it as a **generic** (or parameterized) type, a type with formal **type parameters**. By convention, type variables have single-letter names such as `E`, `T`, `S`, `K` and `V`. When you write `List<String>`, you supply a **type argument** and the hole is filled.

The generics page gives two reasons to use them. They let the analyzer and your fellow programmers catch mistakes, such as adding a number to a list of names. They also reduce code duplication: instead of an `ObjectCache`, a `StringCache` and an `IntCache`, you write one `Cache<T>` and let each user pick the type.

The cache from the documentation shows the second reason in miniature:

```dart
abstract class Cache<T> {
  T getByKey(String key);
  void setByKey(String key, T value);
}
```

`T` is a stand-in type, a placeholder for a type that the user of the class will define later. A `Cache<int>` has `getByKey` returning `int` and `setByKey` taking an `int`; a `Cache<String>` does the same for strings. One declaration, many types, and each use is still fully checked. A type parameter is worth adding when a class or function really does the same work for several types. If a class only ever handles one type, a type parameter adds nothing.

## Using generic types

You have already used generics through collection literals: `<String>[]`, `<String, int>{}`. With constructors, you put the type arguments in angle brackets right after the class name: `Set<String>.of(names)` or `SplayTreeMap<int, View>()`. Usually you can leave them out and Dart infers them from the arguments or the context.

## Writing a generic class

Add the type parameter after the class name and use it wherever the type varies.

::example collections/generic_class

`Box<T>` stores a value of any type. Its `map` method is generic itself, with its own type parameter `R`, so `a.map((n) => n.toString().length)` turns a `Box<int>` into another `Box<int>` from a different computation, and the printed `Box<int>(2)` shows `T` filled in. `Stack<E>` wraps a `List<E>` so it only ever accepts and returns elements of the one type.

## Generic functions

Functions and methods can take type parameters too. The documentation's example is `T first<T>(List<T> ts)`, where one `T` appears in the return type, in an argument type and in a local variable.

::example collections/generic_functions

In most calls you never write the type argument; Dart works it out from the arguments. You can supply it explicitly, like `mapAll<String, int>(...)`, when inference gives a type you do not want, or to document intent.

## Bounds limit the type argument

By default a type parameter accepts any type, nullable ones included. The generics page says the default bound is `Object?`. A **bound** restricts the choice, using `extends`:

- `T extends Object` ensures `T` is non-nullable. The documentation names this as the common reason for a bound.
- `T extends Shape` allows only `Shape` and its subtypes, and lets the code inside the class call `Shape`'s members on a `T`.
- `T extends Comparable<T>` is a self-referential bound, which the page calls an F-bound. It says a value of `T` can be compared with another value of the same `T`.

::example collections/generic_bounds

`Gallery<T extends Shape>` can read `s.area` because every `T` is a `Shape`. `Cache<T extends Object>` keeps `T` non-nullable and expresses "not found" with `T?`. If `T` could itself be nullable, `T?` would not distinguish a missing key from a stored null.

Bounds also affect which calls are allowed. In the example file for generic functions, `largest<num>` is used rather than `largest<double>`. In the SDK used to run it (3.14.2), the analyzer reports that `double` does not conform to the bound `Comparable<double>`, so `num`, whose `Comparable<num>` fits, is the type argument that works.

## Generics are kept at runtime

Some languages erase type arguments after compilation. The generics page says Dart generic types are reified: they carry their type information at runtime, so `names is List<String>` is a real test. The page contrasts this with Java, where `List<String>` cannot be tested.

::example collections/generics_at_runtime

The first lines show `is` checks telling `List<String>` from `List<int>`. The middle shows a subtle case. A `List<String>` can be assigned to a `List<Object>` variable, and the analyzer accepts it, but adding an `int` through that variable fails at runtime because the real list holds only strings. The final lines show inference choosing `List<int>` for `[1, 2, 3]` and `List<num>` once a `double` joins in.

## Reading a generic signature

Generic signatures look dense at first. Take `fold` from the `Iterable` documentation: `T fold<T>(T initialValue, T combine(T previousValue, E element))`. `E` is the element type of the iterable, fixed by the object. `T` belongs to the method alone, and is chosen at each call. In `words.fold<int>(0, (sum, w) => sum + w.length)` the `T` is `int`: the starting value, the running total and the result all share it.

Another from `Map`: `V putIfAbsent(K key, V ifAbsent())`. The key you pass must be a `K`, the callback must produce a `V`, and the result is a `V`. Reading signatures this way tells you what a call can accept and return without running it.

## Common mistakes

- **Using `dynamic` or `Object` to avoid writing a type argument.** The generics page says properly specified types give better generated code, and the type-system page warns that missing information makes the analyzer fall back to `dynamic`.
- **Forgetting that `{}` has no element type.** Write `<String, int>{}`.
- **Adding to a list through a wider type.** Assigning `List<String>` to `List<Object>` is allowed, but adds can fail at run time.
- **Expecting a bound to be checked only at runtime.** A bad type argument such as `Foo<Object>()` is reported by the analyzer.
- **Using `T?` without thinking about `T` itself being nullable.** Add `extends Object` when you need to be sure.

## Try it

1. Write a generic `Pair<A, B>` class with a `swap()` method that returns `Pair<B, A>`.
2. Write `T? firstWhereOrNull<T>(Iterable<T> items, bool Function(T) test)` and use it on a list of ints and a list of strings.
3. Make a `Registry<T extends Shape>` class, then try `Registry<String>()` and read the analyzer message.
