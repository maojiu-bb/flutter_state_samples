import 'package:flutter_state_samples/network/base_interceptor.dart';
import 'package:http/http.dart' as http;

class NetworkUtil {
  static NetworkUtil? _instance;
  static NetworkUtil get shared => _instance ??= NetworkUtil();

  late final http.Client _client;

  NetworkUtil() {
    _client = BaseInterceptor(
      inner: http.Client(),
      requestInterceptors: [
        (request) async {
          try {
            print('Request: ${request.method} ${request.url}');
            return request;
          } catch (e, s) {
            print('Request interceptor error: $e\n$s');
            rethrow;
          }
        },
      ],
      responseInterceptors: [
        (response) async {
          try {
            print('Response: ${response.statusCode} ${response.body}');
            return response;
          } catch (e, s) {
            print('Response interceptor error: $e\n$s');
            rethrow;
          }
        },
      ],
    );
  }

  Future<http.Response> get(String url, {Map<String, String>? headers}) async {
    try {
      final response = await _client.get(Uri.parse(url), headers: headers);
      return response;
    } catch (e) {
      print('Get error: $e');
      rethrow;
    }
  }
}
