import 'package:material_ui/material_ui.dart';
import 'package:notes_with_firebase/main.dart';

void showMsg(String? msg, [bool isError = true]){
  scaffoldMessengerkey.currentState?.showSnackBar(
    SnackBar(content: Text(msg!), backgroundColor: isError ? Colors.red : Colors.green),
  );
}