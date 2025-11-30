// aes_gcm_service.dart
import 'dart:convert';
import 'package:cryptography/cryptography.dart';
import 'package:q_hub_mobile/core/constants/app_strings.dart';
import 'package:q_hub_mobile/core/encryption/secure_key_service.dart';

class AesGcmService {
  AesGcmService._();
  static final AesGcmService I = AesGcmService._();

  final AesGcm _algo = AesGcm.with256bits();
  late final SecretKey _secretKey;

  Future<void> init() async {
    final rawKeyString = SecureEnv.getSafe("FIELD_ENC_KEY");
    if (rawKeyString.isEmpty) {
      throw Exception(AppStrings.encKeyMissing);
    }

    final keyBytes = parseKey(rawKeyString);
    if (keyBytes.length != 32) {
      throw Exception(AppStrings.encKeyInvalid);
    }

    _secretKey = SecretKey(keyBytes);
  }

  /// Encrypts plain text → "ivBase64:cipherBase64:tagBase64"
  Future<String> encrypt(String plainText) async {
    final nonce = _algo.newNonce(); // 12 bytes by default

    final secretBox = await _algo.encrypt(
      utf8.encode(plainText),
      secretKey: _secretKey,
      nonce: nonce,
    );

    final ivB64 = base64Encode(secretBox.nonce);
    final cipherB64 = base64Encode(secretBox.cipherText);
    final tagB64 = base64Encode(secretBox.mac.bytes);

    return "$ivB64:$cipherB64:$tagB64";
  }

  /// Decrypts "ivBase64:cipherBase64:tagBase64" → plain text
  Future<String> decrypt(String payload) async {
    final parts = payload.split(":");
    if (parts.length != 3) {
      throw Exception(AppStrings.encInvalidPayload);
    }

    final iv = base64Decode(parts[0]);
    final cipher = base64Decode(parts[1]);
    final tag = base64Decode(parts[2]);

    final secretBox = SecretBox(
      cipher,
      nonce: iv,
      mac: Mac(tag),
    );

    final clearBytes = await _algo.decrypt(
      secretBox,
      secretKey: _secretKey,
    );

    return utf8.decode(clearBytes);
  }

  /// Helper to parse hex/base64 key (same logic as Node)
  List<int> parseKey(String key) {
    // If length == 64, assume 32-byte hex (like Node)
    if (key.length == 64 && RegExp(r'^[0-9a-fA-F]+$').hasMatch(key)) {
      final bytes = <int>[];
      for (var i = 0; i < key.length; i += 2) {
        bytes.add(int.parse(key.substring(i, i + 2), radix: 16));
      }
      return bytes;
    }

    // Otherwise treat as base64
    return base64Decode(key);
  }
}
