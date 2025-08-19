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

import 'package:intl/intl.dart';

Future<DateTime?> parseDate(String? value) async {
  if (value == null || value.isEmpty) {
    return null;
  }

  try {
    final dateFormat = DateFormat('MM/dd/yyyy');
    return dateFormat.parse(value);
  } catch (e) {
    print('Error parsing date: $e');
    return null;
  }
}
