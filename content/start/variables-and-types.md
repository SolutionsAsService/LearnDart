---
title: "Variables and types"
summary: "Declare variables with var, explicit types, final and const, and know what a nullable or late variable is before you use one."
level: "beginner"
minutes: 12
order: 4
sources: [{"title":"Variables","url":"https://dart.dev/language/variables"},{"title":"Built-in types","url":"https://dart.dev/language/built-in-types"},{"title":"Dart overview","url":"https://dart.dev/overview"}]
see_also: ["nullable-types","late-and-required","strings-and-numbers"]
terms: ["variable","type inference","final","const","nullable","late"]
---

A variable is a name that refers to a value. Dart gives you several ways to declare one, and the choice tells both the compiler and the reader something about how the value will be used.

## var and explicit types

The variables page opens with `var name = 'Bob';` and explains that variables store references. The variable `name` refers to a `String` object, and its type is inferred to be `String`. You can say the type yourself instead:

```dart
String name = 'Bob';
Object name2 = 'Bob'; // if the variable is not limited to one type
```

The page says that if an object is not restricted to a single type, you can specify `Object` (or `dynamic` if necessary). It also notes that it follows the style guide recommendation of using `var` rather than type annotations for local variables.

::example start/variables_declare

The built-in types are `int`, `double`, `bool`, `String` and others. `int` and `double` are both subtypes of `num`, so a `num` variable can hold either. In the example `either` starts as the integer `1`, and after `either += 2.5` it holds `3.5`, so its runtime type is `double`. Reassigning a `var` is allowed as long as the new value fits the inferred type: `name = 'Alice'` works, while `name = 5` would be an error.

## Final and const

If you never intend to change a variable, the page says to use `final` or `const`. A `final` variable can be set only once. A `const` variable is a compile-time constant, and const variables are implicitly final.

| Keyword | When the value is fixed | Typical use |
| --- | --- | --- |
| `var` | never fixed | a local that changes |
| `final` | at the first assignment, possibly at run time | a value you compute once |
| `const` | at compile time | numbers, strings, constant collections |

For `const`, the page says to set the value to a compile-time constant such as a number or string literal, a `const` variable, or the result of arithmetic on constant numbers. At class level you mark it `static const`. The page also says instance variables can be `final` but not `const`.

::example start/variables_final_const

There are two different things here. A `final` variable cannot be reassigned, but the object it refers to can still change: `list.add(3)` works. The documentation says it plainly: although a `final` object cannot be modified, its fields can be changed, while a `const` object and its fields cannot. That is why adding to `frozen` throws an `UnsupportedError`, which the program catches and reports.

## Null safety: nullable types

The variables page covers null safety briefly. By default a type does not allow `null`. To allow it, add `?` to the type: `String?` can be `null` or a string, while `String` cannot be `null`.

The page makes two rules explicit. First, a variable of a nullable type that is not initialized has the value `null`, even if it is numeric, because numbers are objects. Second, a non-nullable variable must be given a value before you use it, though a local variable does not have to be initialized at its declaration. The page's own example declares `int lineCount;` and assigns it in both branches of an `if` and `else`, then prints it, which is valid because Dart can tell it is set.

## Late variables

The `late` modifier has two uses according to the page: declaring a non-nullable variable that is initialized after its declaration, and initializing a variable lazily. Analysis often can tell a variable is set before use, but not always. The page names top-level and instance variables as common cases where it cannot, and says that if you are sure the variable is set before use you can mark it `late`. If you fail to initialize a `late` variable, a runtime error occurs when it is used. When a `late` variable has an initializer, the initializer runs the first time the variable is used.

::example start/variables_null_late

In the output, `lineCount` prints as `null` and then `4`. The `total` variable is declared without a value and assigned in each branch. `description` is declared `late` at the top and assigned in `main`. `expensive` is `late final` with an initializer: the text `computing...` appears after `before use` and only once, even though `expensive` is printed twice, which shows the initializer ran at first use and the result was kept.

## Other things in the documentation

The page notes that top-level and class variables are lazily initialized: the initialization code runs the first time the variable is used. It also describes wildcard variables, named `_`, which are non-binding placeholders and need a language version of at least 3.7. We do not use them in this course until they help.

## Common mistakes

- **Assigning to a `final`.** A second assignment is an error. Use `var` if the value must change.
- **Thinking `final` makes a collection immutable.** It only stops reassigning the variable. Use a `const` collection or an unmodifiable one if the contents must not change.
- **Using `const` for a value computed at run time.** `const` needs a compile-time constant. Use `final` instead.
- **Reading a variable before it has a value.** A non-nullable variable must be assigned first, and a `late` variable that never was throws at run time.
- **Making everything nullable.** `String?` forces every use to deal with `null`. Use it only when no value is a real state of your data.
- **Changing a `var` to another type.** A `var name = 'Bob';` stays a `String`. If a variable must hold values of different types, declare it as `Object` or `Object?` from the start.

## Try it

1. In `variables_declare`, change `age` to `Object` and try `age + 1`. Read the analyzer's message and say why `int` allowed it.
2. In `variables_final_const`, change `final started = 'now';` to `const`. Does it still work? Then replace the string with something computed at run time, such as `DateTime.now().toString()`, and read the error. Do not keep that line in your final program.
3. In `variables_null_late`, delete the line that assigns `description`, then run the program and read the error you get when it is used.
