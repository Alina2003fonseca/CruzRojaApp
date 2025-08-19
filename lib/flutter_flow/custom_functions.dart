import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'lat_lng.dart';
import 'place.dart';
import 'uploaded_file.dart';
import '/backend/backend.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '/backend/schema/structs/index.dart';
import '/auth/firebase_auth/auth_util.dart';

DocumentReference parseUserDocument(String documentId) {
  final documentReference =
      FirebaseFirestore.instance.collection('users').doc(documentId);
  return documentReference;
}

DateTime? combineDateAndTime(
  String? dateString,
  String? timeString,
) {
  if (dateString == null ||
      dateString.trim().isEmpty ||
      timeString == null ||
      timeString.trim().isEmpty) {
    print('Fecha u hora vacía');
    return null;
  }

  try {
    // Limpiar espacios y caracteres ocultos
    dateString = dateString.trim().replaceAll(RegExp(r'\s+'), '');
    timeString = timeString.trim().replaceAll(RegExp(r'\s+'), '');

    // Reemplazar guiones por barras si el formato es yyyy-MM-dd
    if (dateString.contains('-')) {
      dateString = dateString.replaceAll('-', '/');
    }

    // Detectar formato de fecha automáticamente
    DateFormat inputDateFormat;
    if (RegExp(r'^\d{2}/\d{2}/\d{4}$').hasMatch(dateString)) {
      inputDateFormat = DateFormat('dd/MM/yyyy');
    } else if (RegExp(r'^\d{4}/\d{2}/\d{2}$').hasMatch(dateString)) {
      inputDateFormat = DateFormat('yyyy/MM/dd');
    } else {
      throw FormatException('Formato de fecha no válido: $dateString');
    }

    // Parsear los valores
    final parsedDate = inputDateFormat.parseLoose(dateString);
    final parsedTime = DateFormat('HH:mm').parseLoose(timeString);

    final result = DateTime(
      parsedDate.year,
      parsedDate.month,
      parsedDate.day,
      parsedTime.hour,
      parsedTime.minute,
    );

    print('Fecha combinada: $result');
    return result;
  } catch (e) {
    print('Error parsing DateTime: $e');
    return null;
  }
}
