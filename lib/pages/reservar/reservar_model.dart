import '/backend/backend.dart';
import '/components/selection_card_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'reservar_widget.dart' show ReservarWidget;
import 'package:flutter/material.dart';

class ReservarModel extends FlutterFlowModel<ReservarWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for SelectionCard.
  late SelectionCardModel selectionCardModel1;
  DateTime? datePicked;
  // Model for SelectionCard.
  late SelectionCardModel selectionCardModel2;
  // Model for SelectionCard.
  late SelectionCardModel selectionCardModel3;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  List<ServiciosRecord>? serviciosDisponibles;
  // Stores action output result for [Custom Action - generarCodigoReserva] action in Button widget.
  String? codigoNuevo;
  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  ReservasRecord? reservaCreada;

  @override
  void initState(BuildContext context) {
    selectionCardModel1 = createModel(context, () => SelectionCardModel());
    selectionCardModel2 = createModel(context, () => SelectionCardModel());
    selectionCardModel3 = createModel(context, () => SelectionCardModel());
  }

  @override
  void dispose() {
    selectionCardModel1.dispose();
    selectionCardModel2.dispose();
    selectionCardModel3.dispose();
  }
}
