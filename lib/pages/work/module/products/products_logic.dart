import 'package:boss_im/api/BT.dart';
import 'package:boss_im/components/toast.dart';
import 'package:boss_im/getX/user_logic.dart';
import 'package:boss_im/models/products.dart';
import 'package:get/get.dart';

class ProductsLogic extends GetxController {
  final user = Get.find<UserLogic>();
  var data = <ProductsModel>[].obs;
  var authData = <ProductsAuthModel>[].obs;
  var page = 1;
  var size = 10;
  var type = ''.obs;
  var infoPage = 1.obs;
  var infoSize = 5.obs;
  var uuid = 0.obs;
  var unlocked = ''.obs;
  var notUnlocked = ''.obs;
  var infoData = <GiveModel>[].obs;
  final productsAuthModel = Rx<ValueAddOrderModel?>(null);
  final productsAuthDetailModel = Rx<ProductsAuthDetailModel?>(null);
  final productsModel = Rx<ProductsModel?>(null);

  @override
  void onInit() {
    super.onInit();
    getList();
    getData();
  }

  Future<void> getList({bool isRefresh = false}) async {
    if (isRefresh) page = 1;
    try {
      final List<dynamic> response =
          await getProductsList({'page': page, 'size': size});
      print(response);
      final List<ProductsModel> newData =
          response.map((item) => ProductsModel.fromJson(item)).toList();
      // if (isRefresh) {
      //   data.value = newData;
      // } else {
      //   data.addAll(newData);
      // }
      if (isRefresh) {
        data.assignAll(newData);
      } else {
        data.assignAll([...data, ...newData]);
      }
      page++;
    } catch (e) {
      print(e);
    }
  }

  Future<void> getData({bool isRefresh = false}) async {
    if (isRefresh) page = 1;
    try {
      var response = await getProductsAuthList({
        'page': page,
        'size': size,
        'is_finish': type.value,
      });
      final List<dynamic> list = response['list'];
      unlocked.value = response['total_add_num'] ?? '0';
      notUnlocked.value = response['total_remaining_num'] ?? '0';
      final List<ProductsAuthModel> newData =
          list.map((item) => ProductsAuthModel.fromJson(item)).toList();
      if (isRefresh) {
        authData.value = newData;
      } else {
        authData.addAll(newData);
      }
      page++;
    } catch (e) {
      print(e);
    }
  }

  Future<void> getDetail() async {
    try {
      final data = await getProductsInfo({'uuid': uuid.value});
      productsModel.value = ProductsModel.fromJson(data);
      print(data);
    } catch (e) {
      print(e);
    }
  }

  Future<void> createProduct(String password) async {
    await createProducts({
      'uuid': uuid.value,
      'org_uuid': user.userModel.value!.orgUuid,
      'secure_password': password,
      'use_value': double.parse(productsModel.value!.freezeNum),
      'currency': 'CNY',
      'use_currency': 0,
      'pay_type': 'ali',
    });
    user.index.value = 1;
    ToastTitle.showToast('purchaseSuccess'.tr);
    await refreshData();
    await refreshAuthData();
    Get.back();
  }

  Future<void> getInfo() async {
    try {
      final data =
          await getProductsAuthInfo({'value_add_order_uuid': uuid.value});
      productsAuthDetailModel.value = ProductsAuthDetailModel.fromJson(data);
    } catch (e) {
      print(e);
    }
  }

  Future<void> getInfoData() async {
    print(uuid.value);

    try {
      final List<dynamic> data = await getGiveList({
        'page': infoPage.value,
        'size': infoSize.value,
        'value_add_order_uuid': uuid.value,
      });
      print(data);
      infoData.value = data.map((item) => GiveModel.fromJson(item)).toList();
    } catch (e) {
      print(e);
    }
  }

  refreshData() {
    getList(isRefresh: true);
  }

  refreshAuthData() {
    getData(isRefresh: true);
  }
}
