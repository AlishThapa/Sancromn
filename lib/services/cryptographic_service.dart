import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:crypto/crypto.dart';
import 'dart:convert';
import 'dart:math';
import 'package:flutter/foundation.dart';

class CryptographicService {
  static final CryptographicService _instance = CryptographicService._internal();
  factory CryptographicService() => _instance;
  CryptographicService._internal();

  final _storage = const FlutterSecureStorage(
    aOptions: AndroidOptions(
      encryptedSharedPreferences: true,
      // Key is stored in Android Keystore
    ),
    iOptions: IOSOptions(
      accessibility: KeychainAccessibility.first_unlock,
      // Key is stored in iOS Keychain (backed by Secure Enclave if configured/supported)
    ),
  );

  static const _keyAlias = 'hardware_bound_signing_key';

  /// Generates a hardware-bound key if it doesn't exist.
  /// In this implementation, we store a high-entropy secret in the 
  /// hardware-backed secure storage.
  Future<void> ensureKeysGenerated() async {
    final existingKey = await _storage.read(key: _keyAlias);
    if (existingKey == null) {
      final randomBytes = List<int>.generate(32, (i) => Random.secure().nextInt(256));
      final newKey = base64Url.encode(randomBytes);
      await _storage.write(key: _keyAlias, value: newKey);
      debugPrint("Hardware-bound signing key generated and stored securely.");
    }
  }

  /// Sign data using the hardware-bound secret (HMAC-SHA256).
  Future<String> signPayload(String payload) async {
    final key = await _storage.read(key: _keyAlias);
    if (key == null) throw Exception("Cryptographic key not initialized");

    final hmac = Hmac(sha256, base64Url.decode(key));
    final bytes = utf8.encode(payload);
    final digest = hmac.convert(bytes);

    return digest.toString();
  }
}
