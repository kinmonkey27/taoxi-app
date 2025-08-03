import 'package:get/get.dart';
import 'package:sp_util/sp_util.dart';
import 'package:url_launcher/url_launcher.dart';
import 'dart:io';
import 'package:boss_im/api/helper.dart';
import 'package:boss_im/components/button.dart';
import 'package:boss_im/components/toast.dart';
import 'package:boss_im/models/version.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:open_filex/open_filex.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DownloadLogic extends GetxController {
  final versionModel = Rx<VersionModel?>(null); //版本
  var version = ''.obs;
  var isDownloading = false.obs;
  var downloadProgress = 0.0.obs;
  CancelToken? _cancelToken; // 用于取消下载的 Token

  @override
  void onInit() {
    var loginState = SpUtil.getBool('loginState');
    if (loginState == true) {
      getVersion();
    }
    super.onInit();
  }

  ///版本更新
  Future<void> getPackageInfo() async {
    final PackageInfo packageInfo = await PackageInfo.fromPlatform();
    version.value = packageInfo.version;
    final data = await getNewVersion();
    versionModel.value = VersionModel.fromJson(data);
  }

  Future<void> getVersion() async {
    await getPackageInfo();
    if (versionModel.value!.version != version.value) {
      await Get.dialog(
        AlertDialog(
          insetPadding: EdgeInsets.symmetric(horizontal: 20.w),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.r),
          ),
          backgroundColor: Colors.transparent,
          content: Obx(
            () => Stack(
              children: [
                AspectRatio(
                  aspectRatio: 280 / 340,
                  child: Container(
                      decoration: BoxDecoration(
                        image: const DecorationImage(
                          image: AssetImage('assets/images/version_bg.png'),
                          fit: BoxFit.cover,
                        ),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      padding: EdgeInsets.symmetric(
                          horizontal: 24.w, vertical: 12.h),
                      margin: EdgeInsets.only(top: 36.h),
                      width: 280.w,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 22.h),
                          Text(
                            '发现新版本',
                            style: TextStyle(
                              color: Color(0xff333333),
                              fontSize: 18.w,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(height: 8.h),
                          Text(
                            'V${versionModel.value!.version}',
                            style: TextStyle(
                                color: Color(0xff999999), fontSize: 13.w),
                          ),
                          SizedBox(height: 15.h),
                          Text(
                            '更新内容：',
                            style: TextStyle(
                              color: const Color(0xff333333),
                              fontSize: 14.w,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(height: 10.h),
                          Container(
                            decoration: BoxDecoration(
                              color: Color(0xffffffff),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(
                                  height: 80.h,
                                  child: ListView(
                                    children: [
                                      Text(
                                        versionModel.value?.content ?? '',
                                        style: TextStyle(
                                          color: Color(0xff333333),
                                          fontSize: 12.w,
                                          height: 1.5.h,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(height: 20.h),
                                isDownloading.value
                                    ? Column(
                                        children: [
                                          SizedBox(height: 40.h),
                                          Container(
                                            height: 2.h, // 设置进度条的高度
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(1.h),
                                            ),
                                            child: LinearProgressIndicator(
                                              value: downloadProgress
                                                  .value, // 绑定下载进度
                                              backgroundColor:
                                                  Color(0xfff5f5f5),
                                              color: Color(0xff1576FF), // 进度条颜色
                                            ),
                                          ),
                                          SizedBox(height: 6.h),
                                          Text(
                                            downloadProgress.value < 1
                                                ? '请勿退出，正在下载 ${(downloadProgress.value * 100).toStringAsFixed(0)}%'
                                                : '下载完成 100%', // 下载完成后显示“下载完毕”
                                            style: TextStyle(
                                                color: Color(0xff333333),
                                                fontSize: 12),
                                          ),
                                        ],
                                      )
                                    : Column(
                                        children: [
                                          Row(
                                            children: [
                                              if (versionModel.value!.isForce ==
                                                  0)
                                                Expanded(
                                                  child: GestureDetector(
                                                    onTap: () {
                                                      Get.back();
                                                      if (isDownloading.value ==
                                                          true) {
                                                        cancelDownload();
                                                      }
                                                    },
                                                    behavior: HitTestBehavior
                                                        .translucent,
                                                    child: Container(
                                                      decoration: BoxDecoration(
                                                        color:
                                                            Color(0x101E242E),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8.r),
                                                      ),
                                                      height: 38.h,
                                                      alignment:
                                                          Alignment.center,
                                                      child: Text(
                                                        '以后再说',
                                                        style: TextStyle(
                                                          color:
                                                              Color(0xff999999),
                                                          fontSize: 14.w,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              if (versionModel.value!.isForce ==
                                                  0)
                                                SizedBox(width: 16.w),
                                              Expanded(
                                                child: AuthButton(
                                                  height: 38.h,
                                                  fontSize: 14.w,
                                                  text: '立即更新',
                                                  onPressed: () async {
                                                    if (Platform.isAndroid) {
                                                      await startDownload(
                                                          versionModel
                                                              .value!.url);
                                                    } else if (Platform.isIOS) {
                                                      await launchUrl(Uri.parse(
                                                          'https://itunes.apple.com/us/app/apple-store/id6739243009'));
                                                    }
                                                  },
                                                ),
                                              ),
                                            ],
                                          ),
                                          SizedBox(height: 12.w),
                                          GestureDetector(
                                            onTap: () async {
                                              await launchUrl(Uri.parse(
                                                  'https://app.bosshome.cn/'));
                                            },
                                            child: Text(
                                              '若更新失败，前往官网下载安装 >',
                                              style: TextStyle(
                                                  color: Color(0xff3c7df8)),
                                            ),
                                          )
                                        ],
                                      )
                              ],
                            ),
                          ),
                        ],
                      )),
                ),
                Positioned(
                  top: 0,
                  right: 12.w,
                  child: Image.asset('assets/images/version_update.png',
                      width: 116.w),
                )
              ],
            ),
          ),
        ),
        barrierDismissible: false, // 禁止点击外部关闭
      );
    } else {
      print("当前已是最新版本");
    }
  }

  ///安装包下载
  Future<void> startDownload(String url) async {
    var status = await Permission.manageExternalStorage.request();
    if (status.isGranted) {
      final savedDir = await getDownloadPath();
      try {
        downloadFile(url, savedDir);
      } on SocketException catch (_) {
        ToastTitle.showToast('网络连接异常，请检查网络后重试');
      } on FileSystemException catch (_) {
        ToastTitle.showToast('文件写入失败，请检查存储空间');
      } catch (e) {
        print('下载失败: $e');
      }
    } else {
      ToastTitle.showToast('缺少必要的存储权限');
    }
  }

  Future<String> getDownloadPath() async {
    try {
      final Directory directory =
          (await getExternalStorageDirectory()) ?? // 尝试获取外部存储
              await getApplicationDocumentsDirectory(); // 失败则使用文档目录
      // 创建子目录
      final downloadDir = Directory('${directory.path}/downloads');
      if (!await downloadDir.exists()) {
        await downloadDir.create(recursive: true);
      }
      return downloadDir.path;
    } catch (err) {
      // 最后回退到临时目录
      final tempDir = await getTemporaryDirectory();
      return tempDir.path;
    }
  }

  Future<void> downloadFile(String url, String savePath) async {
    final dio = Dio();

    try {
      isDownloading.value = true;
      _cancelToken = CancelToken();
      final fileName =
          'BOSS.喜信_v${versionModel.value!.version}.apk'; // 提取 URL 中的文件名
      final filePath = '$savePath/$fileName'; // 完整文件路径
      await dio.download(
        url,
        filePath,
        onReceiveProgress: (int received, int total) {
          if (total != -1) {
            downloadProgress.value = received / total;
          }
        },
        deleteOnError: true, // 如果下载失败，删除已下载的部分文件
      );
      // 确保下载完成后才安装
      if (!_cancelToken!.isCancelled) {
        downloadProgress.value = 1.0; // 设置进度为 100%
        await installApk(filePath);
      } else {
        print('下载已取消，跳过安装');
      }
      await Future.delayed(Duration(seconds: 1));
      isDownloading.value = false;
    } catch (e) {
      if (e is DioException && CancelToken.isCancel(e)) {
        print('下载已取消');
      } else {
        throw Exception('下载失败: $e');
      }
    }
  }

  /// 用户手动取消下载
  void cancelDownload() {
    if (_cancelToken != null && !_cancelToken!.isCancelled) {
      _cancelToken?.cancel('用户取消了下载'); // 取消下载并提供取消原因
      _cancelToken = null; // 清空 CancelToken
      ToastTitle.showToast('已取消下载');

      // 删除已下载的文件（如果存在）
      final fileName = 'BOSS.喜信_v${versionModel.value!.version}.apk';
      final filePath = '${getDownloadPath()}/$fileName'; // 替换为实际保存路径
      File file = File(filePath);
      if (file.existsSync()) {
        file.deleteSync(); // 删除文件
        print('已删除部分下载的文件');
      }
    }
    isDownloading.value = false; // 重置下载状态
  }

  Future<void> installApk(String filePath) async {
    if (Platform.isAndroid) {
      try {
        final file = File(filePath);
        if (!await file.exists()) {
          throw Exception('文件不存在');
        }
        final result = await OpenFilex.open(filePath);

        if (result.type != ResultType.done) {
          throw Exception('打开文件失败: ${result.message}');
        }
      } catch (e) {
        ToastTitle.showToast('启动安装页面失败，请稍后重试');
      }
    }
  }
}
