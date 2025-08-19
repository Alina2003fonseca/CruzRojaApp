import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'crear_turno_widget.dart' show CrearTurnoWidget;
import 'package:flutter/material.dart';

class CrearTurnoModel extends FlutterFlowModel<CrearTurnoWidget> {
  ///  Local state fields for this page.

  DateTime? birthDate;

  List<DocumentReference> userRefs = [];
  void addToUserRefs(DocumentReference item) => userRefs.add(item);
  void removeFromUserRefs(DocumentReference item) => userRefs.remove(item);
  void removeAtIndexFromUserRefs(int index) => userRefs.removeAt(index);
  void insertAtIndexInUserRefs(int index, DocumentReference item) =>
      userRefs.insert(index, item);
  void updateUserRefsAtIndex(int index, Function(DocumentReference) updateFn) =>
      userRefs[index] = updateFn(userRefs[index]);

  ///  State fields for stateful widgets in this page.

  // State field(s) for RolDropDown widget.
  String? rolDropDownValue;
  FormFieldController<String>? rolDropDownValueController;
  // State field(s) for NombreDropDown widget.
  String? nombreDropDownValue;
  FormFieldController<String>? nombreDropDownValueController;
  // State field(s) for FechaTurnoInput widget.
  FocusNode? fechaTurnoInputFocusNode;
  TextEditingController? fechaTurnoInputTextController;
  String? Function(BuildContext, String?)?
      fechaTurnoInputTextControllerValidator;
  // State field(s) for InicioTurnoInput widget.
  FocusNode? inicioTurnoInputFocusNode;
  TextEditingController? inicioTurnoInputTextController;
  String? Function(BuildContext, String?)?
      inicioTurnoInputTextControllerValidator;
  // State field(s) for FinTurnoInput widget.
  FocusNode? finTurnoInputFocusNode;
  TextEditingController? finTurnoInputTextController;
  String? Function(BuildContext, String?)? finTurnoInputTextControllerValidator;
  // Stores action output result for [Backend Call - Create Document] action in botonTurno widget.
  TurnosRecord? turno;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    fechaTurnoInputFocusNode?.dispose();
    fechaTurnoInputTextController?.dispose();

    inicioTurnoInputFocusNode?.dispose();
    inicioTurnoInputTextController?.dispose();

    finTurnoInputFocusNode?.dispose();
    finTurnoInputTextController?.dispose();
  }
}
