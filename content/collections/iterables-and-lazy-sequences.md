---
title: "Iterables and lazy sequences"
summary: "Use Iterable methods such as where, map and take, understand that they run lazily, and write your own sequences with sync*."
level: "intermediate"
minutes: 15
order: 3
sources: [{"title":"Iterable collections","url":"https://dart.dev/libraries/collections/iterables"},{"title":"Iterable class (dart:core)","url":"https://api.dart.dev/stable/dart-core/Iterable-class.html"},{"title":"Iterable.map","url":"https://api.dart.dev/stable/dart-core/Iterable/map.html"},{"title":"Iterable.where","url":"https://api.dart.dev/stable/dart-core/Iterable/where.html"}]
see_also: ["lists-sets-and-maps","generics"]
terms: ["Iterable","lazy","iterator","predicate","generator","sync*","for-in"]
---

## What an Iterable is

The Dart tutorial defines an **Iterable** as a collection of elements that can be accessed sequentially. `Iterable` is an abstract class, so you do not construct one directly. You get one because `List` and `Set` are both iterables, as are most classes in `dart:collection`. A map is not itself an Iterable, but its `keys`, `values` and `entries` are.

The API documentation explains how access works: an Iterable gives you an **iterator**, and you step through it. Each time you ask for `iterator` you get a fresh one, so you can walk the same iterable more than once. You rarely use the iterator by hand, because the `for`-`in` loop does it for you. The tutorial calls that a for-in loop: an easy way to read the elements of an Iterable one after another.

## No `[]` on an Iterable

An Iterable has no index operator. The tutorial says the difference with a `List` is that you cannot guarantee reading by index is efficient. If you only have an Iterable, use `elementAt`, `first` or `last`, and note the tutorial's warnings: `elementAt` can be linear, `last` may have to step through every element, and using `first` or `last` on an empty Iterable throws a `StateError`. If you need index access repeatedly, call `toList()` once and index the list.

## The methods you use every day

The tutorial covers four groups: reading elements, checking conditions, filtering and mapping.

| Task | Method | Returns |
| --- | --- | --- |
| first match | `firstWhere(test, orElse: ...)` | one element; throws `StateError` if none and no `orElse` |
| all match / any match | `every(test)`, `any(test)` | `bool` |
| filter | `where(test)` | an Iterable |
| transform | `map(f)` | an Iterable |
| prefix / suffix | `take(n)`, `skip(n)`, `takeWhile`, `skipWhile` | an Iterable |
| combine | `fold`, `reduce` | one value |

A **predicate** is a function that returns `true` when an element satisfies a condition; `where`, `any` and `firstWhere` all take one.

::example collections/iterable_methods

## Lazy by design

Here is the central idea. The `Iterable` documentation says the methods that return another Iterable, such as `map` and `where`, are all **lazy**: they iterate the original as necessary, every time the returned iterable is iterated, and not before. The `map` documentation adds that the converted elements are not cached.

That has three consequences you can see in the output below.

1. Calling `where` or `map` does no work. The functions you pass do not run yet.
2. Asking for `first` only runs the pipeline as far as needed. Here the pipeline tests 1 and 2, doubles 2 and stops.
3. Iterating again repeats the work. Every `for` loop or `toList()` call runs your functions again.

::example collections/lazy_iterables

Because of the last point, avoid putting side effects (printing, counting, writing) in the function you give to `map` or `where`. The documentation itself warns that since an iterable may be iterated more than once, it is not recommended to have detectable side effects in the iterator.

## Keep the results with toList

When you want to compute once and reuse, call `toList()` at the end of the chain. You get a real `List` with indexing and a fixed snapshot of the values.

::example collections/iterable_vs_list

The log shows that two `toList()` calls on the lazy iterable ran the mapping function eight times, while the list you keep just holds the results.

The null-safety guide describes a classic bug that follows from this: `List<int> filterEvens(List<int> ints) => ints.where(...)` used to compile and then fail at runtime, because `where` returns an Iterable, not a List. Today the analyzer rejects it. Add `.toList()` if you need a list.

## Writing your own sequences with `sync*`

A function marked `sync*` that returns an `Iterable<T>` is a **generator**. Each `yield` hands out one element, and the function body runs only as far as the consumer asks. That makes endless sequences possible, as long as the consumer stops. `Iterable<int>.generate(n, f)` is a shorter way to produce `n` computed values.

::example collections/generated_sequences

The `producing` lines show the pull model. Building `naturals().take(3)` prints nothing; `toList()` then pulls exactly three values. Never call `toList()` on an endless sequence with no `take`, because it would run until memory is exhausted.

## Iterables of other collections

You can turn one kind of collection into another through iterables. `toSet()` gives a `Set` with the same elements, which removes duplicates. `expand` turns each element into zero or more elements and joins the results, so `[[1, 2], [3]].expand((l) => l)` produces `1, 2, 3`. A map's `keys`, `values` and `entries` are Iterables, so everything in this lesson works on them too.

The `Iterable` documentation gives the guideline that a generated sequence should be the same one every time it is iterated, if the computation does not depend on other objects that may change. That is the contract a `sync*` function or `Iterable.generate` should keep, and it is another reason to keep side effects out of them.

## Common mistakes

- **Iterating a lazy iterable twice and expecting one run.** Store the result with `toList()` if the function is costly or has effects.
- **Calling `first`, `last` or `reduce` on something that may be empty.** They throw `StateError`. Check `isEmpty` first, or give `firstWhere` an `orElse`.
- **Using `singleWhere` for "find one".** It throws if zero or many elements match, and it walks the entire iterable.
- **Returning an Iterable where a List is declared.** Convert it.
- **Changing the source collection while a lazy iterable over it is still in use.** The `Set` documentation forbids this explicitly for iterables backed by the set.

## Try it

1. Take the numbers 1 to 20 and print the squares of the odd ones that are above 50, using `where`, `map` and `take`.
2. Add a `print` inside the `where` function and call `toList()` twice. Explain the output.
3. Write a `sync*` function `fibonacci()` that never ends, and print its first ten values with `take(10)`.
