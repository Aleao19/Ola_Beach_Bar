import '/components/service_item_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'detalle_habitaciones_widget.dart' show DetalleHabitacionesWidget;
import 'package:flutter/material.dart';

class DetalleHabitacionesModel
    extends FlutterFlowModel<DetalleHabitacionesWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for ServiceItem.
  late ServiceItemModel serviceItemModel1;
  // Model for ServiceItem.
  late ServiceItemModel serviceItemModel2;
  // Model for ServiceItem.
  late ServiceItemModel serviceItemModel3;
  // Model for ServiceItem.
  late ServiceItemModel serviceItemModel4;

  @override
  void initState(BuildContext context) {
    serviceItemModel1 = createModel(context, () => ServiceItemModel());
    serviceItemModel2 = createModel(context, () => ServiceItemModel());
    serviceItemModel3 = createModel(context, () => ServiceItemModel());
    serviceItemModel4 = createModel(context, () => ServiceItemModel());
  }

  @override
  void dispose() {
    serviceItemModel1.dispose();
    serviceItemModel2.dispose();
    serviceItemModel3.dispose();
    serviceItemModel4.dispose();
  }
}
