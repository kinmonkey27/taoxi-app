import 'package:boss_im/api/tribe.dart';
import 'package:boss_im/components/list.dart';
import 'package:boss_im/models/tribe.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class TribeLogic extends GetxController {
  late final BaseListLogic<TribeModel> baseLogic;
  late final BaseListLogic<CommentModel> commentLogic;
  var type = 0.obs;
  int page = 1;
  int size = 10;
  var loading = false.obs;
  var desc = ''.obs;
  var images = <String>[].obs;
  var sticky = 0.obs;
  var price = 0.obs;
  var stickyPrice = 0.obs;
  var uuid = 0.obs;
  var descComment = TextEditingController().obs;

  @override
  void onInit() {
    baseLogic = BaseListLogic<TribeModel>(fetchData: getList);
    commentLogic = BaseListLogic<CommentModel>(fetchData: getCommentList);
    baseLogic.onRefresh();
    super.onInit();
  }

  Future<List<TribeModel>> getList(int page, int size) async {
    final Map<String, dynamic> params = {
      'page': page,
      'size': size,
      'is_self': type.value,
    };
    final List<dynamic> response = await getTribeData(params);
    return response.map((item) => TribeModel.fromJson(item)).toList();
  }

  Future<void> like(id) async {
    try {
      await likeTribe({'tribeUuid': id});
    } catch (e) {
      print('Error in like function: $e');
    }
  }

  Future<void> getPrice() async {
    try {
      final data = await getTribePrice();
      price.value = data['price'];
      stickyPrice.value = data['top_price'];
    } catch (e) {
      print('Error in like function: $e');
    }
  }

  Future<void> create() async {
    try {
      await createTribe({
        'desc': desc.value,
        'images': images.join(','),
        'is_top': sticky.value,
      });
      baseLogic.onRefresh();
      Get.back();
      images.value = [];
    } catch (e) {
      print(e);
    }
  }

  Future<void> del() async {
    try {
      await delTribe({'tribeUuid': uuid.value});
      final list = baseLogic.list;
      list.value = list.where((tribe) => tribe.uuid != uuid.value).toList();
      Get.back();
    } catch (e) {
      print('Error in like function: $e');
    }
  }

  Future<List<CommentModel>> getCommentList(int page, int size) async {
    final Map<String, dynamic> params = {
      'page': page,
      'size': size,
      'tribeUuid': uuid.value,
    };
    final List<dynamic> response = await getReplyData(params);
    return response.map((item) => CommentModel.fromJson(item)).toList();
  }

  Future<void> createComment(id) async {
    if (descComment.value.text == '') return;
    try {
      await replyTribe({
        'desc': descComment.value.text,
        'tribeUuid': id,
      });
      Get.focusScope!.unfocus();
      descComment.value.clear();
      commentLogic.onRefresh();
    } catch (e) {
      print(e);
    }
  }

  Future<void> delComment() async {
    try {
      await delReply({'callUuid': uuid.value});
      final list = commentLogic.list;
      list.value = list.where((item) => item.uuid != uuid.value).toList();
    } catch (e) {
      print('Error in like function: $e');
    }
  }
}
