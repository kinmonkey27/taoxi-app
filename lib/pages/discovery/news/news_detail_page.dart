import 'package:boss_im/components/button.dart';
import 'package:boss_im/getX/user_logic.dart';
import 'package:boss_im/pages/discovery/news/news_logic.dart';
import 'package:boss_im/utils/public.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:get/get.dart';
import 'package:html/parser.dart' show parse;

String extractPlainText(String htmlContent) {
  final document = parse(htmlContent);
  return document.body?.text ?? '';
}

class NewsDetailPage extends StatelessWidget {
  final user = Get.find<UserLogic>();
  final news = Get.find<NewsLogic>();
  NewsDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        appBar: AppBar(
          title: Text('news'.tr),
        ),
        body: Container(
          decoration: BoxDecoration(
            color: Color(0xfffffffff),
            borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.1), // 阴影的颜色和透明度
                spreadRadius: 3, // 扩散程度，数值越大，阴影越分散，范围越大
                blurRadius: 7, // 模糊半径，数值越大，阴影越模糊
                offset: Offset(0, 3), // 偏移量，可以通过x,y值调整阴影的位置
              ),
            ],
          ),
          child: ListView(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            children: [
              Container(
                padding: EdgeInsets.symmetric(vertical: 12.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      news.newsModel.value!.description,
                      style: TextStyle(
                        fontSize: 17.w,
                        color: Color(0xff1E242E),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      'publishedAt'.trArgs([news.newsModel.value!.createdAt]),
                      style: TextStyle(
                        color: Color(0xff999999),
                      ),
                    ),
                  ],
                ),
              ),
              HtmlWidget(news.newsModel.value!.content),
            ],
          ),
        ),
        bottomNavigationBar: Container(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
          decoration: const BoxDecoration(
            color: Color(0xffffffff),
            boxShadow: [
              BoxShadow(
                color: Color(0xffDFDFDF),
                spreadRadius: .4,
              ),
            ],
          ),
          child: SafeArea(
            child: Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      Get.dialog(
                        AlertDialog(
                          contentPadding: EdgeInsets.zero,
                          backgroundColor: Colors.transparent,
                          content: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Obx(() => RepaintBoundary(
                                    key: globalKey,
                                    child: Container(
                                      padding: EdgeInsets.all(16),
                                      height: 414,
                                      width: 310,
                                      decoration: BoxDecoration(
                                        color: Color(0xffffffff),
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: Column(
                                        children: [
                                          Container(
                                            height: 314,
                                            width: 280,
                                            padding: const EdgeInsets.all(12),
                                            decoration: BoxDecoration(
                                              color: const Color(0xffF6F7F9),
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                            ),
                                            child: Column(
                                              children: [
                                                Row(
                                                  children: [
                                                    ClipRRect(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(18.w),
                                                        child: Image.network(
                                                          news.newsModel.value!
                                                              .org!.avatar,
                                                          width: 36.w,
                                                          height: 36.h,
                                                        )),
                                                    SizedBox(width: 8.w),
                                                    Expanded(
                                                      child: Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          Text(
                                                            news
                                                                .newsModel
                                                                .value!
                                                                .org!
                                                                .title,
                                                            style: TextStyle(
                                                              color: Color(
                                                                  0xff333333),
                                                              fontSize: 14.w,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w600,
                                                              overflow:
                                                                  TextOverflow
                                                                      .ellipsis,
                                                            ),
                                                          ),
                                                          Text(
                                                            news
                                                                .newsModel
                                                                .value!
                                                                .createdAt
                                                                .toString(),
                                                            style: TextStyle(
                                                                fontSize: 12.w,
                                                                color: Color(
                                                                    0xff999999)),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                SizedBox(height: 12.h),
                                                Container(
                                                  alignment:
                                                      Alignment.centerLeft,
                                                  child: Text(
                                                    news.newsModel.value!.title,
                                                    style: const TextStyle(
                                                        fontWeight:
                                                            FontWeight.w600),
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                  ),
                                                ),
                                                Text(
                                                  extractPlainText(news
                                                      .newsModel
                                                      .value!
                                                      .content),
                                                  style: const TextStyle(
                                                      color: Color(0xff333333)),
                                                  maxLines: 10,
                                                ),
                                              ],
                                            ),
                                          ),
                                          Spacer(),
                                          Row(
                                            children: [
                                              Expanded(
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Row(
                                                      children: [
                                                        Image.asset(
                                                            'assets/images/logo.png',
                                                            width: 32.w),
                                                        SizedBox(width: 4.w),
                                                        Text(
                                                          'bossXiXin'.tr,
                                                          style: TextStyle(
                                                            color: Color(
                                                                0xff333333),
                                                            fontSize: 12,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                    SizedBox(height: 4.h),
                                                    Text(
                                                      'scanToShowMore'.tr,
                                                      style: TextStyle(
                                                        color:
                                                            Color(0xff999999),
                                                        fontSize: 12.w,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              QrImageView(
                                                padding: EdgeInsets.zero,
                                                data:
                                                    'https://app.bosshome.cn/qrcode/?code=${user.userModel.value!.referralCode}',
                                                version: QrVersions.auto,
                                                size: 48.w,
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  )),
                              SizedBox(height: 64.h),
                              Container(
                                padding: EdgeInsets.symmetric(horizontal: 56.w),
                                child: AuthButton(
                                    text: 'saveToAlbum'.tr,
                                    onPressed: () {
                                      savePoster();
                                      Get.back();
                                    }),
                              )
                            ],
                          ),
                        ),
                      );
                    },
                    behavior: HitTestBehavior.translucent,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          'assets/images/icons/share.png',
                          width: 16,
                        ),
                        SizedBox(width: 4),
                        Text('forward'.tr,
                            style: TextStyle(
                                fontSize: 12, color: Color(0xff333333))),
                      ],
                    ),
                  ),
                ),
                Text(
                  '｜',
                  style: TextStyle(color: Color(0xffDFDFDF)),
                ),
                Expanded(
                  child: GestureDetector(
                    onTap: news.like,
                    behavior: HitTestBehavior.translucent,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          news.newsModel.value!.approveStatus == 0
                              ? 'assets/images/icons/like_cancel.png'
                              : 'assets/images/icons/like.png',
                          width: 16,
                        ),
                        Text(
                          'like'.tr,
                          style: TextStyle(
                            fontSize: 12,
                            color: Color(0xff333333),
                          ),
                        ),
                        Text(
                          news.newsModel.value!.approveNum.toString(),
                          style: TextStyle(
                            fontSize: 12,
                            color: Color(0xff333333),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
