import '/components/quick_action_widget.dart';
import '/components/room_card_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'inicio_widget.dart' show InicioWidget;
import 'package:flutter/material.dart';

class InicioModel extends FlutterFlowModel<InicioWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for QuickAction.
  late QuickActionModel quickActionModel1;
  // Model for QuickAction.
  late QuickActionModel quickActionModel2;
  // Model for QuickAction.
  late QuickActionModel quickActionModel3;
  // Model for RoomCard.
  late RoomCardModel roomCardModel1;
  // Model for RoomCard.
  late RoomCardModel roomCardModel2;
  // Model for RoomCard.
  late RoomCardModel roomCardModel3;

  @override
  void initState(BuildContext context) {
    quickActionModel1 = createModel(context, () => QuickActionModel());
    quickActionModel2 = createModel(context, () => QuickActionModel());
    quickActionModel3 = createModel(context, () => QuickActionModel());
    roomCardModel1 = createModel(context, () => RoomCardModel());
    roomCardModel2 = createModel(context, () => RoomCardModel());
    roomCardModel3 = createModel(context, () => RoomCardModel());
  }

  @override
  void dispose() {
    quickActionModel1.dispose();
    quickActionModel2.dispose();
    quickActionModel3.dispose();
    roomCardModel1.dispose();
    roomCardModel2.dispose();
    roomCardModel3.dispose();
  }
}
