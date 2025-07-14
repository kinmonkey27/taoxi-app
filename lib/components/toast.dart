// utils/toast_utils.dart

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

class ToastTitle {
  static void showToast(String? message) {
    if (message == null || message.isEmpty) return;

    Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.CENTER,
      timeInSecForIosWeb: 2,
      backgroundColor: Colors.black38,
      textColor: Colors.white,
      fontSize: 14.0,
    );
  }

  // 可选：提供不同类型的快捷提示
  static void showSuccess(String? message) {
    Fluttertoast.showToast(
      msg: message ?? '成功',
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: Colors.green,
      textColor: Colors.white,
      fontSize: 14.0,
    );
  }

  static void showError(String? message) {
    Fluttertoast.showToast(
      msg: message ?? '发生错误',
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: Colors.red,
      textColor: Colors.white,
      fontSize: 14.0,
    );
  }

  static void showInfo(String? message) {
    Fluttertoast.showToast(
      msg: message ?? '提示信息',
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: Colors.blue,
      textColor: Colors.white,
      fontSize: 14.0,
    );
  }
}
