import 'dart:io';
import 'dart:convert';
import 'package:crypto/crypto.dart';
import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import 'package:flutter/foundation.dart';

import 'interceptors/signature_interceptor.dart';
import 'cryptographic_service.dart';

class SecureNetworkService {
  static final SecureNetworkService _instance = SecureNetworkService._internal();
  factory SecureNetworkService() => _instance;
  SecureNetworkService._internal();

  Dio? _dio;
  Dio get dio {
    if (_dio == null) {
      throw StateError("SecureNetworkService must be initialized before use.");
    }
    return _dio!;
  }

  final CryptographicService _cryptoService = CryptographicService();

  static const List<String> _allowedFingerprints = [
    "e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855",
  ];

  Future<void> initialize() async {
    // Ensure hardware keys are ready
    await _cryptoService.ensureKeysGenerated();

    if (_dio != null) return;

    final dioInstance = Dio(BaseOptions(
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
    ));

    // Step 3: Add signing interceptor
    dioInstance.interceptors.add(SignatureInterceptor(_cryptoService));

    // Step 1: SSL/TLS Pinning Implementation
    dioInstance.httpClientAdapter = IOHttpClientAdapter(
      createHttpClient: () {
        final SecurityContext context = SecurityContext(withTrustedRoots: true);
        final HttpClient client = HttpClient(context: context);
        
        client.badCertificateCallback = (X509Certificate cert, String host, int port) {
          // This is generally for self-signed certs. 
          // For strict pinning, we might want to validate here too, 
          // but true pinning happens during the handshake validation.
          return false; // Deny by default
        };

        return client;
      },
      validateCertificate: (certificate, host, port) {
        if (certificate == null) return false;

        // Extract the DER encoded certificate
        final List<int> derBytes = certificate.der;
        
        // Compute SHA-256 hash of the DER certificate (or public key)
        // Note: Pinning the certificate is common, but pinning the public key 
        // hash is more flexible (survives cert renewal).
        // Here we hash the full cert for simplicity in demonstration.
        final String fingerprint = sha256.convert(derBytes).toString();

        if (_allowedFingerprints.contains(fingerprint)) {
          return true;
        }

        debugPrint("SSL Pinning Failure: Host $host sent certificate with fingerprint $fingerprint");
        return false; // Terminate handshake
      },
    );

    _dio = dioInstance;
  }
}
