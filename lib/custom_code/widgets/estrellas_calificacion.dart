// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/widgets/index.dart'; // Imports other custom widgets
import '/custom_code/actions/index.dart'; // Imports custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart' hide RepeatMode;
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

class EstrellasCalificacion extends StatefulWidget {
  const EstrellasCalificacion({
    super.key,
    this.width,
    this.height,
    required this.calificacion,
  });

  final double? width;
  final double? height;
  final int calificacion;

  @override
  State<EstrellasCalificacion> createState() => _EstrellasCalificacionState();
}

class _EstrellasCalificacionState extends State<EstrellasCalificacion> {
  @override
  Widget build(BuildContext context) {
    return Row(
        mainAxisSize: MainAxisSize.min,
        children: List.generate(
            5,
            (i) => Icon(
                i < widget.calificacion ? Icons.star : Icons.star_border,
                color: const Color(0xFFE2674A),
                size: 20)));
  }
}
