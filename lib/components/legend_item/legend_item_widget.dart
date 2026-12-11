import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'legend_item_model.dart';
export 'legend_item_model.dart';

class LegendItemWidget extends StatefulWidget {
  const LegendItemWidget({
    super.key,
    String? label,
    Color? tone,
  })  : this.label = label ?? 'Bar & Grill',
        this.tone = tone ?? const Color(0x00000000);

  final String label;
  final Color tone;

  @override
  State<LegendItemWidget> createState() => _LegendItemWidgetState();
}

class _LegendItemWidgetState extends State<LegendItemWidget> {
  late LegendItemModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => LegendItemModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: 12.0,
          height: 12.0,
          decoration: BoxDecoration(
            color: valueOrDefault<Color>(
              widget.tone,
              FlutterFlowTheme.of(context).tertiary,
            ),
            borderRadius: BorderRadius.circular(4.0),
            shape: BoxShape.rectangle,
          ),
        ),
        Text(
          valueOrDefault<String>(
            widget.label,
            'Bar & Grill',
          ),
          style: FlutterFlowTheme.of(context).labelSmall.override(
                font: GoogleFonts.roboto(
                  fontWeight:
                      FlutterFlowTheme.of(context).labelSmall.fontWeight,
                  fontStyle: FlutterFlowTheme.of(context).labelSmall.fontStyle,
                ),
                color: FlutterFlowTheme.of(context).secondaryText,
                letterSpacing: 0.0,
                fontWeight: FlutterFlowTheme.of(context).labelSmall.fontWeight,
                fontStyle: FlutterFlowTheme.of(context).labelSmall.fontStyle,
                lineHeight: 1.2,
              ),
        ),
      ].divide(SizedBox(width: 4.0)),
    );
  }
}
