import '/components/date_box_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'confirmacion_widget.dart' show ConfirmacionWidget;
import 'package:flutter/material.dart';

class ConfirmacionModel extends FlutterFlowModel<ConfirmacionWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for DateBox.
  late DateBoxModel dateBoxModel1;
  // Model for DateBox.
  late DateBoxModel dateBoxModel2;

  @override
  void initState(BuildContext context) {
    dateBoxModel1 = createModel(context, () => DateBoxModel());
    dateBoxModel2 = createModel(context, () => DateBoxModel());
  }

  @override
  void dispose() {
    dateBoxModel1.dispose();
    dateBoxModel2.dispose();
  }
}
