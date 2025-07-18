import 'materials_logic.dart';
import 'package:boss_im/utils/public.dart';
import 'package:flutter/material.dart';
import 'package:boss_im/components/null_page.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:photo_view/photo_view.dart';
import 'package:photo_view/photo_view_gallery.dart';
import 'package:video_player/video_player.dart';

class MaterialsPage extends StatefulWidget {
  const MaterialsPage({super.key});

  @override
  MaterialsPageState createState() => MaterialsPageState();
}

class MaterialsPageState extends State<MaterialsPage> {
  final materials = Get.find<MaterialsLogic>();

  void showMediaViewer(
      BuildContext context, int initialIndex, List<String> mediaUrls) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => MediaViewerPage(
          initialIndex: initialIndex,
          mediaUrls: mediaUrls,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('materials'.tr),
      ),
      body: EasyRefresh(
        onRefresh: materials.refreshData,
        onLoad: materials.getList,
        footer: const ClassicFooter(position: IndicatorPosition.locator),
        child: Obx(
          () => Stack(
            children: [
              if (materials.list.isEmpty) const NullPage(),
              Obx(
                () => ListView.separated(
                  padding:
                      EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
                  itemCount: materials.list.length,
                  separatorBuilder: (context, index) => SizedBox(height: 10.h),
                  itemBuilder: (BuildContext context, int index) {
                    final item = materials.list[index];
                    return Container(
                      decoration: BoxDecoration(
                        color: Color(0xffffffff),
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                      padding: EdgeInsets.symmetric(
                          horizontal: 10.w, vertical: 12.h),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(16.w),
                                child: Image.asset('assets/images/logo.png',
                                    width: 32.w),
                              ),
                              SizedBox(width: 4.w),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'bossChina'.tr,
                                    style: TextStyle(
                                      fontSize: 14.w,
                                      color: Color(0xff333333),
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  Text(
                                    item.createdAt,
                                    style: TextStyle(
                                        fontSize: 12.w,
                                        color: Color(0xff999999)),
                                  ),
                                ],
                              )
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(height: 8.h),
                              Text(
                                item.content,
                                style: TextStyle(fontSize: 14.w),
                              ),
                              if (item.video.isNotEmpty)
                                GridView.count(
                                  padding: EdgeInsets.symmetric(vertical: 8.h),
                                  crossAxisCount: 3,
                                  crossAxisSpacing: 8,
                                  mainAxisSpacing: 8,
                                  shrinkWrap: true,
                                  physics: const NeverScrollableScrollPhysics(),
                                  children: item.video.map((i) {
                                    final index = item.video.indexOf(i);
                                    bool isVideo = i.endsWith('.mp4');
                                    return GestureDetector(
                                      onTap: () => showMediaViewer(
                                          context, index, item.video),
                                      child: ClipRRect(
                                        borderRadius:
                                            BorderRadius.circular(6.r),
                                        child: isVideo
                                            ? Container(
                                                width: 150.w,
                                                height: 150.h,
                                                color: Color(0xff000000),
                                                child: Icon(
                                                  Icons.play_arrow,
                                                  color: Color(0xffffffff),
                                                ),
                                              )
                                            : Image.network(
                                                i,
                                                width: 150.w,
                                                height: 150.h,
                                                fit: BoxFit.cover,
                                              ),
                                      ),
                                    );
                                  }).toList(),
                                ),
                              GestureDetector(
                                onTap: () async {
                                  await copy(item.content);
                                  if (item.video.isNotEmpty) {
                                    await materials.downloadFiles(item.video);
                                  }
                                },
                                child: Container(
                                  height: 36.h,
                                  margin: EdgeInsets.only(top: 8.h),
                                  decoration: BoxDecoration(
                                    color: Color(0xffF3F3F3),
                                    borderRadius: BorderRadius.circular(18.w),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      const Icon(
                                        Icons.content_copy,
                                        size: 12,
                                        color: Color(0xff1E242E),
                                      ),
                                      SizedBox(width: 4.w),
                                      Text(
                                        'copyTextAndSave'.tr,
                                        style: TextStyle(
                                            color: Color(0xff1E242E),
                                            fontSize: 12),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
              if (materials.loading.value)
                const Center(child: CircularProgressIndicator())
            ],
          ),
        ),
      ),
    );
  }
}

class MediaViewerPage extends StatefulWidget {
  final int initialIndex;
  final List<String> mediaUrls;

  const MediaViewerPage({
    Key? key,
    required this.initialIndex,
    required this.mediaUrls,
  }) : super(key: key);

  @override
  _MediaViewerPageState createState() => _MediaViewerPageState();
}

class _MediaViewerPageState extends State<MediaViewerPage> {
  late PageController _pageController;
  late List<String> mediaUrls;
  Map<int, VideoPlayerController?> _videoControllers = {};
  int? _currentPage; // 跟踪当前显示的页面索引

  @override
  void initState() {
    super.initState();
    mediaUrls = widget.mediaUrls;
    _pageController = PageController(initialPage: widget.initialIndex);
    _currentPage = widget.initialIndex;

    // 如果初始页面是视频，尝试初始化它
    if (mediaUrls[widget.initialIndex].endsWith('.mp4')) {
      WidgetsBinding.instance
          .addPostFrameCallback((_) => _initializeVideo(widget.initialIndex));
    }
  }

  @override
  void dispose() {
    for (var controller in _videoControllers.values) {
      controller?.pause(); // 暂停视频
      controller?.dispose(); // 释放资源
    }
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff000000),
      body: GestureDetector(
        onTap: () => Navigator.pop(context),
        child: PageView.builder(
          controller: _pageController,
          itemCount: mediaUrls.length,
          onPageChanged: onPageChanged,
          itemBuilder: (context, index) {
            final url = mediaUrls[index];
            if (url.endsWith('.mp4')) {
              if (_videoControllers[index]?.value.isInitialized == true) {
                return SafeArea(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Expanded(
                        child: Center(
                          child: AspectRatio(
                            aspectRatio:
                                _videoControllers[index]!.value.aspectRatio,
                            child: VideoPlayer(_videoControllers[index]!),
                          ),
                        ),
                      ),
                      IconButton(
                        icon: Icon(
                          _videoControllers[index]!.value.isPlaying
                              ? Icons.pause
                              : Icons.play_arrow,
                          color: Color(0xffffffff),
                        ),
                        onPressed: () {
                          setState(() {
                            if (_videoControllers[index]!.value.isPlaying) {
                              _videoControllers[index]!.pause();
                            } else {
                              if (_videoControllers[index]!.value.position >=
                                  _videoControllers[index]!.value.duration) {
                                _videoControllers[index]!.seekTo(Duration.zero);
                              }
                              _videoControllers[index]!.play();
                            }
                          });
                        },
                      ),
                      VideoProgressIndicator(
                        _videoControllers[index]!,
                        allowScrubbing: true,
                        padding: EdgeInsets.symmetric(vertical: 8.0),
                        colors: VideoProgressColors(
                          playedColor: Colors.white,
                          bufferedColor: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                );
              } else {
                return Center(child: CircularProgressIndicator());
              }
            } else {
              return InteractiveViewer(
                child: Image.network(url, fit: BoxFit.contain),
              );
            }
          },
        ),
      ),
    );
  }

  void onPageChanged(int index) async {
    for (final entry in _videoControllers.entries) {
      if (entry.key != index &&
          entry.value != null &&
          entry.value!.value.isPlaying) {
        await entry.value!.pause();
      }
    }

    // 更新当前页面索引
    setState(() {
      _currentPage = index;
    });

    // 如果当前页面是视频，则检查是否需要初始化或仅播放
    if (mediaUrls[index].endsWith('.mp4')) {
      if (_videoControllers[index]?.value.isInitialized ?? false) {
        // 若已初始化，直接播放
        await _videoControllers[index]?.play();
      } else {
        // 否则初始化
        await _initializeVideo(index);
      }
    }
  }

  Future<void> _initializeVideo(int index) async {
    if (_videoControllers[index]?.value.isInitialized == true) return;

    final videoUrl = mediaUrls[index];
    final controller = VideoPlayerController.networkUrl(Uri.parse(videoUrl));
    // 添加监听器以检测视频何时结束
    controller.addListener(() {
      final bool isPlaying = controller.value.isPlaying;
      final Duration position = controller.value.position;
      final Duration duration = controller.value.duration;

      if (position >= duration && !isPlaying) {
        // 如果视频播放完毕
        setState(() {}); // 更新界面以反映新的状态
      }
    });
    _videoControllers[index] = controller;

    await controller.initialize().then((_) {
      if (_currentPage == index) {
        setState(() {});
        controller.play();
      }
    }).catchError((error) {
      print("Error initializing video: $error");
    });
  }
}

class ImageViewerWidget extends StatelessWidget {
  final String imageUrl;
  final List<String> galleryItems;
  final int index;

  const ImageViewerWidget(
      {Key? key,
      required this.imageUrl,
      required this.galleryItems,
      required this.index})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return PhotoViewGallery.builder(
      scrollPhysics: const BouncingScrollPhysics(),
      builder: (BuildContext context, int index) {
        return PhotoViewGalleryPageOptions(
          imageProvider: NetworkImage(galleryItems[index]),
          initialScale: PhotoViewComputedScale.contained,
          heroAttributes: PhotoViewHeroAttributes(tag: galleryItems[index]),
        );
      },
      itemCount: galleryItems.length,
      loadingBuilder: (context, event) => Center(
        child: CircularProgressIndicator(),
      ),
      backgroundDecoration:
          const BoxDecoration(color: Colors.transparent), // 设置为透明
      pageController: PageController(initialPage: index),
    );
  }
}

class VideoPlayerWidget extends StatefulWidget {
  final String videoUrl;

  const VideoPlayerWidget({Key? key, required this.videoUrl}) : super(key: key);

  @override
  _VideoPlayerWidgetState createState() => _VideoPlayerWidgetState();
}

class _VideoPlayerWidgetState extends State<VideoPlayerWidget> {
  late VideoPlayerController _controller;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.networkUrl(Uri.parse(widget.videoUrl))
      ..initialize().then((_) {
        if (mounted) {
          setState(() {
            _controller.play();
          });
        }
      });
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: _controller.value.isInitialized
          ? AspectRatio(
              aspectRatio: _controller.value.aspectRatio,
              child: VideoPlayer(_controller),
            )
          : CircularProgressIndicator(),
    );
  }

  @override
  void dispose() {
    super.dispose();
    _controller.dispose();
  }
}
