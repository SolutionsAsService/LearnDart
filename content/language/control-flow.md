---
title: "Control flow"
summary: "Choose between paths with if, switch and switch expressions, and repeat work with for, while, break, continue and labels."
level: "beginner"
minutes: 14
order: 2
sources: [{"title":"Branches","url":"https://dart.dev/language/branches"},{"title":"Loops and control flow","url":"https://dart.dev/language/control-flow"},{"title":"Patterns","url":"https://dart.dev/language/patterns"}]
see_also: ["records-and-patterns","functions"]
terms: ["branch","loop","switch expression","guard clause","exhaustiveness","label"]
---

Control flow decides which code runs and how many times. Dart has the familiar `if`, `switch`, `for` and `while`, plus a few newer forms that use patterns: `if-case`, `switch` expressions and guard clauses.

## if and else

The branches page says an `if` statement can have optional `else` clauses and that the condition must be an expression that evaluates to a boolean. There is no truthiness: a number or a string is not a condition. The built-in types page makes the same point, saying you cannot write `if (nonBooleanValue)` and should check explicitly, as in `fullName.isEmpty` or `hitPoints == 0`.

The conditional expression `condition ? a : b` picks a value, and it is useful when you need an expression rather than a statement.

## switch statements

A `switch` statement compares a value with a series of cases. The page says each case is a pattern, that non-empty case bodies jump to the end of the switch when done, and that you do not need `break`. Use `default` or `_` for the case that matches anything else. Empty cases fall through to the next case, so several can share one body, and you can write logical-or patterns such as `'close' || 'shut'` in a single case.

## switch expressions

A `switch` expression produces a value. The page says it can appear wherever an expression is allowed, except at the start of an expression statement. Compared with the statement form:

- cases do not start with the word `case`;
- each body is a single expression, and the pattern and body are separated by `=>`;
- cases are separated by commas;
- there is no implicit fall-through for empty cases;
- the catch-all is written `_`.

Relational patterns such as `>= 90` work as cases, which is handy for ranges.

::example language/control_flow_if_switch

`describe` uses `if`, `else if` and `else`. `command` uses a `switch` statement with a logical-or case. `grade` is a `switch` expression with relational patterns, tried in order. The `if (pair case [int x, int y])` line is an if-case, which the page describes as a way to match and destructure against a single pattern. The branch runs only if the list has two integers, and `x` and `y` are in scope inside it. The page notes that case clauses in `if` need a language version of at least 3.0.

## Enums, guards and exhaustiveness

The page explains exhaustiveness checking: the compiler reports an error if a value could enter a `switch` without matching any case. A `default` or `_` case covers everything. Enums and sealed types are special, because their possible values are known and the compiler can check every one is handled without a default.

A **guard clause** adds a condition after a pattern with the keyword `when`. The page says that when the guard is false, execution continues with the next case rather than leaving the whole switch.

::example language/control_flow_switch_enum

If you add a fourth value to `Light` and do not add a case for it, the analyzer reports an error in `action`. That is the benefit: the compiler tells you where to update the code.

## for loops

The loops page shows the standard `for (var i = 0; i < 5; i++)` loop and the `for-in` loop for iterating over an `Iterable` such as a list or set. Use `for-in` when you do not need the counter. Reassigning the loop variable in a for-in changes only that local variable, not the collection.

The page also points out that closures inside Dart's `for` loops capture the value of the index, which avoids a pitfall it describes in JavaScript. The last lines of the next example show it.

## while, do-while, break, continue and labels

A `while` loop tests its condition before each pass, and `do-while` tests it after, so the body of a `do-while` runs at least once. `break` leaves the loop, and `continue` skips to the next iteration.

A **label** is an identifier followed by a colon before a statement. The page says `break label;` ends the labeled statement and `continue label;` skips to the next iteration of it. This is how you leave an outer loop from inside an inner one.

::example language/control_flow_loops

Look at three results. The `even` lines show `continue` skipping odd numbers and `break` stopping at 5, so only `2` and `4` print. In the labeled loop, the pass with `i=2 j=2` runs `break outer`, so the output stops after `i=2 j=1`. The two `captured` lines print `0` and `1`, matching the loops page.

## Common mistakes

- **Using a non-boolean as a condition.** `if (name)` and `while (count)` are errors. Write `name.isNotEmpty` or `count != 0`.
- **Adding `break` to every case out of habit.** A non-empty case already ends the switch. Only an empty case that should not fall through needs `break` as its body.
- **Expecting an empty case in a switch expression to share a body.** Switch expressions have no implicit fall-through; use `||` between patterns.
- **Putting a guard where an `if` in the body is meant.** A false guard moves on to the next case. An `if` inside the body does not.
- **Forgetting that `do-while` ends with a semicolon.** The `while (...)` after the body is followed by `;`.
- **Leaving out `_` in a switch expression on an `int` or `String`.** The analyzer rejects it as not exhaustive, because the values cannot be enumerated (we checked with the SDK used here). A switch statement on an `int` with no default was accepted.

## Try it

1. Write `fizzbuzz(int n)` as a `switch` expression with guards, as in the enum example, and print it for 1 to 15 using a `for` loop.
2. Add a fourth value to `Light` and read the analyzer's message. Then add the missing case.
3. Use a labeled `continue` to print a multiplication table that skips every row where the first factor is 3.
