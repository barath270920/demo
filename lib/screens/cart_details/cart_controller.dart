import 'package:get/get.dart';
import '../../model/cart_item.dart';

class CartController extends GetxController {
  var cartList = <CartItem>[].obs;

  double get totalPrice =>
      cartList.fold(0, (sum, item) => sum + (item.price * item.quantity));

  void addToCart(CartItem product) {
    int index = cartList.indexWhere(
      (item) => item.productId == product.productId,
    );
    if (index >= 0) {
      cartList[index].quantity++;
    } else {
      cartList.add(product);
    }
  }

  void removeFromCart(int productId) {
    cartList.removeWhere((item) => item.productId == productId);
  }

  void increaseQuantity(int productId) {
    int index = cartList.indexWhere((item) => item.productId == productId);
    if (index >= 0) {
      cartList[index].quantity++;
      cartList.refresh();
    }
  }

  void decreaseQuantity(int productId) {
    int index = cartList.indexWhere((item) => item.productId == productId);
    if (index >= 0 && cartList[index].quantity > 1) {
      cartList[index].quantity--;
      cartList.refresh();
    }
  }
}
