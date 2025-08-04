import 'package:boss_im/api/BT.dart';
import 'package:boss_im/components/list.dart';
import 'package:boss_im/components/toast.dart';
import 'package:boss_im/getX/user_logic.dart';
import 'package:boss_im/models/products.dart';
import 'package:get/get.dart';

class ProductsLogic extends GetxController {
  late final BaseListLogic<ProductsModel> baseLogic;
  late final BaseListLogic<ProductsAuthModel> baseLogic2;

  final user = Get.find<UserLogic>();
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
  var index = 0.obs;

  @override
  void onInit() {
    baseLogic = BaseListLogic<ProductsModel>(fetchData: getList);
    baseLogic2 = BaseListLogic<ProductsAuthModel>(fetchData: getData);
    baseLogic.onRefresh();
    baseLogic2.onRefresh();

    super.onInit();
  }

  Future<List<ProductsModel>> getList(int page, int size) async {
    final Map<String, dynamic> params = {'page': page, 'size': size};
    final List<dynamic> response = await getProductsList(params);
    return response.map((item) => ProductsModel.fromJson(item)).toList();
  }

  Future<List<ProductsAuthModel>> getData(int page, int size) async {
    final Map<String, dynamic> params = {
      'page': page,
      'size': size,
      'is_finish': type.value,
    };
    final response = await getProductsAuthList(params);
    print(response);
    final List<dynamic> list = response['list'];
    unlocked.value = response['total_add_num'] ?? '0';
    notUnlocked.value = response['total_remaining_num'] ?? '0';
    return list.map((item) => ProductsAuthModel.fromJson(item)).toList();
  }

  Future<void> getDetail(id) async {
    try {
      final data = await getProductsInfo({'uuid': id});
      print(data);
      productsModel.value = ProductsModel.fromJson(data);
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
    await baseLogic.onRefresh();
    await baseLogic2.onRefresh();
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
    try {
      final List<dynamic> data = await getGiveList({
        'page': infoPage.value,
        'size': infoSize.value,
        'value_add_order_uuid': uuid.value,
      });
      infoData.value = data.map((item) => GiveModel.fromJson(item)).toList();
    } catch (e) {
      print(e);
    }
  }
}
