import 'package:boss_im/getX/user_logic.dart';
import 'module/market_page.dart';
import 'module/products_auth_page.dart';
import 'products_logic.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProductsPage extends StatelessWidget {
  final user = Get.find<UserLogic>();
  final products = Get.find<ProductsLogic>();
  ProductsPage({super.key});

  static List<Widget> data = [
    MarketPage(),
    const ProductsAuthPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Obx(() => Scaffold(
          body: data[products.index.value],
          bottomNavigationBar: BottomNavigationBar(
            onTap: (val) => products.index.value = val,
            backgroundColor: const Color(0xffffffff),
            currentIndex: products.index.value,
            selectedItemColor: Color(0xff333333),
            selectedLabelStyle: TextStyle(fontSize: 11.w),
            unselectedLabelStyle: TextStyle(fontSize: 11.w),
            items: <BottomNavigationBarItem>[
              BottomNavigationBarItem(
                icon: Image.asset(
                  'assets/images/icons/products_market_false.png',
                  width: 32.w,
                  height: 32.h,
                ),
                activeIcon: Image.asset(
                    'assets/images/icons/products_market_true.png',
                    width: 32.w,
                    height: 32.h),
                label: 'market'.tr,
              ),
              BottomNavigationBarItem(
                icon: Image.asset(
                  'assets/images/icons/products_auth_false.png',
                  width: 32.w,
                  height: 32.h,
                ),
                activeIcon: Image.asset(
                    'assets/images/icons/products_auth_true.png',
                    width: 32.w,
                    height: 32.h),
                label: 'authorize'.tr,
              ),
            ],
          ),
        ));
  }
}
