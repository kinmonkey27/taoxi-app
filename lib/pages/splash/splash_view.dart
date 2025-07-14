import 'package:boss_im/pages/splash/splash_logic.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SplashPage extends StatelessWidget {
  final logic = Get.put(SplashLogic());
  SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Image.asset(
        'assets/images/init.png',
        fit: BoxFit.cover,
      ),
    );
  }
}
