import '/components/extra_item_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'selection_card_child3_model.dart';
export 'selection_card_child3_model.dart';

class SelectionCardChild3Widget extends StatefulWidget {
  const SelectionCardChild3Widget({super.key});

  @override
  State<SelectionCardChild3Widget> createState() =>
      _SelectionCardChild3WidgetState();
}

class _SelectionCardChild3WidgetState extends State<SelectionCardChild3Widget> {
  late SelectionCardChild3Model _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SelectionCardChild3Model());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        wrapWithModel(
          model: _model.extraItemModel1,
          updateCallback: () => safeSetState(() {}),
          child: ExtraItemWidget(
            label: 'Clase privada de surf',
            selected: 'true',
            price: '\$50',
          ),
        ),
        Divider(
          height: 16.0,
          thickness: 1.0,
          indent: 0.0,
          endIndent: 0.0,
          color: FlutterFlowTheme.of(context).alternate,
        ),
        wrapWithModel(
          model: _model.extraItemModel2,
          updateCallback: () => safeSetState(() {}),
          child: ExtraItemWidget(
            label: 'Tour en kayak',
            selected: 'false',
            price: '\$35',
          ),
        ),
      ].divide(SizedBox(height: 16.0)),
    );
  }
}
