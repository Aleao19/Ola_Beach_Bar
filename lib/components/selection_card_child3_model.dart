import '/components/extra_item_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'selection_card_child3_widget.dart' show SelectionCardChild3Widget;
import 'package:flutter/material.dart';

class SelectionCardChild3Model
    extends FlutterFlowModel<SelectionCardChild3Widget> {
  ///  State fields for stateful widgets in this component.

  // Model for ExtraItem.
  late ExtraItemModel extraItemModel1;
  // Model for ExtraItem.
  late ExtraItemModel extraItemModel2;

  @override
  void initState(BuildContext context) {
    extraItemModel1 = createModel(context, () => ExtraItemModel());
    extraItemModel2 = createModel(context, () => ExtraItemModel());
  }

  @override
  void dispose() {
    extraItemModel1.dispose();
    extraItemModel2.dispose();
  }
}
