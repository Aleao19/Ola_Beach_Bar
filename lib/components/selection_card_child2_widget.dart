import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'selection_card_child2_model.dart';
export 'selection_card_child2_model.dart';

class SelectionCardChild2Widget extends StatefulWidget {
  const SelectionCardChild2Widget({
    super.key,
    required this.capacidadMaxima,
  });

  final int? capacidadMaxima;

  @override
  State<SelectionCardChild2Widget> createState() =>
      _SelectionCardChild2WidgetState();
}

class _SelectionCardChild2WidgetState extends State<SelectionCardChild2Widget> {
  late SelectionCardChild2Model _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SelectionCardChild2Model());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return Row(
      mainAxisSize: MainAxisSize.max,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          'Máximo ${FFAppState().resCapacidadMaxima.toString()} huéspedes',
          style: FlutterFlowTheme.of(context).bodySmall.override(
                font: GoogleFonts.roboto(
                  fontWeight: FlutterFlowTheme.of(context).bodySmall.fontWeight,
                  fontStyle: FlutterFlowTheme.of(context).bodySmall.fontStyle,
                ),
                color: FlutterFlowTheme.of(context).secondaryText,
                letterSpacing: 0.0,
                fontWeight: FlutterFlowTheme.of(context).bodySmall.fontWeight,
                fontStyle: FlutterFlowTheme.of(context).bodySmall.fontStyle,
                lineHeight: 1.4,
              ),
        ),
        Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            FlutterFlowIconButton(
              borderRadius: 8.0,
              buttonSize: 40.0,
              fillColor: Colors.transparent,
              icon: Icon(
                Icons.remove_circle_outline_rounded,
                color: FlutterFlowTheme.of(context).secondaryText,
                size: 24.0,
              ),
              onPressed: () async {
                if (FFAppState().resHuespedes > 1) {
                  FFAppState().resHuespedes = FFAppState().resHuespedes + -1;
                  FFAppState().update(() {});
                }
              },
            ),
            Text(
              FFAppState().resHuespedes.toString(),
              style: FlutterFlowTheme.of(context).titleMedium.override(
                    font: GoogleFonts.roboto(
                      fontWeight: FontWeight.bold,
                      fontStyle:
                          FlutterFlowTheme.of(context).titleMedium.fontStyle,
                    ),
                    letterSpacing: 0.0,
                    fontWeight: FontWeight.bold,
                    fontStyle:
                        FlutterFlowTheme.of(context).titleMedium.fontStyle,
                    lineHeight: 1.4,
                  ),
            ),
            FlutterFlowIconButton(
              borderRadius: 8.0,
              buttonSize: 40.0,
              fillColor: Colors.transparent,
              icon: Icon(
                Icons.add_circle_rounded,
                color: FlutterFlowTheme.of(context).primary,
                size: 24.0,
              ),
              onPressed: () async {
                if (FFAppState().resHuespedes <
                    FFAppState().resCapacidadMaxima) {
                  FFAppState().resHuespedes = FFAppState().resHuespedes + 1;
                  FFAppState().update(() {});
                }
              },
            ),
          ].divide(SizedBox(width: 16.0)),
        ),
      ],
    );
  }
}
