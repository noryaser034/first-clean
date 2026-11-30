import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';

typedef Reply = ({int status, Object body});
typedef Responder = Future<Reply> Function(RequestOptions request);

class FakeAdapter implements HttpClientAdapter {
  FakeAdapter(this.replies) : _responder = null;

  FakeAdapter.responding(Responder responder)
    : _responder = responder,
      replies = {};

  final Map<String, Reply> replies;
  final Responder? _responder;
  final sent = <String, Object?>{};

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    sent[options.path] = options.data;
    final reply = await _responder?.call(options) ?? replies[options.path]!;
    final body = reply.body;
    final isText = body is String;
    return ResponseBody.fromString(
      isText ? body : jsonEncode(body),
      reply.status,
      headers: {
        Headers.contentTypeHeader: [
          isText ? 'text/plain; charset=utf-8' : 'application/json',
        ],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}
