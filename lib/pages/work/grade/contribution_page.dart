import 'package:boss_im/api/commission.dart';
import 'package:boss_im/components/null_page.dart';
import 'package:boss_im/getX/user_logic.dart';
import 'package:boss_im/models/contribute.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ContributionPage extends StatelessWidget {
  final user = Get.find<UserLogic>();

  ContributionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('contributionDetail'.tr),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Container(
              height: 100.h,
              margin: EdgeInsets.symmetric(horizontal: 16.h),
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  colors: [Color(0xff00A6FF), Color(0xff2D42FF)],
                ),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Obx(
                    () => Text(
                      user.infoModel.value?.contribute ?? '0',
                      style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.w600,
                          color: Color(0xffffffff)),
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    'currentContribution'.tr,
                    style: TextStyle(
                        fontWeight: FontWeight.w600, color: Color(0xffffffff)),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Content(),
            ),
          ],
        ),
      ),
    );
  }
}

class Content extends StatefulWidget {
  const Content({super.key});

  @override
  State<Content> createState() => _ContentState();
}

class _ContentState extends State<Content> {
  List<ContributeModel> data = [];
  int page = 1;
  int size = 10;
  Future<void> getList({bool isRefresh = false}) async {
    try {
      if (isRefresh) page = 1;
      final List<dynamic> response = await getContributeList({
        'page': page,
        'size': size,
      });
      final List<ContributeModel> newData =
          response.map((item) => ContributeModel.fromJson(item)).toList();
      setState(() {
        if (isRefresh) {
          data = newData;
        } else {
          data.addAll(newData);
        }
        page++;
      });
    } catch (e) {
      print(e);
    }
  }

  Future<void> onRefresh() async {
    await getList(isRefresh: true);
  }

  @override
  void initState() {
    super.initState();
    getList();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.h),
      margin: EdgeInsets.all(16.h),
      decoration: BoxDecoration(
        color: Color(0xffffffff),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Text(
                'contributionDetail'.tr,
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
              Spacer(),
              GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                },
                child: Text(
                  'howToImproveContribution'.tr,
                  style: TextStyle(fontSize: 12, color: Color(0xff205DFF)),
                ),
              ),
              Icon(
                Icons.help_outline_outlined,
                size: 14,
                color: Color(0xff4972F9),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          Divider(thickness: .5, height: 0, color: Color(0xffdfdfdf)),
          Expanded(
            child: EasyRefresh(
              onRefresh: onRefresh,
              onLoad: getList,
              footer: ClassicFooter(position: IndicatorPosition.locator),
              child: data.isEmpty
                  ? const NullPage()
                  : ListView.separated(
                      shrinkWrap: true,
                      itemCount: data.length,
                      separatorBuilder: (context, index) => Divider(
                        thickness: .5,
                        height: 0,
                        color: Color(0xffdfdfdf),
                      ),
                      itemBuilder: (BuildContext context, int index) {
                        final item = data[index];
                        return Container(
                          padding: EdgeInsets.symmetric(vertical: 12.h),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Text(
                                    'todayStats'.tr,
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                      color: Color(0xff333333),
                                    ),
                                  ),
                                  Spacer(),
                                  Text(
                                    item.total,
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                      color: Color(0xff333333),
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 4.h),
                              Text(
                                item.date,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Color(0xff999999),
                                ),
                              ),
                              SizedBox(height: 8.h),
                              Container(
                                padding: EdgeInsets.all(8.h),
                                decoration: BoxDecoration(
                                  color: Color(0xfff7f7f7),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Column(
                                  children: [
                                    buildRow(
                                      'communityEffectiveInviter'.tr,
                                      '+${item.invite}',
                                      TextStyle(color: Color(0xff21D111)),
                                    ),
                                    SizedBox(height: 4.h),
                                    buildRow(
                                      'frozenBtb'.tr,
                                      '+${item.pledge}',
                                      TextStyle(color: Color(0xff21D111)),
                                    ),
                                    SizedBox(height: 4.h),
                                    buildRow(
                                      'consumeBtb'.tr,
                                      '-${item.pay}',
                                      TextStyle(color: Color(0xffFF2323)),
                                    ),
                                  ],
                                ),
                              )
                            ],
                          ),
                        );
                      },
                    ),
            ),
          )
        ],
      ),
    );
  }

  Widget buildRow(String label, String value, TextStyle? textStyle) {
    return Row(
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Color(0xff9e9e9e),
          ),
        ),
        Spacer(),
        Text(value, style: textStyle),
      ],
    );
  }
}
