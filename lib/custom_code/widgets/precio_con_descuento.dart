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

class PrecioConDescuento extends StatefulWidget {
  const PrecioConDescuento({
    super.key,
    this.width,
    this.height,
    required this.precio,
  });

  final double? width;
  final double? height;
  final double precio;

  @override
  State<PrecioConDescuento> createState() => _PrecioConDescuentoState();
}

class _PrecioConDescuentoState extends State<PrecioConDescuento> {
  @override
  Widget build(BuildContext context) {
    return Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('\$' + widget.precio.toStringAsFixed(2),
              style: const TextStyle(
                  decoration: TextDecoration.lineThrough,
                  color: Colors.grey,
                  fontSize: 13)),
          Text('\$' + (widget.precio * 0.9).toStringAsFixed(2) + ' con 10% OFF',
              style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF17505C),
                  fontSize: 17))
        ]);
  }
}
