import 'package:flutter/material.dart';
import 'package:boss_im/api/settings.dart';
import 'package:boss_im/api/common.dart';
import 'package:boss_im/pages/boss/boss_logic.dart';
import 'package:get/get.dart';

class LanguagePage extends StatelessWidget {
  const LanguagePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('语言'), // 使用S.of(context)来获取本地化的字符串
      ),
      body: const Content(),
    );
  }
}

class Content extends StatefulWidget {
  const Content({super.key});

  @override
  State<Content> createState() => _ContentState();
}

class _ContentState extends State<Content> {
  String? languageValue;

  List<Item>? data;
  final user = Get.find<BossLogic>();

  void getList() async {
    try {
      final List<dynamic> response = await getLanguageList();
      setState(() {
        data = response.map((item) => Item.fromJson(item)).toList();
      });
    } catch (e) {
      print(e);
    }
  }

  void update() async {
    try {
      await updateLanguage({"lang_uuid": languageValue});
      final info = await getUserInfo();
      // user.getInfo();
      Navigator.pop(context);
    } catch (e) {
      print(e);
    }
  }

  @override
  void initState() {
    super.initState();
    // getList();
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        itemCount: data?.length ?? 0,
        itemBuilder: (BuildContext context, int index) {
          final item = data![index];
          return GestureDetector(
            onTap: () {
              setState(() {
                languageValue = item.uuid;
                update();
              });
            },
            child: Container(
              margin: const EdgeInsets.only(bottom: 12),
              decoration: BoxDecoration(
                color: languageValue == item.uuid
                    ? const Color(0xffe6def6)
                    : const Color(0xffffffff),
                borderRadius: const BorderRadius.all(Radius.circular(8)),
              ),
              child: ListTile(
                selected: languageValue == item.uuid,
                selectedTileColor: Colors.transparent, // 使选中时没有默认背景色
                title: Text(
                  item.title,
                  style: TextStyle(
                    color: languageValue == item.uuid
                        ? const Color(0xff63519f)
                        : const Color(0xff333333),
                  ),
                ),
                trailing: languageValue == item.uuid
                    ? const Icon(Icons.check, color: Color(0xff63519f))
                    : Container(width: 24),
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.all(Radius.circular(8)),
                ),
              ),
            ),
          );
        });
  }
}

class Item {
  final String uuid;
  final String family;
  final String title;
  final String ios;
  final String android;

  Item({
    required this.uuid,
    required this.family,
    required this.title,
    required this.ios,
    required this.android,
  });

  factory Item.fromJson(Map<String, dynamic> json) {
    return Item(
      uuid: json['uuid'],
      family: json['family'],
      title: json['title'],
      ios: json['ios'],
      android: json['android'],
    );
  }
}
