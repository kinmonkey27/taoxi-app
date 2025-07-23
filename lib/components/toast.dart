import 'package:bot_toast/bot_toast.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ToastTitle {
  static void showToast(String? message) {
    if (message == null || message.isEmpty) return;
    BotToast.showText(
      text: message,
      textStyle: const TextStyle(fontSize: 14, color: Colors.white),
      align: Alignment.center,
    );
  }

  static void showLoadingToast(String? message) {
    if (message == null || message.isEmpty) return;

    BotToast.showCustomLoading(
      toastBuilder: (cancel) {
        return Container(
          padding: EdgeInsets.symmetric(horizontal: 32.w, vertical: 16.h),
          decoration: BoxDecoration(
            color: Colors.black.withOpacity(0.7),
            borderRadius: BorderRadius.circular(8.r),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const CircularProgressIndicator(color: Colors.white),
              SizedBox(height: 12.h),
              Text(message, style: const TextStyle(color: Colors.white)),
            ],
          ),
        );
      },
    );
  }
}
