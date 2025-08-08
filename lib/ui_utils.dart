import 'package:event_app/app_them.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

class UiUtils {
  static void showSuccessMessage(String message)=>Fluttertoast.showToast(
        msg: message,
        toastLength: Toast.LENGTH_LONG,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 5,
        backgroundColor: Colors.green,
        textColor: AppThem.wihte,
        fontSize: 16.0
    );
  static void showErrorMessage([String? message])=> Fluttertoast.showToast(
        msg: message ?? 'SomeThing is wrong',
        toastLength: Toast.LENGTH_LONG,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 5,
        backgroundColor: Colors.red, 
        textColor: AppThem.wihte,
        fontSize: 16.0
    );
}