import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'extra_item_model.dart';
export 'extra_item_model.dart';

class ExtraItemWidget extends StatefulWidget {
  const ExtraItemWidget({
    super.key,
    String? label,
    String? selected,
    String? price,
  })  : this.label = label ?? 'Clase privada de surf',
        this.selected = selected ?? 'true',
        this.price = price ?? '\$50';

  final String label;
  final String selected;
  final String price;

  @override
  State<ExtraItemWidget> createState() => _ExtraItemWidgetState();
}

class _ExtraItemWidgetState extends State<ExtraItemWidget> {
  late ExtraItemModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ExtraItemModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.max,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Material(
            color: Colors.transparent,
            child: Theme(
              data: ThemeData(
                checkboxTheme: CheckboxThemeData(
                  visualDensity: VisualDensity.compact,
                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                unselectedWidgetColor: FlutterFlowTheme.of(context).alternate,
              ),
              child: CheckboxListTile(
                value: _model.checkboxListTileValue ??= false,
                onChanged: (newValue) async {
                  safeSetState(() => _model.checkboxListTileValue = newValue!);
                  if (newValue!) {
                    if (widget.label == 'Clase privada de surf') {
                      FFAppState().resExtraSurf = true;
                      FFAppState().update(() {});
                    } else {
                      FFAppState().resExtraKayak = true;
                      FFAppState().update(() {});
                    }
                  } else {
                    if (widget.label == 'Clase privada de surf') {
                      FFAppState().resExtraSurf = false;
                      FFAppState().update(() {});
                    } else {
                      FFAppState().resExtraKayak = false;
                      FFAppState().update(() {});
                    }
                  }
                },
                title: Text(
                  widget.label,
                  style: FlutterFlowTheme.of(context).titleLarge.override(
                        font: GoogleFonts.cabin(
                          fontWeight: FlutterFlowTheme.of(context)
                              .titleLarge
                              .fontWeight,
                          fontStyle:
                              FlutterFlowTheme.of(context).titleLarge.fontStyle,
                        ),
                        fontSize: 15.0,
                        letterSpacing: 0.0,
                        fontWeight:
                            FlutterFlowTheme.of(context).titleLarge.fontWeight,
                        fontStyle:
                            FlutterFlowTheme.of(context).titleLarge.fontStyle,
                      ),
                ),
                subtitle: Text(
                  widget.price,
                  style: FlutterFlowTheme.of(context).labelMedium.override(
                        font: GoogleFonts.roboto(
                          fontWeight: FlutterFlowTheme.of(context)
                              .labelMedium
                              .fontWeight,
                          fontStyle: FlutterFlowTheme.of(context)
                              .labelMedium
                              .fontStyle,
                        ),
                        letterSpacing: 0.0,
                        fontWeight:
                            FlutterFlowTheme.of(context).labelMedium.fontWeight,
                        fontStyle:
                            FlutterFlowTheme.of(context).labelMedium.fontStyle,
                      ),
                ),
                tileColor: FlutterFlowTheme.of(context).secondaryBackground,
                activeColor: FlutterFlowTheme.of(context).primary,
                checkColor: FlutterFlowTheme.of(context).info,
                dense: false,
                controlAffinity: ListTileControlAffinity.leading,
                contentPadding:
                    EdgeInsetsDirectional.fromSTEB(12.0, 0.0, 12.0, 0.0),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.0),
                ),
              ),
            ),
          ),
        ),
      ].divide(SizedBox(width: 16.0)),
    );
  }
}
