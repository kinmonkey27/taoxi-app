import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_unionad/flutter_unionad.dart';
import 'package:sp_util/sp_util.dart';
import 'app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await ScreenUtil.ensureScreenSize();
  await SpUtil.getInstance();
  // await FlutterUnionad.register(
  //   androidAppId: "5721136",
  //   iosAppId: "5721136",
  //   appName: "淘喜",
  //   useMediation: true,
  //   debug: true,
  // );

  runApp(const ChatApp());
}
