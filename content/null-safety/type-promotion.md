---
title: "Type promotion"
summary: "See how Dart narrows a nullable or general type to a more specific one after a check, and what to do when promotion does not happen."
level: "intermediate"
minutes: 14
order: 4
sources: [{"title":"Understanding null safety","url":"https://dart.dev/null-safety/understanding-null-safety"},{"title":"Fixing type promotion failures","url":"https://dart.dev/tools/non-promotion-reasons"},{"title":"Functions","url":"https://dart.dev/language/functions"}]
see_also: ["nullable-types","late-and-required"]
terms: ["type promotion","flow analysis","reachability analysis","private final field","Never"]
---

## What promotion is

Once you check that a value is not null, you want to use it as a non-null value. Dart does this for you. The documentation defines **type promotion** this way: it occurs when flow analysis can soundly confirm that a variable of type `T` actually refers to an object of a subtype `S` of `T`; the variable is then promoted to `S`. As a special case, a nullable type can be promoted to its non-nullable counterpart once the analysis confirms the value is not null.

**Flow analysis** is the compiler's tracking of what must be true at each point of a function, based on the checks and returns you wrote. Promotion is its visible result: a variable's type changes between the check and the use.

## Null checks promote

Test with `!= null` or `== null`, and the variable's type narrows in the branch where the answer is known.

::example null-safety/promotion_basics

Look at `length1` and `length2`. In the first, the `if (s != null)` body treats `s` as a `String`. In the second, an early `return` handles the null case, and the rest of the function treats `s` as a `String`. The understanding-null-safety guide says reachability analysis accounts for `return`, `break`, `throw` and any other way execution can end early, which is why both shapes work.

The same mechanism handles ordinary type tests. After `if (value is String)`, a variable declared as `Object` is promoted to `String` inside the block, so you can call `value.length`. The `is!` form promotes in the opposite branch, which combines with an early return.

Other forms promote too. The guide lists explicit casts with `as`, assignments, and the postfix `!` operator as causes of promotion.

## What can be promoted

Locals and parameters promote, subject to the rules below. Fields were limited for years. The guide states that field promotion works for private final fields as of Dart 3.2. A public field, or one that is not final, does not promote, because another piece of code (a subclass overriding a getter, or a method assigning it) could change it between your check and your use.

::example null-safety/field_promotion

In `Box`, `_label` is private and final, so `if (_label != null)` lets you call `_label.length`. `note` is public, so the example copies it into a local variable first. This is the first fix the documentation recommends: assign the property's value to a local variable of the type you need, and make the local `final` so you cannot accidentally update it when you meant to update the field.

The non-promotion page gives a separate reason for each kind of member that does not promote:

| Not promoted | The reason the page gives |
| --- | --- |
| a public field | other libraries can override it with a getter, which might not return a stable value |
| a non-final field | it could change between the test and the use |
| a getter | the compiler cannot guarantee the same result every time |
| an `external` field | it is essentially an external getter |

Seeing the reason helps you pick the fix. Making a field private and final often fixes it at the source, when the design allows.

If your code or `pubspec.yaml` targets a language version before 3.2, field promotion is not available, and the analyzer message says so.

## Promotion can end

A promotion lasts only while Dart can prove the value stays the same. In the Dart 3.14.2 analyzer, a variable that is assigned after a null check is reported as `could not be promoted due to an assignment`, because the new value might be null. The same analyzer also refused to promote a local that a closure assigns. Both cases are in the example below. The non-promotion page lists many other causes, each with a fix.

::example null-safety/promotion_lost

The example also uses a function that returns `Never`. The guide says that in the language, the static type of a `throw` expression is `Never`, and a function declared to return `Never` tells flow analysis that execution cannot continue after the call. So after `if (maybe == null) fail(...)`, the variable is promoted to non-null, just as if you had written `throw` directly.

## When promotion fails

When the analyzer refuses to promote, the non-promotion page gives three usual fixes:

1. assign the value to a local variable and check that;
2. add an explicit null check;
3. use `!` (or `as` for a type check) as a redundant check.

The page itself cautions about the third: redundant checks overrule the compiler, so they can introduce a bug if your reasoning is wrong. The local variable is usually the safer choice because the compiler checks your work.

## Common mistakes

- **Checking a public field and using it later.** `if (obj.name != null) obj.name.length` does not compile when `name` is a public field. Copy it to a local first.
- **Re-checking after promotion.** A second null check on a value already known not to be null produces an unnecessary-code warning. The guide wants those warnings so the meaningful checks stand out.
- **Assuming a promotion survives an assignment.** After `name = other;` the variable has whatever type `other` allows.
- **Using `!` instead of understanding why promotion failed.** The analyzer's message names the reason.
- **Forgetting the language version.** Field promotion needs 3.2 or later in the library's own language version.

## Try it

1. Write `int sizeOf(List<int>? items)` three ways: with an `if`, with an early return, and with `??`. Confirm all three agree.
2. Create a class with a public nullable field, try to use it after a null check, read the error, then fix it with a local variable.
3. Write a `Never` function that throws a custom error, and use it as the "else" case of a null check.
