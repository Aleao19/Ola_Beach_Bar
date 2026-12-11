import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import '/flutter_flow/custom_functions.dart';
import '/flutter_flow/lat_lng.dart';
import '/flutter_flow/place.dart';
import '/flutter_flow/uploaded_file.dart';
import '/backend/backend.dart';
import 'package:cloud_firestore/cloud_firestore.dart' hide Type;
import '/backend/schema/structs/index.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/auth/firebase_auth/auth_util.dart';

int calcularNoches(
  DateTime? llegada,
  DateTime? salida,
  int nochesActuales,
) {
  if (llegada == null || salida == null) {
    return nochesActuales;
  }
  final a = DateTime(llegada.year, llegada.month, llegada.day);
  final b = DateTime(salida.year, salida.month, salida.day);
  final dias = b.difference(a).inDays;
  return dias < 1 ? nochesActuales : dias;
}
