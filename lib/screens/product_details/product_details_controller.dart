import 'package:get/get.dart';

import '../../model/product_list_model.dart';

class ProductDetailsController extends GetxController {
  ProductListModel? product;

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    if (args != null && args is ProductListModel) {
      product = args;
    } else {
      Get.back();
    }
  }
}
