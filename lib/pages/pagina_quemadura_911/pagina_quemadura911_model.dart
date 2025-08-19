import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'pagina_quemadura911_widget.dart' show PaginaQuemadura911Widget;
import 'package:flutter/material.dart';

class PaginaQuemadura911Model
    extends FlutterFlowModel<PaginaQuemadura911Widget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for PageView widget.
  PageController? pageViewController;

  int get pageViewCurrentIndex => pageViewController != null &&
          pageViewController!.hasClients &&
          pageViewController!.page != null
      ? pageViewController!.page!.round()
      : 0;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
