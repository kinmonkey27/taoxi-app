import 'package:get/get.dart';
import 'dart:io';
import 'package:boss_im/api/common.dart';
import 'package:boss_im/widget/toast.dart';
import 'package:boss_im/models/version.dart';
import 'package:dio/dio.dart';
import 'package:open_filex/open_filex.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';

class DownloadLogic extends GetxController {
  final versionModel = Rx<VersionModel?>(null); //版本
  var versionNow = ''.obs;
  var isDownloading = false.obs;
  var downloadProgress = 0.0.obs;
  CancelToken? _cancelToken; // 用于取消下载的 Token

  @override
  void onInit() {
    // versionDialog();
    super.onInit();
  }

  ///版本更新
  Future<void> getPackageInfo() async {
    final PackageInfo packageInfo = await PackageInfo.fromPlatform();
    versionNow.value = packageInfo.version;
    final data = await getInit();
    versionModel.value = VersionModel.fromJson(data['version']);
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
      final fileName = '淘喜_v${versionModel.value!.version}.apk'; // 提取 URL 中的文件名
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
