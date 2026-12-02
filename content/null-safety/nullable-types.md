---
title: "Nullable types"
summary: "Tell non-nullable types from nullable ones, declare each kind, and know what Dart lets you do with a value that might be null."
level: "beginner"
minutes: 12
order: 1
sources: [{"title":"Sound null safety","url":"https://dart.dev/null-safety"},{"title":"Understanding null safety","url":"https://dart.dev/null-safety/understanding-null-safety"},{"title":"Collections (Maps)","url":"https://dart.dev/language/collections"}]
see_also: ["null-aware-operators","type-promotion"]
terms: ["null safety","non-nullable type","nullable type","null","Object?","not-null assertion"]
---

## Types are non-nullable by default

In Dart, a variable declared as `String` always holds a string. It cannot hold `null`. The Dart documentation calls this **null safety**: types are non-nullable by default, and the analyzer and compilers catch unsafe use of values that might be null before your program runs. Dart has enforced sound null safety since Dart 3, so every program you write today follows these rules.

A **non-nullable type** is a type such as `int`, `String` or `List<int>` that never holds `null`. If you try to assign `null` to one, you get an analysis error, not a crash at run time.

`null` is still useful. It is how you say "there is no value here": an optional parameter that was left out, a lookup that found nothing, a field that has not been filled in yet. To allow it, you add a `?` to the type. A **nullable type** such as `String?` or `int?` accepts every value of the plain type and also `null`.

| Declaration | Can hold `'Ada'` | Can hold `null` |
| --- | --- | --- |
| `String name` | yes | no |
| `String? nickname` | yes | yes |
| `List<String?> items` | yes (a list) | no, but its elements can be null |
| `List<String>? maybeItems` | yes | yes, the whole list may be absent |

Notice that `?` goes where the nullability applies. `List<String?>` is a list whose elements may be null; `List<String>?` is a list that may itself be null.

::example null-safety/nullable_basics

A variable of a nullable type that has no initializer starts out as `null`. Dart does not demand an initial value for it, because `null` is a legal value of its type.

## What you can do with a nullable value

Here is the key rule: the only members you may use on a nullable value are the ones that both the plain type and `Null` have. The Dart documentation lists them: `toString()`, `==` and `hashCode`. That is why you can print a nullable value, compare it, use it in string interpolation, store it in a set or use it as a map key.

You cannot call `length` on a `String?`, because that would fail if the value is null. Dart refuses to compile the call instead of letting it crash later.

The type hierarchy explains the rest. A `String` can always go where a `String?` is expected, because every string is also a valid nullable string. The other direction does not work: passing a `String?` where a `String` is required is an error, because the value might be `null`. The documentation also says that Dart removed implicit downcasts for this reason, so you must write the cast yourself if you want one.

## The top type is `Object?`

`Object` no longer means "any value". It means any value except `null`. If you want a variable that can hold absolutely anything, including `null`, use `Object?`. The example above does this with `List<Object?>`.

## Where you meet nullable types

Nullable types appear all over real code. The most common place is a map lookup. The `[]` operator on a map returns `null` when the key is missing, so its result has the type `V?`.

::example null-safety/map_lookup_nullable

The second half of that example shows a trap: if the map's value type is itself nullable (`Map<String, String?>`), then `null` from `[]` can mean "key missing" or "key present with a null value". Use `containsKey` when the difference matters.

Optional parameters are the other common case. A positional or named parameter that the caller may leave out must either have a nullable type or a default value.

## Turning a nullable value into a non-nullable one

You have three honest options.

1. **Check it.** Test `value == null` or `value != null`. Inside the branch where the value is known not to be null, Dart treats it as the non-nullable type. This is called promotion and has its own lesson.
2. **Give it a fallback.** The `??` operator supplies a default. See the next lesson.
3. **Assert it.** A postfix `!` (the **not-null assertion**) says "I know this is not null". Dart inserts a runtime check, and if you are wrong, the program throws.

::example null-safety/bang_operator

In the Dart 3.14.2 SDK used to record that output, the failed `!` threw a `TypeError` with the message `Null check operator used on a null value`. The documentation is blunt about the tradeoff: the cast must be checked at run time and may fail, but you control where such casts go, and you can see them in the code.

## Common mistakes

- **Making everything nullable to silence an error.** A `?` tells every reader that `null` is a meaningful value there. If it is not, fix the real cause, such as an uninitialized field.
- **Sprinkling `!` everywhere.** Each `!` is a promise the compiler cannot check. Prefer a null check, a fallback or a different design.
- **Confusing `String?` with an empty string.** `null` means "no value"; `''` is a value. Treat them separately.
- **Expecting `==` null checks to be needed on non-nullable types.** If a type is non-nullable, a comparison with `null` is reported as unnecessary code.

## Try it

1. Write a function `String? firstWord(String text)` that returns `null` for an empty string. Call it with both kinds of input and print the results.
2. Create a `Map<String, int>` and look up a key that is not there. Print the type of the variable you store the result in, then try to add 1 to it and read the error.
3. Declare a `List<int?>` and a `List<int>?`. Assign `null` to each, and note which assignments the analyzer accepts.
