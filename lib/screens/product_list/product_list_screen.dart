import 'package:demo/screens/product_list/product_list_controller.dart';
import 'package:demo/screens/product_list/product_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../cart_details/cart_page.dart';

class ProductListScreen extends GetView<ProductListController> {
  const ProductListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF454545),
      appBar: AppBar(
        title: const Text(
          "Ecom Pro",
          style: TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: const Color(0xFF1C1C1C),
        centerTitle: true,
        actions: [
          Obx(() {
            final count = controller.cartController.cartList.length;
            return Stack(
              children: [
                IconButton(
                  icon: const Icon(
                    Icons.shopping_cart_outlined,
                    color: Colors.white,
                  ),
                  onPressed: () => Get.to(() => const CartPage()),
                ),
                Positioned(
                  right: 6,
                  top: 6,
                  child: Visibility(
                    visible: count > 0,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: const BoxDecoration(
                        color: Colors.redAccent,
                        shape: BoxShape.circle,
                      ),
                      child: Text(
                        '$count',
                        style: const TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            );
          }),
        ],
      ),

      body: Obx(() {
        if (controller.isLoading.value) {
          return Center(child: buildShimmerGrid());
        }
        return Column(
          children: [
            Expanded(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  // get screen width
                  double width = constraints.maxWidth;

                  int crossAxisCount;
                  double childAspectRatio = 0.7;

                  if (width >= 1200) {
                    crossAxisCount = 5; // large web screen
                    childAspectRatio = 0.8;
                  } else if (width >= 900) {
                    crossAxisCount = 4; // small web / large tablet
                    childAspectRatio = 0.75;
                  } else if (width >= 600) {
                    crossAxisCount = 3; // tablet
                    childAspectRatio = 0.7;
                  } else if (width > 540) {
                    crossAxisCount = 2; // mobile phones
                    childAspectRatio = 1.5;
                  } else {
                    crossAxisCount = 2; // mobile phones
                    childAspectRatio = 0.6;
                  }

                  return Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: GridView.builder(
                      itemCount: controller.productListData.length,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: crossAxisCount,
                        childAspectRatio: childAspectRatio,
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 10,
                      ),
                      itemBuilder: (context, index) {
                        final product = controller.productListData[index];
                        return ProductWidget(product: product);
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        );
      }),
    );
  }
}
