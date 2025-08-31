import 'package:http/http.dart' as http;

typedef RequestInterceptor =
    Future<http.BaseRequest> Function(http.BaseRequest request);

typedef ResponseInterceptor =
    Future<http.Response> Function(http.Response response);

class BaseInterceptor extends http.BaseClient {
  final http.Client _inner;

  final List<RequestInterceptor> _requestInterceptors;

  final List<ResponseInterceptor> _responseInterceptors;

  BaseInterceptor({
    required http.Client inner,
    List<RequestInterceptor>? requestInterceptors,
    List<ResponseInterceptor>? responseInterceptors,
  }) : _inner = inner,
       _requestInterceptors = requestInterceptors ?? [],
       _responseInterceptors = responseInterceptors ?? [];

  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) async {
    // apply request interceptors
    for (var interceptor in _requestInterceptors) {
      request = await interceptor(request);
    }

    final streamedResponse = await _inner.send(request);

    // transform response
    final response = await http.Response.fromStream(streamedResponse);

    // apply response interceptors
    http.Response interceptedResponse = response;
    for (var interceptor in _responseInterceptors) {
      interceptedResponse = await interceptor(interceptedResponse);
    }

    return http.StreamedResponse(
      Stream.fromIterable([interceptedResponse.bodyBytes]),
      interceptedResponse.statusCode,
      request: request,
      headers: interceptedResponse.headers,
      reasonPhrase: interceptedResponse.reasonPhrase,
    );
  }
}
