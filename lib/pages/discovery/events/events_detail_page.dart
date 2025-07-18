import 'events_logic.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:video_player/video_player.dart';
import 'package:chewie/chewie.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class EventsDetailPage extends StatelessWidget {
  final events = Get.find<EventsLogic>();

  EventsDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('event'.tr),
      ),
      body: Container(
        decoration: BoxDecoration(
          color: Color(0xffffffff),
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
            SizedBox(height: 4.h),
            Container(
              padding: EdgeInsets.symmetric(vertical: 12.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    events.partnerModel.value!.desc,
                    style: TextStyle(
                      fontSize: 17.w,
                      color: Color(0xff1E242E),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    'publishedAt'
                        .trArgs([events.partnerModel.value!.updatedAt]),
                    style: TextStyle(
                      color: Color(0xff999999),
                    ),
                  ),
                ],
              ),
            ),
            HtmlWidget(events.partnerModel.value?.content ?? ''),
            Content(),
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
  final events = Get.put(EventsLogic());

  late VideoPlayerController videoPlayerController;
  late ChewieController chewieController;
  final isVideoInitialized = false.obs;

  void initializeVideoPlayer() {
    final String videoUrl = events.partnerModel.value?.video ?? '';
    videoPlayerController =
        VideoPlayerController.networkUrl(Uri.parse(videoUrl));
    videoPlayerController.initialize().then((_) {
      chewieController = ChewieController(
        videoPlayerController: videoPlayerController,
        showControls: true,
        materialProgressColors: ChewieProgressColors(
          playedColor: Colors.white, // 已播放部分的颜色
          handleColor: Colors.white, // 拖动条手柄的颜色
          bufferedColor: Colors.grey, // 缓冲部分的颜色
          backgroundColor: Colors.grey.shade800, // 背景颜色
        ),
        // 隐藏右上角的三个点
        showOptions: false, // 关键参数
      );
      isVideoInitialized.value = true; // 设置为true表示初始化完成
    }).catchError((error) {
      print('Failed to initialize video player: $error');
    });
  }

  @override
  void initState() {
    super.initState();
    initializeVideoPlayer();
  }

  @override
  void dispose() {
    videoPlayerController.dispose();
    chewieController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => AspectRatio(
        aspectRatio: 16 / 9,
        child: isVideoInitialized.value
            ? Chewie(controller: chewieController)
            : const Center(child: CircularProgressIndicator()),
      ),
    );
  }
}
