import 'dart:async';
import 'package:boss_im/widget/toast.dart';
import 'package:boss_im/routes/app_pages.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter/material.dart';
import 'dart:typed_data'; // 提供 ByteData 和 Uint8List
import 'dart:ui' as ui;
import 'package:flutter/rendering.dart';
import 'package:image_gallery_saver_plus/image_gallery_saver_plus.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Public {
  static InputDecoration inputDeco({
    String? hintText,
    Widget? prefixIcon,
    Widget? suffixIcon,
  }) {
    return InputDecoration(
      hintText: hintText,
      hintStyle: TextStyle(
        color: const Color(0xffcccccc),
        fontWeight: FontWeight.normal,
        fontSize: 15.w,
      ),
      enabledBorder: const UnderlineInputBorder(
        borderSide: BorderSide(
          color: Color(0xffe8e8e8),
        ),
      ),
      focusedBorder: const UnderlineInputBorder(
        borderSide: BorderSide(
          color: Color(0xffFFCD01),
        ),
      ),
      errorBorder: const UnderlineInputBorder(
        borderSide: BorderSide(
          color: Color(0xffac453c),
        ),
      ),
      focusedErrorBorder: const UnderlineInputBorder(
        borderSide: BorderSide(
          color: Color(0xffac453c),
        ),
      ),
      prefixIcon: prefixIcon,
      suffixIcon: suffixIcon,
      contentPadding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 10.w),
    );
  }
}

TextSpan buildProtocolLink(String text, String code) {
  return TextSpan(
    text: text,
    style: TextStyle(color: Color(0xff333333)),
    recognizer: TapGestureRecognizer()
      ..onTap = () {
        Get.toNamed(AppRoutes.protocolDetailPage, arguments: {'code': code});
      },
  );
}

///去掉数字后面多余的0
formatNumber(String number) {
  if (number.isEmpty) {
    number = '0';
  }
  final value = double.parse(number);
  if (value >= 1e8) {
    // 大于等于一亿（100,000,000）
    double newValue = value / 1e8;
    String formattedValue = newValue.toStringAsFixed(2); // 固定两位小数
    if (formattedValue.endsWith('.00')) {
      formattedValue = formattedValue.replaceAll('.00', '');
    }
    return '$formattedValue亿';
  } else if (value >= 1e4) {
    // 大于等于一万（10,000）
    double newValue = value / 1e4;
    String formattedValue = newValue.toStringAsFixed(2);
    if (formattedValue.endsWith('.00')) {
      formattedValue = formattedValue.replaceAll('.00', '');
    }
    return '$formattedValue万';
  } else {
    // 对于小于万的数值直接进行四舍五入到指定的小数位
    String formattedValue = value.toStringAsFixed(2);
    formattedValue = formattedValue.replaceAll(RegExp(r'(?<=\..*)0+$'), '');
    if (formattedValue.endsWith('.')) {
      formattedValue = formattedValue.substring(0, formattedValue.length - 1);
    }
    return formattedValue;
  }
}

///复制
Future<void> copy(text) async {
  await Clipboard.setData(
    ClipboardData(text: text),
  );
  ToastTitle.showToast('复制成功');
}

///保存成图片到相册
GlobalKey globalKey = GlobalKey();
Future<void> savePoster() async {
  try {
    // 确保 Widget 树已完成渲染
    await Future.delayed(Duration(milliseconds: 100));
    if (globalKey.currentContext == null) {
      print('Widget 尚未挂载到树中，无法捕获图片');
      return;
    }

    // 1. 使用 GlobalKey 获取 RenderRepaintBoundary
    RenderRepaintBoundary boundary =
        globalKey.currentContext!.findRenderObject() as RenderRepaintBoundary;

    // 2. 将 RenderRepaintBoundary 转换为 Image
    ui.Image image = await boundary.toImage(pixelRatio: 4);

    // 3. 将 Image 转换为 ByteData
    ByteData? byteData = await image.toByteData(format: ui.ImageByteFormat.png);

    if (byteData == null) {
      print('无法将图片转换为字节数据');
      return;
    }

    // 4. 将 ByteData 转换为 Uint8List
    Uint8List pngBytes = byteData.buffer.asUint8List();

    // 5. 保存图片到相册
    final result = await ImageGallerySaverPlus.saveImage(pngBytes);
    if (result['isSuccess']) {
      ToastTitle.showToast('已保存到相册');
    } else {
      print('保存到相册失败');
    }
  } catch (e) {
    print('捕获图片失败: $e');
  }
}
