import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'agregar_rol_widget.dart' show AgregarRolWidget;
import 'package:flutter/material.dart';

class AgregarRolModel extends FlutterFlowModel<AgregarRolWidget> {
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

  // State field(s) for IDRolTextField widget.
  FocusNode? iDRolTextFieldFocusNode;
  TextEditingController? iDRolTextFieldTextController;
  String? Function(BuildContext, String?)?
      iDRolTextFieldTextControllerValidator;
  // State field(s) for NombreRolTextField widget.
  FocusNode? nombreRolTextFieldFocusNode;
  TextEditingController? nombreRolTextFieldTextController;
  String? Function(BuildContext, String?)?
      nombreRolTextFieldTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    iDRolTextFieldFocusNode?.dispose();
    iDRolTextFieldTextController?.dispose();

    nombreRolTextFieldFocusNode?.dispose();
    nombreRolTextFieldTextController?.dispose();
  }
}
