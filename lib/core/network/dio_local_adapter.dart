import 'dart:convert';
import 'dart:typed_data';
import 'package:dio/dio.dart';
import 'package:flutter/services.dart';

class DioLocalAssetAdapter implements HttpClientAdapter {
  final Map<String, String> routeToAsset;

  DioLocalAssetAdapter({required this.routeToAsset});

  @override
  void close({bool force = false}) {}

  @override
  Future<ResponseBody> fetch(RequestOptions options, Stream<List<int>>? requestStream, Future? cancelFuture) async {
    final url = options.uri.toString();
    final assetPath = routeToAsset[url];
    if (assetPath == null) {
      return ResponseBody.fromString('Not found', 404, headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      });
    }
    final str = await rootBundle.loadString(assetPath);
    final bytes = Uint8List.fromList(utf8.encode(str));
    return ResponseBody.fromBytes(bytes, 200, headers: {
      Headers.contentTypeHeader: [Headers.jsonContentType],
    });
  }
}