---
title: "Packages and pub"
summary: "Read a pubspec, add a dependency with dart pub, understand version constraints and the lockfile, and see how a package name becomes a directory."
level: "beginner"
minutes: 15
order: 3
sources: [{"title":"dart pub","url":"https://dart.dev/tools/pub/cmd"},{"title":"The pubspec file","url":"https://dart.dev/tools/pub/pubspec"},{"title":"Package dependencies","url":"https://dart.dev/tools/pub/dependencies"},{"title":"Package layout conventions","url":"https://dart.dev/tools/pub/package-layout"},{"title":"Package versioning","url":"https://dart.dev/tools/pub/versioning"},{"title":"dart run","url":"https://dart.dev/tools/dart-run"}]
see_also: ["libraries-and-imports","the-dart-command","testing-with-package-test"]
terms: ["package","pubspec","dependency","version constraint","lockfile","transitive dependency","pub.dev"]
---

A **package** is a directory with a file named `pubspec.yaml` in it. The documentation puts it this way: that file is what makes the directory a package. Packages are how Dart code is shared, whether you share it with other people through pub.dev or only between your own projects. **pub** is the package manager, and you use it through `dart pub`.

## The pubspec

The pubspec is a YAML file of metadata. The only field every package needs is `name`. The documentation's list of supported fields includes `version`, `description`, `environment`, `dependencies`, `dev_dependencies` and `dependency_overrides`, and it says pub ignores any other field. Some fields are required only when you publish: `version` and `description` are required for packages hosted on pub.dev.

This is the pubspec of the package behind this track's examples:

```yaml
name: learndart_tooling
description: Examples for the LearnDart tools and packages track.
publish_to: none

environment:
  sdk: ^3.14.2

dependencies:
  path: ^1.9.0
```

- `name` is how other packages refer to yours. The documentation says use lowercase letters, digits and underscores, and make sure it is a valid Dart identifier.
- `environment: sdk:` says which Dart SDK versions the package works with.
- `dependencies:` lists the packages you use directly. You list only immediate dependencies; pub works out the rest.
- `publish_to: none` is a field from the list that stops the package from being published by accident.

Because a pubspec is a plain file, a program can read it. The next example does that, and it also reads `.dart_tool/package_config.json`, the file `dart pub get` writes. That file maps each package name to a location, which is how an `import 'package:path/path.dart'` finds its file.

::example tooling/read_package_config

The list is sorted and holds exactly two names: this package and `path`. The example did not run `pub` itself. The site's runner ran `dart pub get` before it, which created that file. The package layout page says the `.dart_tool/` directory exists after `dart pub get` and should not be checked into source control.

## Version constraints

You do not depend on "the path package". You depend on a range of versions of it. The `^1.9.0` in the pubspec is the caret syntax. In the documentation's words, `^1.4.0` allows any version from 1.4.0 up to, but not including, 2.0.0. The older, longer form for the same range is `'>=1.4.0 <2.0.0'`. Both express "compatible with 1.4.0", relying on semantic versioning, which pub follows.

Why a range and not a fixed number? The versioning page explains it with a shared dependency. If `widgets` and `templates` both need `collection`, your app gets only one copy of `collection`, so they must agree on a version. Ranges let pub find one version that satisfies everyone. If none exists, pub tells you it failed.

I changed `path: ^1.9.0` to `path: ^99.0.0` in a scratch package and ran `dart pub get`:

```sh
$ dart pub get
Resolving dependencies...
Because pk depends on path ^99.0.0 which doesn't match any versions, version solving failed.


You can try the following suggestion to make the pubspec resolve:
* Consider downgrading your constraint on path: dart pub add path:^1.9.1
```

That is pub's version solving doing its job: no version of `path` fits the range, and it suggests a range that does.

## The commands you will use

The pub page lists the subcommands: `add`, `cache`, `deps`, `downgrade`, `get`, `global`, `outdated`, `publish`, `remove`, `upgrade` and others. Here is what the common ones printed in a scratch package. The version numbers are the ones available when I ran them.

```sh
$ dart pub get
Resolving dependencies...
Downloading packages...
+ path 1.9.1
Changed 1 dependency!

$ dart pub add collection
Resolving dependencies...
Downloading packages...
+ collection 1.19.1
Changed 1 dependency!

$ dart pub deps --no-dev
Dart SDK 3.14.2
pk 1.0.0
├── collection 1.19.1
└── path 1.9.1

$ dart pub outdated
Showing outdated packages.
[*] indicates versions that are not the latest available.

Found no outdated packages

$ dart pub remove collection
Resolving dependencies...
Downloading packages...
These packages are no longer being depended on:
- collection 1.19.1
Changed 1 dependency!
```

`dart pub add collection` edited the pubspec for me. It wrote `collection: ^1.19.1` under `dependencies`, which you can see because it was the version it had just resolved. `get` fetches what the pubspec asks for. The documentation says `get` uses the versions in an existing `pubspec.lock` where it can, while `upgrade` ignores the lockfile and fetches the newest versions the constraints allow. The documentation says to run `get` every time you modify a pubspec.

## The lockfile

`pub get` also writes `pubspec.lock`, which records the exact version of every package, direct or transitive. It begins like this (the checksum is shortened here):

```yaml
# Generated by pub
# See https://dart.dev/tools/pub/glossary#lockfile
packages:
  collection:
    dependency: "direct main"
    description:
      name: collection
      sha256: "2f5709..."
      url: "https://pub.dev"
    source: hosted
    version: "1.19.1"
```

The package layout page gives the rule for committing it: check the lockfile in if the package is an application package (one that contains a runnable application), and leave it out otherwise. The page's wording is only the rule; the reason below is my reading of it, not a quote. An application wants everyone to run the exact versions it was tested with, while a library is usually better off staying usable with whatever compatible versions its users have.

## Using a package in code

After `dart pub get`, you import by package name. The `path` package is a small library for joining and splitting file paths. Its `posix` context fixes the style so this example prints the same thing everywhere:

::example tooling/use_path

Without that fixed style, `path` would follow the platform it runs on. Pinning the style is a good habit whenever output needs to be reproducible.

A package can also be a tool. The `dart run` page says you can run a program from the `bin/` directory of a package you depend on, with `dart run package_name` (or `package:program` if the names differ). From Dart 3.12, according to that page, you can also run an executable from a remote package with `dart run <package>@`, without adding it as a dependency.

## Where files go

The layout page gives the conventions. Public libraries go in `lib/`, and implementation files go in `lib/src/`. Programs go in `bin/`, tests in `test/`, and examples in `example/`. `README.md`, `CHANGELOG.md` and `LICENSE` sit at the top. You do not need all of these to have a package. You only need the pubspec.

## Common mistakes

- **Editing the pubspec and forgetting `dart pub get`.** The package config does not update itself.
- **Writing a transitive dependency into your pubspec.** List only what your code imports directly.
- **Committing `.dart_tool/`.** The layout page says not to.
- **Using `any` or no constraint.** The documentation says that with no constraint, `any` is assumed. A range tells future you which versions you tested.
- **Importing another package's `lib/src`.** It is not part of that package's public API.

## Try it

1. Create a package with `dart create -t package my_lib`, add `path` with `dart pub add`, and read what changed in `pubspec.yaml`.
2. Run `dart pub deps` on it, and find a package in the tree that you did not add yourself.
3. Change a constraint to a range that cannot be satisfied, run `dart pub get`, and read the message carefully before you fix it.
