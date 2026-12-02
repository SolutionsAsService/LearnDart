---
title: "Null-aware operators"
summary: "Use ?., ??, ??=, ?[ ] and null-aware cascades and collection elements to handle missing values without long if statements."
level: "beginner"
minutes: 13
order: 2
sources: [{"title":"Operators","url":"https://dart.dev/language/operators"},{"title":"Understanding null safety","url":"https://dart.dev/null-safety/understanding-null-safety"},{"title":"Collections","url":"https://dart.dev/language/collections"}]
see_also: ["nullable-types","type-promotion"]
terms: ["null-aware operator","if-null operator","short-circuit","null-aware assignment","null-aware cascade"]
---

## Why these operators exist

A value of a nullable type such as `String?` cannot be used like a plain `String`. You could check it with an `if` every time, but that gets long. Dart gives you a small family of **null-aware operators** that handle the common cases in one expression. Each one has a visible `?` in it, so you can see exactly where `null` may flow.

| Operator | Name | Meaning |
| --- | --- | --- |
| `a?.b` | conditional member access | the member of `a`, or `null` if `a` is null |
| `a ?? b` | if-null | `a` if it is not null, otherwise `b` |
| `a ??= b` | null-aware assignment | assign `b` to `a` only if `a` is null |
| `a?[i]` | null-aware index | `a[i]`, or `null` if `a` is null |
| `a?..m()` | null-aware cascade | run the cascade only if `a` is not null |
| `...?c` | null-aware spread | spread `c`, or nothing if it is null |
| `?x` | null-aware element | include `x` in a collection only if it is not null |

## `?.` gives null instead of crashing

The documentation describes `foo?.bar` as selecting property `bar` from `foo` unless `foo` is null, in which case the value of the expression is `null`. The result type is nullable, because it may be `null`.

## `??` supplies a fallback

The documentation defines `expr1 ?? expr2` as: if `expr1` is non-null, return its value; otherwise evaluate and return `expr2`. It is also called the if-null operator. A typical use is `name ?? 'Guest'`.

Each of these replaces a longer form. The operators page shows that `name ?? 'Guest'` can be written at least two other ways, with `name != null ? name : 'Guest'` or with a full `if`/`else`, but not as succinctly. According to the operator precedence table on that page, `??` binds more loosely than `||` and more tightly than the `?:` conditional operator, so `a ?? b || c` groups as `a ?? (b || c)` and you should add parentheses when you mix them.

## `??=` fills in a missing value

`b ??= value` assigns only if `b` is null. Otherwise `b` stays the same. It is handy for caches and for defaults on parameters you want to reassign.

::example null-safety/null_aware_basics

In that example the `fill` function takes a `String?`, assigns a default if needed, and prints. The value `'given'` survives because `??=` leaves a non-null variable alone.

## A null-aware operator short-circuits the whole chain

This is the part that surprises people who know older Dart. The documentation explains that when a null-aware operator is used in a method chain and the receiver is null, the rest of the chain is skipped. So you need only one `?.` at the point where null can enter:

```dart
print(thing?.doohickey.gizmo);
```

If `doohickey` has a non-nullable type, a second `?.` before `gizmo` would only produce an "unnecessary code" warning. The reverse also holds: when you see `thing?.doohickey?.gizmo`, you know `doohickey` itself can be null. Each `?.` marks a distinct way that `null` can enter the chain.

::example null-safety/short_circuit_chain

Parentheses end the short-circuit. In the last two lines of the example, `text?.trim().toString().length` skips everything and gives `null`. But `(text?.trim()).toString().length` first finishes the parenthesized part (which is `null`), then calls `toString()` on `null`, giving the string `'null'` and a length of 4.

## Index, cascade and collection forms

The same idea extends to other syntax. `receiver?[index]` reads an element only if the receiver is not null. A cascade that starts with `?..` skips all of its operations when the target is null. In collection literals, `...?items` spreads a possibly-null collection, and `?value` adds an element only if it is not null. The collections documentation says null-aware elements require a language version of at least 3.8.

::example null-safety/null_aware_index_cascade

Pay attention to the last line of the output. `[1, ?absent, ?present]` leaves out `absent` because it is null, so the list has two elements. Without the `?` the list would hold a `null`.

## There is no null-aware call operator

The Dart team's null-safety guide notes there is no null-aware function call operator. If `function` might be null, write `function?.call(arg1, arg2)`.

## Choosing between `?.`, `??` and a check

Use `?.` when "nothing" is an acceptable result and the next step can handle a nullable value. Use `??` when you can name a sensible default and want a non-nullable result. Use a plain `if` check when the two cases need different work, such as logging an error for the missing value. The null-aware operators are for the cases where the shorter form says the same thing.

Cascades deserve a note. The operators page says that if the object a cascade works on can be null, you start the cascade with `?..`, and that this guarantees none of the cascade's operations are attempted on the null object. Only the first cascade section needs the `?`; the following `..` sections belong to the same cascade.

## Common mistakes

- **Using `?.` on a value that cannot be null.** The analyzer reports an unnecessary null-aware operator. Remove the `?`; it tells readers something false.
- **Forgetting that `?.` returns a nullable result.** `user?.name.length` is an `int?`, not an `int`. Add `?? 0` or a check before you use it as a number.
- **Using `??` when the left side is already non-null.** The right side is dead code, and the analyzer says so.
- **Adding a second `?.` "to be safe".** Extra `?.` operators hide which step can really be null.
- **Mixing up `??=` and `??`.** `??` computes a value; `??=` stores one.

## Try it

1. Write `int? parse(String s)` using `int.tryParse`. Print `parse('42')`, `parse('x')` and `(parse('x') ?? -1) + 1`.
2. Build a list literal that includes `...?` for one list that is null and one that is not. Print the result.
3. Make a nested class chain `A -> B? -> C`, with `B?` a nullable field of `A`. Write the shortest expression that reads `c.value` and gives `null` when `b` is missing.
