---
title: "Install and run Dart"
summary: "Install the Dart SDK from the official instructions, check that it works, and run a Dart file with the dart command."
level: "beginner"
minutes: 10
order: 2
sources: [{"title":"Get the Dart SDK","url":"https://dart.dev/get-dart"},{"title":"The dart command-line tool","url":"https://dart.dev/tools/dart-tool"},{"title":"dart create","url":"https://dart.dev/tools/dart-create"},{"title":"Dart tutorial","url":"https://dart.dev/tutorials/server/get-started"},{"title":"Functions","url":"https://dart.dev/language/functions"}]
see_also: ["hello-dart","what-is-dart"]
terms: ["SDK","package manager","PATH","dart run","dart create"]
---

To run Dart code you need the Dart SDK. The official page "Get the Dart SDK" (dart.dev/get-dart) is the source for the install steps below. This lesson reports what that page says when we fetched it, and does not add steps that it does not contain. Package names, repository addresses and version numbers change, so treat that page as the authority and check it before you copy a command.

## What you are installing

The page says the SDK includes the libraries and command-line tools you need to develop Dart command-line, server and web apps. It also says the Dart team supports only the latest stable release of the SDK.

There is a shortcut if you plan to use Flutter. The page says that the Flutter SDK includes the full Dart SDK, so you do not need to install Dart separately, and that the `dart` tool lives in Flutter's `bin` folder.

## Choose an installation option

The page lists these options for the stable channel:

1. Use a package manager. The page marks this as recommended.
2. Use a Dart Docker image.
3. Install Flutter, which includes Dart.
4. Download a ZIP archive from the SDK archive.
5. Build the SDK from source.

It also says Dart tools might send usage metrics and crash reports to Google, and that you can turn this on or off with `dart --enable-analytics` and `dart --disable-analytics`. Read the notice on the page and decide for yourself.

## Package manager commands the page shows

The page gives separate instructions per platform. These are the commands it shows, for the three families it covers.

**Windows** has two options. With winget the page shows:

```sh
winget install --id=Google.DartSDK -e
```

With Chocolatey, run PowerShell with elevated permissions and use:

```sh
choco install dart-sdk
```

**Ubuntu or Debian** has two options: `apt-get`, or a downloaded `.deb` package installed with `dpkg`. For `apt-get` the page lists several steps. The first three are needed only for the first install: update the package index and install `apt-transport-https` and `gpg`, add Google's signing key, and add the Dart package repository. The last step is:

```sh
sudo apt-get update && sudo apt-get install dart
```

We are not repeating the key and repository commands here because they contain addresses you should copy from the page itself, in order.

**macOS** uses Homebrew. The page shows adding and trusting the official tap, then installing:

```sh
brew tap dart-lang/dart
brew trust dart-lang/dart
brew install dart
```

To upgrade, the page says to run the same install command again for apt-get, and shows `winget upgrade --id=Google.DartSDK -e`, `choco upgrade dart-sdk` and `brew upgrade dart` for the others.

## Check that it works

The page tells Windows users to verify they can run Dart with `dart --version`, and says that if the machine does not report a version, the SDK location must be added to the `PATH` environment variable. The `PATH` is the list of folders your shell searches for commands. On other systems the same check applies in spirit: if your shell says `dart` is not found, the folder holding the `dart` program is not on your `PATH`. We did not read page steps for that on Linux or macOS, so follow your package manager's output.

```sh
dart --version
```

This prints the SDK version, the release channel and the platform. The output is different on every machine, so we do not show it as an example here. The program below prints only facts that should not change from machine to machine.

::example start/install_check

## Run a file

The `dart` command-line page lists the subcommands of the tool, including `run`, `analyze`, `create`, `format`, `compile`, `pub` and `test`. For running a program, the page gives `dart run <DART_FILE>`. It also notes that `dart <DART_FILE>` runs a program too, but marks it as "Prefer dart run".

Save this program in a file named `hello.dart`:

::example start/install_first_program

Then, in the folder that holds the file:

```sh
dart run hello.dart
```

The program prints one line. This site records the output by running the code with the real SDK, and shows it under the example.

## Arguments after the file name

Anything after the file name is passed to your program. A program receives it as the list that `main` is declared to take. The example below shows the shape. This site's runner passes no arguments, so the list is empty here, and the commands that would give it values appear as snippets instead:

```sh
dart run args.dart
dart run args.dart one two
```

With the second command, `arguments` would hold the two strings `one` and `two`, in that order. That follows from how the functions page describes `main`: it returns `void` and has an optional `List<String>` parameter for arguments.

::example start/install_main_args

## Start a project with dart create

For anything larger than one file, the page on `dart create` says the command creates a directory with project files and then gets package dependencies. With no template named it uses the `console` template. The listed templates are `cli`, `console`, `package`, `server-shelf` and `web`.

```sh
dart create my_cli
```

The `dart` tool page shows a typical sequence with a project called `my_app`: `dart create -t console my_app`, then `cd my_app`, then `dart analyze`, `dart test` and `dart run bin/my_app.dart`. This lesson does not use a project yet. A single file is enough until the tooling track.

## Common mistakes

- **Copying an install command without reading the page.** Commands, versions and repository addresses change. Use the page, not an old tutorial.
- **Installing Dart on top of Flutter.** If Flutter is installed, it already includes the full Dart SDK.
- **A "command not found" error after installing.** The folder with the `dart` program is probably not on your `PATH`.
- **Running a file from the wrong folder.** `dart run hello.dart` looks for `hello.dart` relative to where you are. Use `ls` or `dir` to check.
- **Forgetting that `main` is required.** A file with no `main` function has nothing to start from.

## Try it

1. Install the SDK with one of the options on the official page, then run `dart --version` and note the channel it reports.
2. Save `install_first_program` as `hello.dart`, change the message, and run it again.
3. Run `dart create my_cli` in an empty folder, then list the files it made and find the one that contains `main`.
