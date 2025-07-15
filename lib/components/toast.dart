import 'package:bot_toast/bot_toast.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ToastTitle {
  static void showToast(String? message) {
    if (message == null || message.isEmpty) return;
    BotToast.showText(
      text: message,
      textStyle: const TextStyle(fontSize: 14, color: Colors.white),
      align: Alignment.center,
    );
  }
}
