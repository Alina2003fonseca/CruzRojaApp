import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'sign_up_page_widget.dart' show SignUpPageWidget;
import 'package:flutter/material.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

class SignUpPageModel extends FlutterFlowModel<SignUpPageWidget> {
  ///  Local state fields for this page.

  DateTime? birthDate;

  List<String> listaroles = [];
  void addToListaroles(String item) => listaroles.add(item);
  void removeFromListaroles(String item) => listaroles.remove(item);
  void removeAtIndexFromListaroles(int index) => listaroles.removeAt(index);
  void insertAtIndexInListaroles(int index, String item) =>
      listaroles.insert(index, item);
  void updateListarolesAtIndex(int index, Function(String) updateFn) =>
      listaroles[index] = updateFn(listaroles[index]);

  ///  State fields for stateful widgets in this page.

  // State field(s) for NicknameInput widget.
  FocusNode? nicknameInputFocusNode;
  TextEditingController? nicknameInputTextController;
  String? Function(BuildContext, String?)? nicknameInputTextControllerValidator;
  // State field(s) for EmailInput widget.
  FocusNode? emailInputFocusNode;
  TextEditingController? emailInputTextController;
  String? Function(BuildContext, String?)? emailInputTextControllerValidator;
  // State field(s) for PasswordInput widget.
  FocusNode? passwordInputFocusNode;
  TextEditingController? passwordInputTextController;
  late bool passwordInputVisibility;
  String? Function(BuildContext, String?)? passwordInputTextControllerValidator;
  // State field(s) for ConfirmationPasswordInput widget.
  FocusNode? confirmationPasswordInputFocusNode;
  TextEditingController? confirmationPasswordInputTextController;
  late bool confirmationPasswordInputVisibility;
  String? Function(BuildContext, String?)?
      confirmationPasswordInputTextControllerValidator;
  // State field(s) for BirthDayInput widget.
  FocusNode? birthDayInputFocusNode;
  TextEditingController? birthDayInputTextController;
  late MaskTextInputFormatter birthDayInputMask;
  String? Function(BuildContext, String?)? birthDayInputTextControllerValidator;
  // State field(s) for DropDown widget.
  String? dropDownValue;
  FormFieldController<String>? dropDownValueController;
  // Stores action output result for [Custom Action - parseDate] action in SignupButton widget.
  DateTime? birthdate;

  @override
  void initState(BuildContext context) {
    passwordInputVisibility = false;
    confirmationPasswordInputVisibility = false;
  }

  @override
  void dispose() {
    nicknameInputFocusNode?.dispose();
    nicknameInputTextController?.dispose();

    emailInputFocusNode?.dispose();
    emailInputTextController?.dispose();

    passwordInputFocusNode?.dispose();
    passwordInputTextController?.dispose();

    confirmationPasswordInputFocusNode?.dispose();
    confirmationPasswordInputTextController?.dispose();

    birthDayInputFocusNode?.dispose();
    birthDayInputTextController?.dispose();
  }
}
