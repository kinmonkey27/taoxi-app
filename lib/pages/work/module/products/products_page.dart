import 'package:boss_im/getX/user_logic.dart';
import 'module/market_page.dart';
import 'module/products_auth_page.dart';
import 'products_logic.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProductsPage extends StatefulWidget {
  const ProductsPage({super.key});

  @override
  State<ProductsPage> createState() => _ProductsPageState();
}

class _ProductsPageState extends State<ProductsPage> {
  final user = Get.find<UserLogic>();
  final products = Get.put(ProductsLogic());
  static List<Widget> data = <Widget>[
    MarketPage(),
    ProductsAuthPage(),
  ];

  // @override
  // void initState() {
  //   products.getList();
  //   super.initState();
  // }

  @override
  Widget build(BuildContext context) {
    return Obx(() => Scaffold(
          body: data[user.index.value],
          bottomNavigationBar: BottomNavigationBar(
            onTap: (index) {
              user.index.value = index;
            },
            backgroundColor: const Color(0xffffffff),
            currentIndex: user.index.value,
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
                label: '市场',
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
                label: '授权',
              ),
            ],
          ),
        ));
  }
}
