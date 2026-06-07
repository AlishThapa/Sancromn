import 'dart:convert';
import 'package:dio/dio.dart';
import '../cryptographic_service.dart';

class SignatureInterceptor extends Interceptor {
  final CryptographicService _cryptoService;

  SignatureInterceptor(this._cryptoService);

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    // Only sign high-priority write requests as requested
    if (options.method == 'POST' || options.method == 'PUT' || options.method == 'PATCH') {
      final timestamp = DateTime.now().millisecondsSinceEpoch.toString();
      options.headers['X-App-Timestamp'] = timestamp;

      // Create canonical string for signing: method + path + timestamp + body
      String bodyString = '';
      if (options.data != null) {
        if (options.data is Map || options.data is List) {
          bodyString = jsonEncode(options.data);
        } else {
          bodyString = options.data.toString();
        }
      }

      final canonicalString = "${options.method}|${options.path}|$timestamp|$bodyString";
      
      try {
        final signature = await _cryptoService.signPayload(canonicalString);
        options.headers['X-App-Signature'] = signature;
      } catch (e) {
        // In a real app, you might want to fail the request if signing fails
        return handler.reject(
          DioException(
            requestOptions: options,
            error: "Failed to generate cryptographic signature",
          ),
        );
      }
    }

    super.onRequest(options, handler);
  }
}
