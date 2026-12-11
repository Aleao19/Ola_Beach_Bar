import '/components/bottom_nav/bottom_nav_widget.dart';
import '/components/button/button_widget.dart';
import '/components/event_card/event_card_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'events_widget.dart' show EventsWidget;
import 'package:flutter/material.dart';

class EventsModel extends FlutterFlowModel<EventsWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for Button.
  late ButtonModel buttonModel;
  // Model for EventCard.
  late EventCardModel eventCardModel1;
  // Model for EventCard.
  late EventCardModel eventCardModel2;
  // Model for EventCard.
  late EventCardModel eventCardModel3;
  // Model for BottomNav.
  late BottomNavModel bottomNavModel;

  @override
  void initState(BuildContext context) {
    buttonModel = createModel(context, () => ButtonModel());
    eventCardModel1 = createModel(context, () => EventCardModel());
    eventCardModel2 = createModel(context, () => EventCardModel());
    eventCardModel3 = createModel(context, () => EventCardModel());
    bottomNavModel = createModel(context, () => BottomNavModel());
  }

  @override
  void dispose() {
    buttonModel.dispose();
    eventCardModel1.dispose();
    eventCardModel2.dispose();
    eventCardModel3.dispose();
    bottomNavModel.dispose();
  }
}
