import 'package:boss_im/getX/download_logic.dart';
import 'package:boss_im/getX/language_logic.dart';
import 'package:boss_im/getX/user_logic.dart';
import 'package:boss_im/lang/app_translations.dart';
import 'package:boss_im/pages/goods/goods_logic.dart';
import 'package:bot_toast/bot_toast.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'routes/app_pages.dart';

class ChatApp extends StatelessWidget {
  const ChatApp({super.key});

  @override
  Widget build(BuildContext context) {
    final mediaQueryData = MediaQueryData.fromView(View.of(context))
        .copyWith(textScaler: TextScaler.linear(1.0));
    return MediaQuery(
      data: mediaQueryData,
      child: ScreenUtilInit(
        designSize: const Size(375, 812),
        builder: (context, child) {
          return GetMaterialApp(
            debugShowCheckedModeBanner: true,
            enableLog: true,
            getPages: AppPages.pages,
            initialBinding: InitBinding(),
            initialRoute: AppRoutes.splash,
            translations: AppTranslations(), // 多语言支持
            locale: Get.put(LanguageLogic()).currentLocale.value,
            fallbackLocale: const Locale('en', 'US'), // 回退语言
            theme: _themeData,
            title: 'BOSS喜信',
            builder: BotToastInit(), //toast
            navigatorObservers: [BotToastNavigatorObserver()],
          );
        },
      ),
    );
  }

  ThemeData get _themeData => ThemeData.light().copyWith(
        scaffoldBackgroundColor: const Color(0xfff5f5f5),
        appBarTheme: AppBarTheme(
          backgroundColor: const Color(0x00F4F5F7),
          centerTitle: true,
          surfaceTintColor: Colors.transparent,
          titleTextStyle: TextStyle(
            color: const Color(0xff333333),
            fontSize: 18.w,
            fontWeight: FontWeight.w600,
          ),
        ),
        textTheme: TextTheme(
          bodyMedium: TextStyle(
            color: const Color(0xff333333),
            fontSize: 14.sp,
          ),
          // 正文类
          bodyLarge: TextStyle(
            fontSize: 14.sp,
            color: const Color(0xff333333),
          ),
        ),
        canvasColor: Colors.white,
        textSelectionTheme: const TextSelectionThemeData()
            .copyWith(cursorColor: const Color(0xffFFCD01)),
        checkboxTheme: const CheckboxThemeData().copyWith(
          checkColor: WidgetStateProperty.all(Colors.white),
          fillColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.disabled)) {
              return Colors.grey;
            }
            if (states.contains(WidgetState.selected)) {
              return const Color(0xffFFCD01);
            }
            return Colors.white;
          }),
          side: BorderSide(color: Colors.grey.shade500, width: 1),
        ),
        dialogTheme: const DialogTheme().copyWith(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.0),
          ),
        ),
        textButtonTheme: TextButtonThemeData(
          style: ButtonStyle(
            shape: WidgetStateProperty.all(
              RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4.0),
              ),
            ),
            textStyle: WidgetStatePropertyAll(
              TextStyle(
                fontSize: 16.sp,
                color: Colors.black,
              ),
            ),
            foregroundColor: const WidgetStatePropertyAll(Colors.black),
          ),
        ),
        progressIndicatorTheme: const ProgressIndicatorThemeData().copyWith(
            color: Colors.white,
            linearTrackColor: Colors.grey[300],
            circularTrackColor: Colors.grey[300]),
        cupertinoOverrideTheme: CupertinoThemeData(
          brightness: Brightness.light,
          primaryColor: CupertinoColors.systemBlue,
          barBackgroundColor: Colors.white,
          textTheme: const CupertinoTextThemeData().copyWith(
            navActionTextStyle:
                TextStyle(color: CupertinoColors.label, fontSize: 17.sp),
            actionTextStyle:
                TextStyle(color: CupertinoColors.systemBlue, fontSize: 17.sp),
            textStyle: TextStyle(color: CupertinoColors.label, fontSize: 17.sp),
            navLargeTitleTextStyle:
                TextStyle(color: CupertinoColors.label, fontSize: 20.sp),
            navTitleTextStyle:
                TextStyle(color: CupertinoColors.label, fontSize: 17.sp),
            pickerTextStyle:
                TextStyle(color: CupertinoColors.label, fontSize: 17.sp),
            tabLabelTextStyle:
                TextStyle(color: CupertinoColors.label, fontSize: 17.sp),
            dateTimePickerTextStyle:
                TextStyle(color: CupertinoColors.label, fontSize: 17.sp),
          ),
        ),
      );
}

class InitBinding extends Bindings {
  @override
  void dependencies() {
    // Get.put(DownloadLogic());
    // Get.put(GoodsLogic());
  }
}
