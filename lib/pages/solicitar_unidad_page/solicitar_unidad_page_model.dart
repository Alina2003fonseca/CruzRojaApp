import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'solicitar_unidad_page_widget.dart' show SolicitarUnidadPageWidget;
import 'package:flutter/material.dart';

class SolicitarUnidadPageModel
    extends FlutterFlowModel<SolicitarUnidadPageWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for phoneNumber widget.
  FocusNode? phoneNumberFocusNode;
  TextEditingController? phoneNumberTextController;
  String? Function(BuildContext, String?)? phoneNumberTextControllerValidator;
  // State field(s) for UbicacionInput widget.
  FocusNode? ubicacionInputFocusNode;
  TextEditingController? ubicacionInputTextController;
  String? Function(BuildContext, String?)?
      ubicacionInputTextControllerValidator;
  // State field(s) for description widget.
  FocusNode? descriptionFocusNode;
  TextEditingController? descriptionTextController;
  String? Function(BuildContext, String?)? descriptionTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    phoneNumberFocusNode?.dispose();
    phoneNumberTextController?.dispose();

    ubicacionInputFocusNode?.dispose();
    ubicacionInputTextController?.dispose();

    descriptionFocusNode?.dispose();
    descriptionTextController?.dispose();
  }
}
