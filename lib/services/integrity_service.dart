import 'package:flutter/services.dart';
import 'dart:io';
import 'package:flutter/foundation.dart';

class IntegrityService {
  static const _channel = MethodChannel('com.example.sancromn_task/integrity');

  /// Requests an attestation nonce from the platform.
  /// Android: Play Integrity API
  /// iOS: App Attest / DeviceCheck
  Future<String> getAttestationToken(String nonce) async {
    try {
      if (kIsWeb) return "web-not-supported";
      
      final String? token = await _channel.invokeMethod('getAttestationToken', {
        'nonce': nonce,
      });
      
      return token ?? "";
    } on PlatformException catch (e) {
      debugPrint("Integrity Check Failed: ${e.message}");
      return "";
    }
  }

  /// Simple check for root/jailbreak (often part of integrity checks)
  Future<bool> isDeviceCompromised() async {
    try {
      if (kIsWeb) return false;
      final bool compromised = await _channel.invokeMethod('checkPlatformIntegrity');
      return compromised;
    } on PlatformException catch (e) {
      debugPrint("Integrity Check Error: ${e.code} - ${e.message}");
      // If the check fails because the method is missing, we should probably 
      // know it's a dev error, but for Zero Trust we keep it as 'true'.
      return true;
    } catch (e) {
      return true;
    }
  }
}
