import 'dart:convert';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:flutter/services.dart';

import '../../../core/debug/debug_switch.dart';
import 'read_store.dart';

class MockApiAdapter implements HttpClientAdapter {
  MockApiAdapter(this._store);

  final ReadStore _store;
  List<Map<String, dynamic>>? _notices;

  Future<List<Map<String, dynamic>>> _load() async {
    if (_notices != null) return _notices!;
    final raw = await rootBundle.loadString('assets/data/notices.json');
    final flags = await _store.load();
    final list = (jsonDecode(raw)['notices'] as List)
        .cast<Map<String, dynamic>>();
    for (final n in list) {
      n['is_read'] = flags[n['id']] ?? n['is_read'];
    }
    return _notices = list;
  }

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final isGet = options.method == 'GET';
    await Future<void>.delayed(
      isGet ? const Duration(seconds: 5) : const Duration(milliseconds: 500),
    );

    final network = await Connectivity().checkConnectivity();
    if (network.contains(ConnectivityResult.none)) {
      throw DioException.connectionError(
        requestOptions: options,
        reason: 'offline',
      );
    }

    final fail = isGet ? debugSwitch.failNextLoad : debugSwitch.failNextSave;
    if (fail) {
      if (isGet) {
        debugSwitch.failNextLoad = false;
      } else {
        debugSwitch.failNextSave = false;
      }
      return _json({}, 500);
    }

    final notices = await _load();
    final path = options.uri.path;

    if (isGet && path == '/notices') {
      final unread = options.uri.queryParameters['filter'] == 'unread';
      final empty = debugSwitch.emptyNextLoad;
      debugSwitch.emptyNextLoad = false;
      return _json({
        'server_time': DateTime.now().toIso8601String(),
        
        'notices': empty
            ? []
            : notices.where((n) => !unread || !n['is_read']).toList(),
      });
    }

    if (path == '/notices/read-all') {
      final updated = notices.where((n) => !n['is_read']).length;
      await _markRead(notices);
      return _json({'updated': updated});
    }

    final id = options.uri.pathSegments[1];
    await _markRead(notices.where((n) => n['id'] == id));
    return _json({'id': id, 'is_read': true});
  }

  Future<void> _markRead(Iterable<Map<String, dynamic>> targets) async {
    final flags = await _store.load();
    for (final n in targets) {
      flags[n['id'] as String] = true;
    }
    await _store.save(flags);
    for (final n in targets) {
      n['is_read'] = true;
    }
  }

  ResponseBody _json(Object data, [int status = 200]) =>
      ResponseBody.fromString(
        jsonEncode(data),
        status,
        headers: {
          Headers.contentTypeHeader: [Headers.jsonContentType],
        },
      );

  @override
  void close({bool force = false}) {}
}
