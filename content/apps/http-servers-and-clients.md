---
title: "HTTP servers and clients"
summary: "Start an HTTP server on a free local port with dart:io, call it with HttpClient, send JSON, set status codes and shut everything down cleanly."
level: "advanced"
minutes: 16
order: 4
sources: [{"title":"HttpServer class (dart:io)","url":"https://api.dart.dev/stable/latest/dart-io/HttpServer-class.html"},{"title":"HttpClient class (dart:io)","url":"https://api.dart.dev/stable/latest/dart-io/HttpClient-class.html"},{"title":"HttpResponse class (dart:io)","url":"https://api.dart.dev/stable/latest/dart-io/HttpResponse-class.html"},{"title":"Command-line and server apps","url":"https://dart.dev/tutorials/server/httpserver"},{"title":"dart:io library tour","url":"https://dart.dev/libraries/dart-io"}]
see_also: ["json-and-serialization", "streams", "futures-and-async-await"]
terms: ["HTTP","server","client","status code","port","loopback","request","response"]
---

HTTP is the protocol of the web: a client sends a request (a method such as GET or POST, a path, optional headers and body) and the server sends back a response (a status code, headers and a body). `dart:io` has both halves, `HttpServer` and `HttpClient`, so one program can be both, which is a handy way to learn.

A caution first. The documentation for `HttpServer` says it "provides low-level HTTP functionality" and recommends evaluating the higher-level APIs described on dart.dev for writing servers. The `HttpClient` page says to avoid using it directly and to consider `package:http`. We use the low-level classes here because they show how HTTP works with no dependency. The dart.dev server page lists frameworks such as Shelf and Dart Frog for real servers; we did not study them, so we say no more about them.

## A server is a stream of requests

`HttpServer.bind(address, port)` returns a `Future<HttpServer>`. The server is itself a `Stream<HttpRequest>`: you `listen` to it, and each event is one request. Every request has a `response`; you write to it and `close()` it. The API page says that if the request body is unread, it is drained when you write to the response or close it.

Two choices in the example are worth explaining:

- **Loopback address.** `InternetAddress.loopbackIPv4` is the address only this computer can reach. A test server should never listen on all interfaces without a reason, because other machines could connect.
- **Port 0.** Asking for port 0 asks the operating system to choose any free port. After binding, `server.port` tells you which. This avoids clashes with another program, and your program is not tied to one number. The example never prints it, since it changes each run.

## A client makes requests in two steps

The `HttpClient` page explains that a request is a two-step process, each step a `Future`. The first completes with an `HttpClientRequest` once the connection exists but nothing has been sent. You can set headers or write a body. Then `close()` sends the request, and its future completes with an `HttpClientResponse`. The body of the response is a stream, and the documentation says that if a body is present it must be read, "otherwise, it leads to resource leaks", with `drain` as the option when you do not need it.

::example apps/http-basic

Read the output line by line. A query string arrives in `request.uri.queryParameters`. The POST body is a stream of bytes, so the server decodes it with `utf8.decoder.bind(request).join()`. An unknown path gets status 404, set by assigning `response.statusCode` before writing. Status codes live in `HttpStatus`; the example uses `HttpStatus.notFound`.

Two rules matter when you write a response. The `HttpResponse` page says the headers are sent when you first use an `IOSink` method such as `write`, and that changing the headers after that throws an exception. So set the status and headers first. It also says that without a `Content-Type` header, text is sent as `text/plain; charset=utf-8`.

## Shutting down cleanly

A program that starts a server does not end by itself, because the server keeps waiting for requests. The example ends in a `finally` block that closes the client and awaits `server.close()`. Without it the process would hang. `server.close()` stops accepting new connections. In a program that serves for a long time you would close on a signal; here the example ends after its last call.

## JSON over HTTP

Most small services speak JSON. A server sets the content type with `ContentType.json`, writes the encoded body and sets a status that matches the outcome: 200 for success, 201 for something created, 400 when the request is invalid, 404 when there is no such resource. A client sends JSON by setting the same content type and writing the text.

::example apps/http-json-api

Look at the two 400 responses: one for valid JSON without a `title`, the other for text that is not JSON at all. The server separates the two cases, because a `FormatException` from `jsonDecode` is caught and turned into a response. Without that `catch`, the exception would escape the request handler, and the client would not get the clear 400 answer. The last call, `DELETE /todos/1`, gets a 404 because the server has no route for it. The server defines routes by checking `request.method` and `request.uri.path` by hand; for more than a few routes you would want a router.

The data lives in a list in memory, so it vanishes when the program stops. All requests are handled by this one program, so they share the list.

## Common mistakes

- **Forgetting to close the response.** The client waits for a reply that never completes.
- **Setting headers after writing.** The documentation says this throws.
- **Not reading the client's response body.** Read it or `drain` it, as the documentation says.
- **Hard-coding a port.** It can already be in use. Bind to 0 for experiments and read the real port from the server.
- **Binding to all interfaces by accident.** Use loopback for local work.
- **Leaving the server running.** A forgotten server keeps the process alive.
- **Letting a decoding error escape.** Catch it and answer with a 4xx status.

## Try it

1. Add a `GET /todos/1` route to the example that returns one item or a 404 JSON error.
2. Make the `/hello` route return JSON with a `ContentType.json` header, and print the content type on the client side.
3. Change the example so the client sends three requests at the same time with `Future.wait`, and think about why the printed order could differ.
