// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:encrypt/encrypt.dart' as enc;

Future<String?> encryptText(String plainText) async {
  try {
    final key = enc.Key.fromUtf8('GtUrvVUNz3xyfHFmA3cM2AJbR8fLggJh');
    final iv = enc.IV.fromUtf8('v7yvz7bi9JYJZ8Rz');

    final encrypter =
        enc.Encrypter(enc.AES(key, mode: enc.AESMode.cbc, padding: 'PKCS7'));
    final encrypted = encrypter.encrypt(plainText, iv: iv);

    return encrypted.base64;
  } catch (e) {
    print('Encryption error: $e');
    return null;
  }
}
