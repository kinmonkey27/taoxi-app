import 'dart:async';
import 'dart:io';
import 'package:boss_im/components/toast.dart';
import 'package:boss_im/routes/app_navigator.dart';
import 'package:dio/dio.dart';
import 'package:sp_util/sp_util.dart';

class AccessRequest {
  late Dio _dio;
  late Future<void> initFuture;

  // 防抖相关变量
  String? _lastToastMessage;
  DateTime? _lastToastTime;
  final Map<String, DateTime> _lastRequestMap = {};

  AccessRequest() {
    initFuture = initializeDio();
  }

  Future<void> initializeDio() async {
    // print("🚀 初始化 Dio 开始");
    try {
      _dio = Dio(BaseOptions(
        baseUrl: 'http://47.116.195.57:8000/api/',
        connectTimeout: const Duration(milliseconds: 5000),
        receiveTimeout: const Duration(milliseconds: 5000),
      ));

      _dio.interceptors.clear();
      _dio.interceptors.add(InterceptorsWrapper(
        onRequest: (options, handler) async {
          String? token = SpUtil.getString('token');
          // print("当前 token: $token");
          options.headers['Accept'] = 'application/json';
          if (token != null) {
            options.headers['Authorization'] = 'Bearer $token';
          } else {
            print('No access token found');
          }
          return handler.next(options);
        },
        onResponse: (response, handler) => handler.next(response),
        onError: (DioException e, handler) async {
          if (e.response?.data['message'] == '未登录') {
            SpUtil.remove('token');
            SpUtil.putBool('loginState', false);
            AppNavigator.startLogin();
          }
          return handler.next(e);
        },
      ));
    } catch (e, s) {
      print("初始化 Dio 失败：$e");
      print("堆栈：$s");
    }
  }

  bool _shouldShowToast(String message) {
    final now = DateTime.now();
    if (_lastToastMessage == message &&
        _lastToastTime != null &&
        now.difference(_lastToastTime!) < const Duration(seconds: 1)) {
      return false;
    }
    _lastToastMessage = message;
    _lastToastTime = now;
    return true;
  }

  bool _shouldSendRequest(String endpoint,
      {Duration cooldown = const Duration(milliseconds: 300)}) {
    final now = DateTime.now();
    if (_lastRequestMap.containsKey(endpoint)) {
      final lastTime = _lastRequestMap[endpoint]!;
      if (now.difference(lastTime) < cooldown) {
        return false;
      }
    }
    _lastRequestMap[endpoint] = now;
    return true;
  }

  Future<Response?> _handleRequest(Future<Response> request) async {
    try {
      return await request;
    } on DioException catch (e) {
      if (_shouldShowToast(e.response?.data['message'])) {
        ToastTitle.showToast(e.response!.data['message']);
        throw e.response!.data['message'];
      }
      return e.response;
    }
  }

  Future<Response?> _request(
      String endpoint, Future<Response> Function() requestCallback) async {
    await initFuture;

    if (!_shouldSendRequest(endpoint)) {
      print('接口 $endpoint 请求过于频繁，已拦截');
      return null;
    }

    return _handleRequest(requestCallback());
  }

  Future<Response?> get(String endpoint, {Map<String, dynamic>? data}) {
    return _request(endpoint, () => _dio.get(endpoint, queryParameters: data));
  }

  Future<Response?> post(String endpoint, {Map<String, dynamic>? data}) {
    return _request(endpoint, () => _dio.post(endpoint, data: data));
  }

  // Future<Response?> uploadImage(String endpoint, File imageFile) {
  //   return _request(endpoint, () async {
  //     var formData = FormData.fromMap({
  //       'image': await MultipartFile.fromFile(imageFile.path),
  //     });
  //     return _dio.post(endpoint, data: formData);
  //   });
  // }
  Future<Response?> uploadImage(String endpoint, File imageFile) async {
    try {
      var formData = FormData.fromMap({
        'image': await MultipartFile.fromFile(imageFile.path),
      });
      Future<Response> uploadRequest = _dio.post(endpoint, data: formData);
      return _handleRequest(uploadRequest);
    } on Exception {
      rethrow;
    }
  }
}
