---
title: "Dart and Flutter"
summary: "Understand what Flutter is, how Dart relates to it, and which Dart ideas carry over, using pure Dart sketches; no Flutter code is run here."
level: "beginner"
minutes: 12
order: 5
sources: [{"title":"Dart overview","url":"https://dart.dev/overview"},{"title":"Multi-platform apps","url":"https://dart.dev/multiplatform-apps"},{"title":"Command-line and server apps","url":"https://dart.dev/tutorials/server/httpserver"},{"title":"Flutter","url":"https://flutter.dev"},{"title":"Flutter learning pathway","url":"https://docs.flutter.dev/learn/pathway"},{"title":"Building user interfaces with Flutter","url":"https://docs.flutter.dev/ui/widgets-intro"}]
see_also: ["classes-and-constructors", "compilation-targets", "http-servers-and-clients"]
terms: ["Flutter","widget","immutable","declarative","hot reload","framework"]
---

You have now written Dart programs that run in a terminal. Many people learn Dart in order to use Flutter, so this last lesson says what Flutter is and how Dart fits in. It is an explanation. **No Flutter code was written or run for this lesson, and Flutter was not installed.** The examples are ordinary Dart that illustrate ideas Flutter's documentation describes.

## What Flutter is

The Flutter home page describes Flutter as "an open-source framework for building beautiful, natively compiled, multi-platform applications from a single codebase". Its documentation says you can deploy to mobile, web, desktop and embedded devices. It is a separate product from Dart, with its own website (flutter.dev) and its own documentation (docs.flutter.dev).

A framework is a large library that also decides how your program is structured: it calls your code at the right moments, rather than you calling it. Flutter's job is the user interface: what is on the screen and how it reacts to taps, scrolling and input.

## How Dart relates to it

The Dart overview says that Dart "also forms the foundation of Flutter" and provides "the language and runtimes that power Flutter apps". The multi-platform page words it as "Flutter is powered by the Dart platform", and adds that the Dart runtimes give an instant hot reload cycle, and that the Dart compilers, an ahead-of-time compiler for native code and a Dart-to-JavaScript compiler for web code, produce production code for any platform.

In practice:

| Piece | Who provides it |
| --- | --- |
| The language: classes, null safety, async, records | Dart |
| `dart:core`, `dart:async`, `dart:convert`, collections | Dart's core libraries |
| Widgets, layout, rendering, gestures | Flutter |
| Compiling and running your code | Dart's tools and runtimes |
| Packages | pub.dev, shared by both |

So everything in the earlier tracks applies to Flutter code. Flutter's learning pathway says Flutter uses the Dart language, and suggests that if you are new to Dart you complete the Dart tutorial first, but that you can skip it if you already know modern object-oriented languages. What Flutter adds is a set of libraries and conventions on top.

One difference to remember: the dart.dev server page notes that DartPad does not support VM libraries such as `dart:io`, and the multi-platform page names web as a target next to mobile and desktop. Not every library is available everywhere, and the pages we read for this lesson do not list the details, so check them before you rely on a library in an app. The compilation lesson goes into targets.

## The widget idea

Flutter's page on building user interfaces says you build your UI out of widgets, and that widgets describe what their view should look like given their current configuration and state. When the state changes, the widget rebuilds its description, and the framework compares it with the previous description to work out the smallest change to apply. It also says the approach takes inspiration from React.

Three Dart features make that style comfortable:

- **Classes with `const` constructors and `final` fields** create small immutable objects, cheap to make and safe to share.
- **Collection `if` and `for`** let a list of children include items conditionally.
- **Named, `required` parameters** keep constructors readable when a widget has many options.

The first example is a toy: a tree of small immutable classes that describe themselves as indented text. It is not Flutter and has no relationship to Flutter's real classes beyond sharing a few names (`Text`, `Padding`, `Column`) to make the idea familiar. Calling `greeting` twice yields two entirely separate trees; nothing is edited in place.

::example apps/widget-tree

## UI as a function of state

The second example separates the state (a small immutable `Counter` with `copyWith`) from the description built from it (`build`). Each state change produces a new description, and a helper reports which lines differ. That is the shape of the idea in Flutter's own words above: the description is rebuilt, then compared. The real framework does this with its own much more elaborate machinery, which we did not read about and do not describe.

::example apps/state-and-rebuild

## Where to go next

If you want to try Flutter, the official route is its own documentation. The learning pathway at docs.flutter.dev lists the order: install Flutter, do the Dart tutorial, then the Flutter tutorial, then learn how Flutter works. Install steps change over time, so follow the live page and not a copy of it. If instead you want to keep going on the server side or on tools, the earlier parts of this site cover those.

## Common mistakes

- **Treating Flutter and Dart as one thing.** Dart is the language and platform; Flutter is a framework written for it. You can use Dart without Flutter, as this whole site does.
- **Assuming every Dart library works everywhere.** DartPad, for one, does not support `dart:io`.
- **Editing objects in place and expecting the screen to change.** The described style rebuilds from state; changing a field on an old object does not announce itself.
- **Learning Flutter before learning the language basics.** The official pathway has a Dart step for a reason.
- **Reading this lesson as proof the toy code works in Flutter.** It does not use Flutter and was never run with it.

## Try it

1. Add a `Row` class to `widget-tree` that lays out its children on one line, such as `Row[a | b]`.
2. Extend `state-and-rebuild` with a list of items in the state and a `Label` node for each, then print what changes when one is added.
3. Open the Flutter learning pathway page and write down, in your own words, the four steps it lists.
