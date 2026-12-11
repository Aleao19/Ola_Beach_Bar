import '/components/button/button_widget.dart';
import '/components/loyalty_card/loyalty_card_widget.dart';
import '/components/profile_action/profile_action_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'profile_widget.dart' show ProfileWidget;
import 'package:flutter/material.dart';

class ProfileModel extends FlutterFlowModel<ProfileWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for LoyaltyCard.
  late LoyaltyCardModel loyaltyCardModel;
  // Model for ProfileAction.
  late ProfileActionModel profileActionModel1;
  // Model for ProfileAction.
  late ProfileActionModel profileActionModel2;
  // Model for ProfileAction.
  late ProfileActionModel profileActionModel3;
  // Model for ProfileAction.
  late ProfileActionModel profileActionModel4;
  // Model for ProfileAction.
  late ProfileActionModel profileActionModel5;
  // Model for Button.
  late ButtonModel buttonModel;

  @override
  void initState(BuildContext context) {
    loyaltyCardModel = createModel(context, () => LoyaltyCardModel());
    profileActionModel1 = createModel(context, () => ProfileActionModel());
    profileActionModel2 = createModel(context, () => ProfileActionModel());
    profileActionModel3 = createModel(context, () => ProfileActionModel());
    profileActionModel4 = createModel(context, () => ProfileActionModel());
    profileActionModel5 = createModel(context, () => ProfileActionModel());
    buttonModel = createModel(context, () => ButtonModel());
  }

  @override
  void dispose() {
    loyaltyCardModel.dispose();
    profileActionModel1.dispose();
    profileActionModel2.dispose();
    profileActionModel3.dispose();
    profileActionModel4.dispose();
    profileActionModel5.dispose();
    buttonModel.dispose();
  }
}
