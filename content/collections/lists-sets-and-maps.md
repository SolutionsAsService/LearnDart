---
title: "Lists, sets and maps"
summary: "Choose between List, Set and Map, create each, add, read and remove elements, and know which are growable, ordered or unique."
level: "beginner"
minutes: 14
order: 1
sources: [{"title":"Collections","url":"https://dart.dev/language/collections"},{"title":"List class (dart:core)","url":"https://api.dart.dev/stable/dart-core/List-class.html"},{"title":"Set class (dart:core)","url":"https://api.dart.dev/stable/dart-core/Set-class.html"},{"title":"Map class (dart:core)","url":"https://api.dart.dev/stable/dart-core/Map-class.html"}]
see_also: ["collection-literals","iterables-and-lazy-sequences"]
terms: ["list","set","map","growable","fixed-length list","insertion order","key"]
---

## Three built-in collections

Dart has built-in support for three kinds of collections, and the language documentation introduces each with a literal syntax.

| Collection | What it holds | Literal | Look things up by |
| --- | --- | --- | --- |
| `List<E>` | an ordered group of elements, duplicates allowed | `[1, 2, 3]` | position (index) |
| `Set<E>` | an unordered group of unique elements | `{1, 2, 3}` | membership |
| `Map<K, V>` | key-value pairs, each key once | `{'a': 1}` | key |

Dart infers the element types from the literal. `[1, 2, 3]` is a `List<int>`; if you then add a non-integer, the analyzer or runtime reports an error.

## Lists

A **list** is the array of other languages: an ordered group with zero-based indexing. The first element is at index 0 and the last is at `list.length - 1`. You read and write with `[]`, and the `first` and `last` getters are shortcuts.

::example collections/lists_basics

`add` puts an element at the end, `insert` puts one at a position, and `remove` deletes an element by value. Out-of-range reads throw a `RangeError`, as the last lines show.

### Three kinds of list

The `List` class documentation describes **fixed-length** lists, which throw when you use operations that change the length, and **growable** lists, which have the full API. The default list created by `[]` is growable. `List<int>.filled(5, 0)` makes a fixed-length list. A list you create with `const` is a compile-time constant and cannot be changed; the language documentation shows that an attempt to assign to its elements causes an error.

::example collections/list_kinds

All three failures in that output are `UnsupportedError`s. The last case is different: changing a list's length while a `for` loop walks it breaks the iteration. The `Iterable` documentation says that changing a collection while it is iterated is generally not allowed, and that it is typically signalled with a `ConcurrentModificationError` the next time the iterator advances.

## Sets

A **set** is an unordered collection of unique elements. Creating one from a literal with duplicates keeps one copy. Adding an element that is already present does nothing, and `add` tells you which happened by returning `true` or `false`. The `Set` documentation says the default implementation, `LinkedHashSet`, treats objects as the same when they are equal by `==` and `hashCode`. Sets also have `union`, `intersection` and `difference`.

::example collections/sets_basics

A common use is removing duplicates: `list.toSet().toList()`. The `{}` syntax is easy to get wrong for an empty set, so write `<String>{}` or assign `{}` to a variable declared as a `Set`. A bare `var names = {};` makes a map.

## Maps

A **map** pairs each **key** with a value. Keys are unique; values may repeat. A lookup with `[]` returns `null` if the key is not there, so the result type is nullable. Assigning with `[]=` adds a new pair or replaces the value of an existing key.

::example collections/maps_basics

Two idioms appear there. The first is counting: `counts[word] = (counts[word] ?? 0) + 1`, where `??` replaces the missing `null` with zero. The second is grouping: `putIfAbsent` returns the existing value for a key or stores and returns a new one, which suits a map of lists.

## Order of iteration

Whether you get elements back in the order you added them depends on the implementation. The `Map` documentation says the default `Map()` creates a `LinkedHashMap`, which iterates in insertion order; a plain `HashMap` is unordered, and a sorted map such as `SplayTreeMap` iterates keys in sorted order. The `Set` documentation gives the same split for `LinkedHashSet`, `HashSet` and `SplayTreeSet`. If you need sorted output, import `dart:collection` and use the sorted types or sort a copy.

::example collections/map_order

Notice that removing a key and adding it again moves it to the end, while updating the value of an existing key keeps its position.

## Choosing a collection

Start from the question you will ask most often.

- "What is at position 3, and in what order do things come?" Use a **list**.
- "Have I seen this value before?" or "give me each distinct value" Use a **set**.
- "What is the value for this name or id?" Use a **map**.

If you are unsure, start with a list. It is the most general of the three, and you can always call `toSet()` or build a map from it later.

## Other ways to create them

Literals are the usual way, but each type has constructors. The `Map` class documentation lists `Map()`, which creates an empty `LinkedHashMap`, `Map.from(other)`, which copies another map, and `Map.fromEntries(entries)`, which builds a map from an iterable of `MapEntry` objects. For lists, `List<int>.filled(n, value)` makes a fixed-length list and `List<int>.unmodifiable(source)` makes a read-only copy. A `const` collection is created once at compile time and shared.

Maps can be iterated through their `keys`, `values` and `entries`, each of which is an Iterable. The first example above used `entries` with a record pattern, `MapEntry(:key, :value)`, to name the key and value in a `for` loop.

## Common mistakes

- **Treating a null from a map lookup as an error.** `map[key]` is `null` when the key is missing, and it is also `null` if you stored a `null`. Use `containsKey` when it matters.
- **Calling `add` on a fixed-length, unmodifiable or `const` list.** It throws `UnsupportedError`.
- **Modifying a collection inside a loop over it.** Build a new list or collect changes and apply them afterwards.
- **Writing `var x = {};` and expecting a set.** It is a map.
- **Relying on set or map order without checking.** The default types keep insertion order, but other implementations do not.

## Try it

1. Count how many times each letter appears in a word, using a `Map<String, int>`. Print the keys in sorted order.
2. Given two lists of names, print the names that appear in both, without duplicates, using sets.
3. Make a fixed-length list of five zeros, set every element to its index, then try to add a sixth element and read the message.
