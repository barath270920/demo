import 'package:demo/screens/product_list/product_list_controller.dart';
import 'package:get/get.dart';

class ProductListBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<ProductListController>(ProductListController());
  }
}
