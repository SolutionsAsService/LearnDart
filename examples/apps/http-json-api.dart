import 'dart:convert';
import 'dart:io';

void sendJson(HttpResponse response, int status, Object? body) {
  response
    ..statusCode = status
    ..headers.contentType = ContentType.json
    ..write(jsonEncode(body));
}

Future<void> main() async {
  final todos = <Map<String, Object?>>[];
  final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);

  server.listen((request) async {
    final response = request.response;
    try {
      if (request.uri.path == '/todos' && request.method == 'GET') {
        sendJson(response, HttpStatus.ok, todos);
      } else if (request.uri.path == '/todos' && request.method == 'POST') {
        final text = await utf8.decoder.bind(request).join();
        final data = jsonDecode(text);
        if (data is! Map || data['title'] is! String) {
          sendJson(response, HttpStatus.badRequest, {'error': 'title required'});
        } else {
          final todo = {'id': todos.length + 1, 'title': data['title']};
          todos.add(todo);
          sendJson(response, HttpStatus.created, todo);
        }
      } else {
        sendJson(response, HttpStatus.notFound, {'error': 'not found'});
      }
    } on FormatException {
      sendJson(response, HttpStatus.badRequest, {'error': 'invalid JSON'});
    }
    await response.close();
  });

  final client = HttpClient();
  final base = Uri.parse('http://${server.address.host}:${server.port}');

  Future<void> call(String method, String path, [String? body]) async {
    final request = await client.openUrl(method, base.replace(path: path));
    if (body != null) {
      request.headers.contentType = ContentType.json;
      request.write(body);
    }
    final response = await request.close();
    final text = await utf8.decoder.bind(response).join();
    final type = response.headers.contentType?.mimeType;
    print('$method $path -> ${response.statusCode} [$type] $text');
  }

  try {
    await call('GET', '/todos');
    await call('POST', '/todos', '{"title": "learn streams"}');
    await call('POST', '/todos', '{"title": "write a server"}');
    await call('POST', '/todos', '{"nope": 1}');
    await call('POST', '/todos', '{broken');
    await call('GET', '/todos');
    await call('DELETE', '/todos/1');
  } finally {
    client.close();
    await server.close();
  }
}
