import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'calendar_day_model.dart';
export 'calendar_day_model.dart';

class CalendarDayWidget extends StatefulWidget {
  const CalendarDayWidget({
    super.key,
    bool? isSelected,
    bool? inRange,
    String? label,
  })  : this.isSelected = isSelected ?? false,
        this.inRange = inRange ?? false,
        this.label = label ?? '1';

  final bool isSelected;
  final bool inRange;
  final String label;

  @override
  State<CalendarDayWidget> createState() => _CalendarDayWidgetState();
}

class _CalendarDayWidgetState extends State<CalendarDayWidget> {
  late CalendarDayModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CalendarDayModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 36.0,
      decoration: BoxDecoration(
        color: valueOrDefault<Color>(
          () {
            if (valueOrDefault<bool>(
              widget.isSelected,
              false,
            )) {
              return FlutterFlowTheme.of(context).primary;
            } else if (valueOrDefault<bool>(
              widget.inRange,
              false,
            )) {
              return Color(0x2617505C);
            } else {
              return Colors.transparent;
            }
          }(),
          Color(0x00000000),
        ),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(valueOrDefault<double>(
            valueOrDefault<bool>(
              widget.isSelected,
              false,
            )
                ? 9999.0
                : 0.0,
            0.0,
          )),
          topRight: Radius.circular(valueOrDefault<double>(
            valueOrDefault<bool>(
              widget.isSelected,
              false,
            )
                ? 9999.0
                : 0.0,
            0.0,
          )),
          bottomLeft: Radius.circular(valueOrDefault<double>(
            valueOrDefault<bool>(
              widget.isSelected,
              false,
            )
                ? 9999.0
                : 0.0,
            0.0,
          )),
          bottomRight: Radius.circular(valueOrDefault<double>(
            valueOrDefault<bool>(
              widget.isSelected,
              false,
            )
                ? 9999.0
                : 0.0,
            0.0,
          )),
        ),
        shape: BoxShape.rectangle,
      ),
      alignment: AlignmentDirectional(0.0, 0.0),
      child: Text(
        valueOrDefault<String>(
          widget.label,
          '1',
        ),
        style: FlutterFlowTheme.of(context).bodySmall.override(
              font: GoogleFonts.roboto(
                fontWeight: FlutterFlowTheme.of(context).bodySmall.fontWeight,
                fontStyle: FlutterFlowTheme.of(context).bodySmall.fontStyle,
              ),
              color: valueOrDefault<Color>(
                valueOrDefault<bool>(
                  widget.isSelected,
                  false,
                )
                    ? Colors.white
                    : FlutterFlowTheme.of(context).primaryText,
                Color(0x00000000),
              ),
              letterSpacing: 0.0,
              fontWeight: FlutterFlowTheme.of(context).bodySmall.fontWeight,
              fontStyle: FlutterFlowTheme.of(context).bodySmall.fontStyle,
              lineHeight: 1.4,
            ),
      ),
    );
  }
}
