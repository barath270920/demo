import 'package:demo/screens/product_list/product_list_binding.dart';
import 'package:demo/screens/product_list/product_list_screen.dart';
import 'package:get/get.dart';

import '../screens/cart_details/cart_binding.dart';
import '../screens/cart_details/cart_page.dart';
import '../screens/cart_details/checkout_binding.dart';
import '../screens/cart_details/checkout_page.dart';
import '../screens/product_details/product_details_binding.dart';
import '../screens/product_details/product_page.dart';
import '../screens/splashscreen.dart';
import 'app_routes.dart';

class AppPages {
  static final List<GetPage<dynamic>> routes = <GetPage<dynamic>>[
    GetPage(name: AppRoutes.splash, page: () => SplashScreen()),
    GetPage(
      name: AppRoutes.productListScreen,
      page: () => ProductListScreen(),
      bindings: [ProductListBinding(), CartBinding()],
      preventDuplicates: true,
    ),
    GetPage(
      name: AppRoutes.productDetails,
      page: () => ProductDetailsPage(),
      bindings: [ProductDetailsBinding(), CartBinding(), ProductListBinding()],
    ),

    GetPage(
      name: AppRoutes.cartDetails,
      page: () => const CartPage(),
      binding: CartBinding(),
    ),
    GetPage(
      name: AppRoutes.checkout,
      page: () => const CheckoutPage(),
      binding: CheckoutBinding(),
    ),
  ];
}
