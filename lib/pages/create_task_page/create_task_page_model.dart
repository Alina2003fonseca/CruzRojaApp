import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'create_task_page_widget.dart' show CreateTaskPageWidget;
import 'package:flutter/material.dart';

class CreateTaskPageModel extends FlutterFlowModel<CreateTaskPageWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for TipodeemergenciaInput widget.
  FocusNode? tipodeemergenciaInputFocusNode;
  TextEditingController? tipodeemergenciaInputTextController;
  String? Function(BuildContext, String?)?
      tipodeemergenciaInputTextControllerValidator;
  // State field(s) for DetallesdelsucesoInput widget.
  FocusNode? detallesdelsucesoInputFocusNode;
  TextEditingController? detallesdelsucesoInputTextController;
  String? Function(BuildContext, String?)?
      detallesdelsucesoInputTextControllerValidator;
  // State field(s) for EstadodelreporteInput widget.
  String? estadodelreporteInputValue;
  FormFieldController<String>? estadodelreporteInputValueController;
  // Stores action output result for [Backend Call - Create Document] action in EnviarReporteButton widget.
  TasksRecord? taskResult;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    tipodeemergenciaInputFocusNode?.dispose();
    tipodeemergenciaInputTextController?.dispose();

    detallesdelsucesoInputFocusNode?.dispose();
    detallesdelsucesoInputTextController?.dispose();
  }
}
