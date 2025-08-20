import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'roles_widget.dart' show RolesWidget;
import 'package:flutter/material.dart';

class RolesModel extends FlutterFlowModel<RolesWidget> {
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

  String rol = 'Ninguno';

  ///  State fields for stateful widgets in this page.

  // State field(s) for RolDropDown widget.
  String? rolDropDownValue;
  FormFieldController<String>? rolDropDownValueController;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
