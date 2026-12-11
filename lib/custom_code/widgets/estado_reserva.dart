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

class EstadoReserva extends StatefulWidget {
  const EstadoReserva({
    super.key,
    this.width,
    this.height,
    required this.estado,
  });

  final double? width;
  final double? height;
  final String estado;

  @override
  State<EstadoReserva> createState() => _EstadoReservaState();
}

class _EstadoReservaState extends State<EstadoReserva> {
  @override
  Widget build(BuildContext context) {
    return Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        decoration: BoxDecoration(
            color: widget.estado == 'cancelada'
                ? const Color(0xFFE2674A)
                : const Color(0xFF17505C),
            borderRadius: BorderRadius.circular(20)),
        child: Text(widget.estado.toUpperCase(),
            style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 12)));
  }
}
