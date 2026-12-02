---
title: "Functions"
summary: "Declare functions with positional, optional and named parameters, use closures and tear-offs, and return several values with a record."
level: "beginner"
minutes: 14
order: 3
sources: [{"title":"Functions","url":"https://dart.dev/language/functions"},{"title":"Records","url":"https://dart.dev/language/records"},{"title":"Variables","url":"https://dart.dev/language/variables"}]
see_also: ["records-and-patterns","late-and-required"]
terms: ["parameter","named parameter","closure","tear-off","arrow syntax","getter"]
---

A function packages a piece of work under a name. In Dart, functions are also objects: the functions page says they have a type, `Function`, and can be assigned to variables or passed as arguments.

## Declaring a function

A function has a return type, a name, a parameter list and a body. For a body with a single expression you can use the arrow form. The page says `=> expr` is shorthand for `{ return expr; }`, and that only an expression can appear between the arrow and the semicolon, so you cannot put an `if` statement there, though a conditional expression is fine.

The page also says that although Effective Dart recommends type annotations for public APIs, a function still works when you leave the types out. A function that returns no value is declared `void`, and the page says that without a `return`, a function returns `null` implicitly.

## Parameters

A function can have any number of required positional parameters, followed either by named parameters or by optional positional parameters, but not both.

**Named parameters** go in braces `{ }`. They are optional unless marked `required`. If you give no default value and do not mark one `required`, its type must be nullable, because the default is `null`. A default must be a compile-time constant. Callers write `name: value`. The page notes that named arguments can appear anywhere in the argument list.

**Optional positional parameters** go in square brackets `[ ]`, and follow the same rule about nullable types or defaults.

::example language/functions_params

`enableFlags()` shows defaults, and `enableFlags(bold: true)` overrides one by name. `say` has an optional positional `device`, which is `null` when omitted, so the body tests it. `intro` shows `required`, and the last call passes the arguments in a different order than they are declared, which is fine for named arguments. A parameter marked `required` can still be nullable, as the page notes.

## main

The page says every app needs a top-level `main()` function, which returns `void` and has an optional `List<String>` parameter for arguments.

## Functions as values

Because functions are objects you can pass them around. The page shows passing a named function to `forEach`, and assigning an anonymous function to a variable.

An **anonymous function** (also called a lambda or closure) has the same parts as a named one without the name. `list.map((item) => item.toUpperCase())` passes one to `map`.

A **function type** is the header with the name replaced by `Function`, for example `void Function(String, {String greeting})`. A `typedef` gives a function type a name.

A **closure** is a function object that can use variables from the scope where it was created, even after that scope has finished. The page's example is `makeAdder`, whose returned function remembers `addBy`.

::example language/functions_first_class

`makeAdder(2)` and `makeAdder(4)` create two functions, each with its own `addBy`. The `counter` function returns a closure that keeps updating its own `count`, so three calls print `3` the last time. The variable `g` has a function type and holds the `greet` function, called with a named argument.

## Tear-offs

When you refer to a function or method without parentheses, Dart creates a **tear-off**: a closure with the same parameters that calls the underlying function. The page recommends a tear-off over a lambda that only forwards its arguments. So `[1, 2, 3].forEach(print)` is preferred to `forEach((n) { print(n); })`.

## Lexical scope

Dart is lexically scoped. The page says you can follow the curly braces outwards to see if a variable is in scope, and a nested function can use variables from every enclosing level, up to the top level.

## Getters, setters, records and generators

Every property access is a call to a getter or a setter, and you can declare your own with `get` and `set`. The page's example uses a top-level getter and setter to give controlled access to a private variable, which in Dart is one whose name starts with an underscore.

To return more than one value, the page suggests a record: `(String, int) foo() { return ('something', 42); }`. The next lesson covers records and patterns.

A **generator** produces values lazily. A function marked `sync*` returns an `Iterable`, and `async*` returns a `Stream`. The example below also shows a function with no return, called `foo`, whose call prints `null`.

::example language/functions_misc

The output shows the order of events: `getter used` prints before `HELLO`, because the getter runs while the string is being built for `print`. Assigning `secret = ...` runs the setter. The call to `foo()` prints `null`, which matches the page's statement that a function without a return value returns `null`.

## Common mistakes

- **Giving a named parameter a non-nullable type with no default and no `required`.** The analyzer rejects it, because the default would be `null`.
- **Mixing optional positional and named parameters in one declaration.** Choose one.
- **Using `{ }` after `=>`.** An arrow takes an expression. Braces after it would make a map or set literal, not a body.
- **Forgetting `return` in a block body.** A function written with braces returns `null` unless you return something.
- **Wrapping a function in a lambda that only forwards.** A tear-off is shorter.
- **Expecting a closure to copy a variable.** It uses the variable itself. Later changes are seen, as the counter example shows.

## Try it

1. Write `String describe(String name, {int? age, String city = 'unknown'})` and call it three ways: name only, with `age`, and with both named arguments in reverse order.
2. Write a function `compose(int Function(int) f, int Function(int) g)` that returns a new function applying `g` then `f`.
3. Replace the lambda in `apply((a, b) => a * b, 6, 7)` with a tear-off of a top-level function you define.
