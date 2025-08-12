import 'package:get/get.dart';
import '../../model/product_list_model.dart';
import '../../repository/common_repo.dart';
import '../cart_details/cart_controller.dart';

class ProductListController extends GetxController {
  var productListData = <ProductListModel>[].obs;
  RxBool isLoading = false.obs;

  // Only one shared cart controller
  final CartController cartController = Get.put(CartController());

  @override
  void onInit() async {
    super.onInit();
    await fetchProductList();
  }

  void addToCart(ProductListModel product) {
    cartController.cartList.add;
  }

  void removeFromCart(ProductListModel product) {
    cartController.cartList.remove;
  }

  void clearCart() {
    cartController.cartList.clear();
  }

  Future<void> fetchProductList() async {
    isLoading.value = true;
    try {
      List<ProductListModel> result = await ApiRepo().productList();
      productListData.value = result;
    } catch (e) {
      print('Error Fetching productList:$e');
    } finally {
      isLoading.value = false;
    }
  }
}
