---
title: "Files and streams of bytes"
summary: "Read, write, list and delete files and directories with dart:io, as whole strings, as lines from a stream, and as raw bytes."
level: "intermediate"
minutes: 15
order: 2
sources: [{"title":"File class (dart:io)","url":"https://api.dart.dev/stable/latest/dart-io/File-class.html"},{"title":"Directory class (dart:io)","url":"https://api.dart.dev/stable/latest/dart-io/Directory-class.html"},{"title":"dart:io library tour","url":"https://dart.dev/libraries/dart-io"},{"title":"utf8 constant (dart:convert)","url":"https://api.dart.dev/stable/latest/dart-convert/utf8-constant.html"},{"title":"LineSplitter class (dart:convert)","url":"https://api.dart.dev/stable/latest/dart-convert/LineSplitter-class.html"}]
see_also: ["command-line-programs", "streams", "futures-and-async-await"]
terms: ["File","Directory","byte","UTF-8","stream","sink","FileSystemException"]
---

A file is a named sequence of bytes on disk. Dart's `dart:io` library gives you two classes for working with them: `File` and `Directory`. Neither one is the file itself. The documentation says a `File` "holds a path on which operations can be performed", so creating a `File` object does not touch the disk; calling a method on it does.

All the examples here create their own files inside a fresh directory under the system temp directory and delete it afterwards. Do the same in your own experiments so you never leave debris or overwrite something that matters. Use `Directory.systemTemp` for this, and give each run its own `createTemp` directory so two runs of the same program cannot collide on a file name. Remember too that deleting is permanent: there is no recycle bin, so never point `delete(recursive: true)` at a directory you did not create yourself.

## Text in one go

For small files the convenient methods read or write the whole content at once. In the same `File` page: reading uses `readAsString` and `readAsLines`, writing uses `writeAsString`. The documentation also notes that most methods come in pairs, for example `readAsString` and `readAsStringSync`, and that unless you have a reason to use the synchronous one, you should prefer the asynchronous version "to avoid blocking your program".

::example apps/files-text

Points to see in the output:

- `Directory.systemTemp.createTemp(prefix)` makes a new, uniquely named directory. The example never prints its path, because that name differs on every run.
- `writeAsString` replaces the old content. To add to the end, pass `mode: FileMode.append`.
- `readAsLines` splits on line breaks and drops them.
- The `try`/`finally` makes sure the temporary directory is removed even if something throws.

Reading a whole file needs enough memory to hold all of it. The dart:io tour says the same: reading all at once requires enough memory for the contents, and a very large file should be streamed.

## Streams of bytes

A stream delivers data in pieces over time. Opening a file with `openRead()` returns a `Stream<List<int>>`: each event is a chunk of bytes, and you do not choose the chunk size. To get lines you chain two converters:

```dart
final lines = file
    .openRead()
    .transform(utf8.decoder)
    .transform(const LineSplitter());
```

`utf8.decoder` turns bytes into text. This `utf8.decoder` plus `LineSplitter` pattern is the one shown in the `File` and dart:convert documentation. Characters outside plain ASCII take more than one byte in UTF-8, and chunk sizes are not under your control, so do not decode each chunk on its own with `utf8.decode`; decode the stream. `LineSplitter` then cuts the text into lines. You consume the result with `await for`.

Writing has a matching tool. `openWrite()` returns an `IOSink`: you call `write`, `writeln` or `add` as often as you like and then `await sink.close()` to flush and close the file.

::example apps/files-stream

The last part counts bytes while reading chunks, so memory use stays small whatever the file size. The count agrees with `file.length()`.

## Bytes and text are different things

A `String` is a sequence of characters. A file holds bytes. UTF-8 is the usual rule for turning one into the other, and `utf8.encode` and `utf8.decode` apply it. The next example shows that the string `héllo €` has 7 characters but 10 bytes, because `é` takes two bytes and `€` takes three.

`writeAsBytes` and `readAsBytes` skip the text rules altogether, which is what you need for images, archives and other data that is not text. When you try to decode bytes that are not valid UTF-8 you get a `FormatException`, and the example catches it.

::example apps/files-bytes

The program also tries to read a file that does not exist. That throws a `FileSystemException`; on this system the more specific subclass `PathNotFoundException` is raised. Catch the specific class first and the general one after it, as the example does. Do not print the exception text itself in output you want to be stable: it contains the path and an operating-system message.

## Directories

A `Directory` works the same way: `create(recursive: true)` also creates missing parents, `exists()` asks whether it is there, and `delete(recursive: true)` removes it with everything inside. `list()` returns a `Stream<FileSystemEntity>`; each item is a `File`, a `Directory` or a link, so you test the type with `is`. `listSync()` gives a list instead. The pages we read do not promise an order for the listing, so the example sorts the names before printing, which keeps the output stable.

::example apps/files-directories

Paths use a separator that depends on the operating system. `Platform.pathSeparator` gives it; the example also converts back to `/` before printing so the output does not depend on the platform.

## Common mistakes

- **Reading a huge file with `readAsString`.** Stream it instead.
- **Forgetting `await` on `close()`.** The data may not be fully written when you next read the file.
- **Decoding chunks one at a time with `utf8.decode`.** Chunk boundaries are arbitrary, so a multi-byte character could be cut in two. Use `utf8.decoder` on the stream.
- **Relying on listing order.** Sort if the order matters.
- **Leaving temporary files behind.** Put cleanup in `finally`.
- **Mixing sync and async calls without thinking.** A `...Sync` method blocks the whole program while it waits for the disk.

## Try it

1. Change `files-text` to append two more lines and print the number of lines before and after.
2. Write a program that counts how many lines in a temporary file contain the letter `e`, using the stream form.
3. Create a directory tree with three levels in the temp directory, list it recursively, and print only the files whose name ends in `.txt`, sorted.
