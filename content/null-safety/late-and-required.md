---
title: "late and required"
summary: "Declare non-nullable variables that are filled in later with late, delay costly work with lazy initialization, and make named parameters mandatory."
level: "intermediate"
minutes: 13
order: 3
sources: [{"title":"Variables","url":"https://dart.dev/language/variables"},{"title":"Understanding null safety","url":"https://dart.dev/null-safety/understanding-null-safety"},{"title":"Functions","url":"https://dart.dev/language/functions"}]
see_also: ["nullable-types","type-promotion"]
terms: ["late","lazy initialization","late final","required","named parameter","definitely assigned"]
---

## The problem these two keywords solve

Non-nullable variables must have a value before you use them. Dart can check this for local variables by following your code, but it often cannot prove it for fields and top-level variables. The `late` modifier tells Dart to trust you for now and check at run time. The `required` modifier solves a related problem for named parameters: a non-nullable named parameter with no default has to be passed, so the caller must be forced to pass it.

## Local variables need no keyword

Dart tracks assignment through your control flow. A non-nullable local can be declared without a value, as long as it is **definitely assigned** before it is read, on every path. You can even declare it `final` and assign it once in each branch of an `if`. You only reach for `late` when this analysis cannot see the assignment.

Here is a local that needs no `late`:

```dart
int tracingFibonacci(int n) {
  final int result;
  if (n < 2) {
    result = n;
  } else {
    result = tracingFibonacci(n - 2) + tracingFibonacci(n - 1);
  }
  return result;
}
```

Every path assigns `result` exactly once before the `return`, so the analysis accepts a non-nullable `final` local with no initializer. The same function written with a field would not pass, because Dart cannot track which method of an object has run.

## `late`: declare now, assign later

The variables page describes two uses of `late`: declaring a non-nullable variable that is initialized after its declaration, and lazily initializing a variable. For the first use, you write `late` in front of the type and assign before you read:

```dart
late String description;

void main() {
  description = 'Feijoada!';
  print(description);
}
```

The type stays `String`, not `String?`. The guide's view is that `late` means "enforce this variable's constraints at runtime instead of at compile time". If you read the variable before it has a value, the program throws.

::example null-safety/late_errors

In the output you can see the message Dart 3.14.2 produced: `LateInitializationError: Field 'address' has not been initialized.` The example catches `Error` rather than the more specific class, because in the SDK used here the analyzer reported that `LateInitializationError` cannot be named as a type in a `catch` clause.

## `late final`: assign exactly once

Combine the two modifiers and you get a field you may assign once, at any later time, but never again. The guide says a second assignment throws, and the output above shows `Field 'id' has already been initialized.` Unlike a normal `final` field, a `late final` field does not have to be initialized in its declaration or in the constructor's initializer list. The check moves to run time. This suits state that arrives eventually and is immutable afterwards.

## `late` with an initializer is lazy

When you give a `late` variable an initializer, the documentation says the initializer runs the first time the variable is used. This helps in two cases: the value is costly and may never be needed, or the initializer needs `this`, which ordinary field initializers cannot use.

::example null-safety/late_lazy

Read the output in order. `main` starts, and the greeting is computed only when it is first read; the second read reuses it. The `Report` object is built without summing anything, and the work happens on the first read of `total`. Top-level and class variables are lazily initialized in any case, per the variables page; `late` extends that behavior to instance fields and locals.

## `required`: mandatory named parameters

Named parameters are optional unless marked `required`. The functions page says that if you give a named parameter no default and do not mark it required, its type must be nullable, because its default value will be `null`. If you want a non-nullable named parameter with no default, mark it `required` and callers must supply it. Forgetting an argument is then an analysis error.

::example null-safety/required_params

Required-ness and nullability are independent. The functions page notes a required parameter can still be nullable (`required Widget? child`). The call `describe(name: 'Alan', ..., title: null)` passes `null` on purpose: the caller must say something, even if it is "nothing".

## Choosing between `?`, `late` and `required`

| Situation | Reach for |
| --- | --- |
| `null` is a real, meaningful state | a nullable type (`String?`) |
| the value arrives after construction and must exist by the time it is read | `late` |
| the value arrives once and never changes | `late final` |
| the value is costly and may not be needed | `late` with an initializer |
| a named argument must always be provided | `required` |

## Common mistakes

- **Using `late` to avoid thinking.** Every read of a `late` variable may throw, and nothing at the use site shows it. Use it only when you are sure of the order.
- **Making a field nullable when it is never meant to be null.** The guide says that sends a confusing signal: it implies `null` is a useful value.
- **Assigning a `late final` twice.** The second assignment throws. A common cause is a method that runs more than once.
- **Expecting `required` to forbid `null`.** It only forces the caller to pass something.
- **Relying on lazy initialization for side effects.** If the initializer prints or changes state, it may run later than you expect, or never.

## Try it

1. Write a class with a `late final` field set by an `init()` method. Call `init()` twice and read the error.
2. Make a top-level `late int answer = compute();` where `compute` prints a message. Print before and after the first read.
3. Write a function with one `required` and one optional named parameter that has a default. Try calling it with the required one missing and read the analyzer message.
