// import 'package:boss_im/routes/app_navigator.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_unionad/flutter_unionad.dart';
//
// class AdView extends StatelessWidget {
//   const AdView({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: FlutterUnionadSplashAdView(
//         //android 开屏广告广告id 必填 889033013 102729400
//         androidCodeId: "103552338",
//         //ios 开屏广告广告id 必填
//         iosCodeId: "103552338",
//         //是否支持 DeepLink 选填
//         supportDeepLink: true,
//         // 期望view 宽度 dp 选填
//         width: MediaQuery.of(context).size.width,
//         //期望view高度 dp 选填
//         height: MediaQuery.of(context).size.height - 100,
//         //是否影藏跳过按钮(当影藏的时候显示自定义跳过按钮) 默认显示
//         hideSkip: false,
//         //超时时间
//         timeout: 3000,
//         callBack: FlutterUnionadSplashCallBack(
//           onShow: () {
//             print("开屏广告显示");
//           },
//           onClick: () {
//             print("开屏广告点击");
//           },
//           onFail: (error) {
//             print("开屏广告失败 $error");
//
//             AppNavigator.startMain();
//           },
//           onFinish: () {
//             print("开屏广告倒计时结束");
//             AppNavigator.startMain();
//           },
//           onSkip: () {
//             print("开屏广告跳过");
//             AppNavigator.startMain();
//           },
//           onTimeOut: () {
//             AppNavigator.startMain();
//           },
//         ),
//       ),
//     );
//   }
// }
