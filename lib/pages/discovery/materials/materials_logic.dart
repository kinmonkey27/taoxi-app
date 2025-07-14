import 'package:boss_im/api/partner.dart';
import 'package:boss_im/components/toast.dart';
import 'package:boss_im/models/partner.dart';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';
import 'package:dio/dio.dart';
import 'dart:io';
import 'package:image_gallery_saver_plus/image_gallery_saver_plus.dart';

class MaterialsLogic extends GetxController {
  var list = <PartnerMaterialModel>[].obs;
  int page = 1;
  int size = 10;
  var loading = false.obs;
  var downloadProgress = 0.0.obs; // 初始化进度为 0%
  @override
  void onInit() {
    super.onInit();
    getList();
  }

  Future<void> getList({bool isRefresh = false}) async {
    if (isRefresh) page = 1;
    try {
      final Map<String, dynamic> params = {
        'page': page,
        'size': size,
      };
      final List<dynamic> response = await getMaterialList(params);

      final List<PartnerMaterialModel> newData =
          response.map((item) => PartnerMaterialModel.fromJson(item)).toList();
      if (isRefresh) {
        list.value = newData;
      } else {
        list.addAll(newData);
      }
      page++;
    } catch (e) {
      print("Error loading data: $e");
    }
  }

  refreshData() {
    getList(isRefresh: true);
  }

  Future<void> downloadFiles(List<String> urls) async {
    loading.value = true;
    try {
      // 遍历所有 URL 并下载文件
      for (var url in urls) {
        String fileName = url.split('/').last;
        print("开始下载 $fileName");

        // 创建一个临时文件路径
        final tempDir = await getTemporaryDirectory();
        String tempPath = "${tempDir.path}/$fileName";

        // 下载文件到临时目录
        await Dio().download(
          url,
          tempPath,
          onReceiveProgress: (received, total) {
            if (total != -1) {
              print(
                  "下载 $fileName: ${(received / total * 100).toStringAsFixed(0)}%");
            }
          },
        );

        // 判断文件类型并保存到相册
        bool isVideo = fileName.toLowerCase().endsWith('.mp4');
        if (isVideo) {
          // 保存视频文件
          await ImageGallerySaverPlus.saveFile(tempPath, name: fileName);
        } else {
          // 保存图片文件
          final fileBytes = File(tempPath).readAsBytesSync();
          await ImageGallerySaverPlus.saveImage(fileBytes, name: fileName);
        }
      }
      ToastTitle.showToast('已保存到相册');
    } catch (e) {
      // 捕获错误并提示
      print("下载过程中出错: $e");
      ToastTitle.showToast('下载失败，请重试');
    } finally {
      loading.value = false;
    }
  }

  Future<void> downloadFile(String url) async {
    try {
      // 提取文件名
      String fileName = url.split('/').last;
      print("开始下载 $fileName");

      // 创建一个临时文件路径
      final tempDir = await getTemporaryDirectory();
      String tempPath = "${tempDir.path}/$fileName";

      // 下载文件到临时目录
      await Dio().download(
        url,
        tempPath,
        onReceiveProgress: (received, total) {
          if (total != -1) {
            double progress = received / total * 100; // 计算进度百分比
            print("下载 $fileName: ${progress.toStringAsFixed(0)}%");
            downloadProgress.value = progress; // 更新下载进度
          }
        },
      );

      // 判断文件类型并保存到相册
      bool isVideo = fileName.toLowerCase().endsWith('.mp4');
      if (isVideo) {
        // 保存视频文件
        await ImageGallerySaverPlus.saveFile(tempPath, name: fileName);
      } else {
        // 保存图片文件
        final fileBytes = File(tempPath).readAsBytesSync();
        await ImageGallerySaverPlus.saveImage(fileBytes, name: fileName);
      }

      // 提示用户下载成功
      ToastTitle.showToast('已保存到相册');
    } catch (e) {
      // 捕获错误并提示
      print("下载过程中出错: $e");
      ToastTitle.showToast('下载失败，请重试');
    } finally {
      loading.value = false; // 结束加载
    }
  }
}
