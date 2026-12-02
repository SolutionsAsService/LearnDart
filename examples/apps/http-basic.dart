import 'dart:convert';
import 'dart:io';

Future<void> main() async {
  // Port 0 asks the operating system for any free port.
  final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);

  server.listen((HttpRequest request) async {
    final response = request.response;
    final path = request.uri.path;
    if (request.method == 'GET' && path == '/hello') {
      final who = request.uri.queryParameters['name'] ?? 'world';
      response.write('Hello, $who!');
    } else if (request.method == 'POST' && path == '/echo') {
      final body = await utf8.decoder.bind(request).join();
      response.write('you sent ${body.length} characters: $body');
    } else {
      response.statusCode = HttpStatus.notFound;
      response.write('no route for ${request.method} $path');
    }
    await response.close();
  });

  final client = HttpClient();
  final base = Uri(scheme: 'http', host: server.address.host, port: server.port);

  Future<void> show(String label, HttpClientRequest request) async {
    final response = await request.close();
    final body = await utf8.decoder.bind(response).join();
    print('$label -> ${response.statusCode} $body');
  }

  try {
    await show('GET /hello', await client.getUrl(base.replace(path: '/hello')));
    await show(
        'GET /hello?name=Ada',
        await client.getUrl(
            base.replace(path: '/hello', queryParameters: {'name': 'Ada'})));
    final post = await client.postUrl(base.replace(path: '/echo'));
    post.write('ping');
    await show('POST /echo', post);
    await show('GET /nope', await client.getUrl(base.replace(path: '/nope')));
  } finally {
    client.close();
    await server.close();
  }
  print('server closed');
}
