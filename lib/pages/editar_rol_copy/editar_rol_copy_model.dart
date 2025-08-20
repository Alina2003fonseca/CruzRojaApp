import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'editar_rol_copy_widget.dart' show EditarRolCopyWidget;
import 'package:flutter/material.dart';

class EditarRolCopyModel extends FlutterFlowModel<EditarRolCopyWidget> {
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

  // State field(s) for DropDown widget.
  String? dropDownValue;
  FormFieldController<String>? dropDownValueController;
  // State field(s) for NombreRolTextField widget.
  FocusNode? nombreRolTextFieldFocusNode;
  TextEditingController? nombreRolTextFieldTextController;
  String? Function(BuildContext, String?)?
      nombreRolTextFieldTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    nombreRolTextFieldFocusNode?.dispose();
    nombreRolTextFieldTextController?.dispose();
  }
}
