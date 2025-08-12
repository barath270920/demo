import 'package:carousel_slider/carousel_slider.dart';
import 'package:demo/screens/product_details/product_details_controller.dart';
import 'package:demo/screens/product_list/product_list_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../model/cart_item.dart';
import '../../routes/app_routes.dart';
import '../cart_details/cart_controller.dart';
import '../cart_details/cart_page.dart';

class ProductDetailsPage extends StatefulWidget {
  const ProductDetailsPage({super.key});

  @override
  State<ProductDetailsPage> createState() => _ProductDetailsPageState();
}

class _ProductDetailsPageState extends State<ProductDetailsPage> {
  int selectedColorIndex = 0;
  int quantity = 1;

  final cartController = Get.find<CartController>();
  final controller = Get.find<ProductDetailsController>();
  final controllerSimilar = Get.find<ProductListController>();

  List<Color> availableColors = [
    Colors.black,
    Colors.blue,
    Colors.red,
    Colors.limeAccent,
  ];

  Widget _buildDetailsContent(bool isMobile) {
    var product = controller.product;

    return product == null
        ? SizedBox()
        : Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Title + Discount
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      product.title ?? 'Product Name',
                      style: GoogleFonts.poppins(
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  _discountBadge(),
                ],
              ),
              const SizedBox(height: 10),

              // Rating
              Row(
                children: [
                  RatingBarIndicator(
                    rating: product.rating?.rate ?? 3.0,
                    itemBuilder: (context, _) =>
                        const Icon(Icons.star, color: Colors.amber),
                    itemCount: 5,
                    itemSize: 20,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '${product.rating?.count ?? 10} reviews',
                    style: TextStyle(color: Colors.grey[600]),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Price & Stock
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '\$${product.price?.toStringAsFixed(2)}',
                    style: GoogleFonts.poppins(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.green[700],
                    ),
                  ),
                  Chip(
                    label: const Text(
                      'In Stock',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    backgroundColor: Colors.green,
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Divider(),
              _sectionTitle('Color'),
              const SizedBox(height: 8),
              Wrap(
                spacing: 10,
                children: List.generate(availableColors.length, (index) {
                  final color = availableColors[index];
                  final isSelected = index == selectedColorIndex;

                  return GestureDetector(
                    onTap: () {
                      setState(() => selectedColorIndex = index);
                    },
                    child: Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: color,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: isSelected
                              ? Colors.black
                              : Colors.grey.shade300,
                          width: isSelected ? 3 : 2,
                        ),
                      ),
                    ),
                  );
                }),
              ),

              const SizedBox(height: 10),
              Divider(),
              _sectionTitle('Quantity'),
              const SizedBox(height: 8),
              Row(
                children: [
                  IconButton(
                    onPressed: () => setState(() {
                      if (quantity > 1) quantity--;
                    }),
                    icon: const Icon(Icons.remove_circle_outline),
                  ),
                  Text(
                    quantity.toString(),
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  IconButton(
                    onPressed: () => setState(() {
                      quantity++;
                    }),
                    icon: const Icon(Icons.add_circle_outline),
                  ),
                ],
              ),

              const SizedBox(height: 10),
              Divider(),
              _sectionTitle('Description'),
              const SizedBox(height: 8),
              Text(
                product.description ?? '',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[700],
                  height: 1.5,
                ),
              ),
              if (!isMobile)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  child: _bottomButtons(),
                ),
            ],
          );
  }

  @override
  Widget build(BuildContext context) {
    var product = controller.product;
    var images = [];
    if (product == null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (Navigator.canPop(context)) Navigator.pop(context);
      });
      return Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.of(context).pushNamedAndRemoveUntil(
              AppRoutes.productListScreen,
              (route) => false,
            );
          },
          child: Text("Back to Home"),
        ),
      );
    } else {
      images = [product.image];
    }

    return Scaffold(
      backgroundColor: const Color(0xFF454545),
      body: LayoutBuilder(
        builder: (context, constraints) {
          double width = constraints.maxWidth;

          // Define breakpoints
          bool isMobile = width < 600;
          bool isTablet = width >= 600 && width < 1024;
          bool isWeb = width >= 1024;

          // Responsive paddings
          EdgeInsetsGeometry pagePadding = EdgeInsets.symmetric(
            horizontal: isMobile ? 8 : 32,
            vertical: 16,
          );

          // For wide screens: image + details side by side
          if (isWeb || isTablet) {
            return SingleChildScrollView(
              // padding: pagePadding,
              child: Column(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Image carousel on left
                      Expanded(
                        flex: 4,
                        child: Stack(
                          children: [
                            CarouselSlider(
                              items: images.map((image) {
                                return image != null
                                    ? Hero(
                                        tag: 'product-${product!.id}',
                                        child: ClipRRect(
                                          borderRadius: const BorderRadius.only(
                                            bottomLeft: Radius.circular(25),
                                            bottomRight: Radius.circular(25),
                                          ),
                                          child: Image.network(
                                            image,
                                            fit: BoxFit.contain,
                                            width: double.infinity,
                                          ),
                                        ),
                                      )
                                    : const SizedBox();
                              }).toList(),
                              options: CarouselOptions(
                                height: 400,
                                viewportFraction: 1.0,
                                autoPlay: true,
                                autoPlayCurve: Curves.easeInOut,
                              ),
                            ),
                            _iconButton(
                              Icons.arrow_back,
                              Alignment.topLeft,
                              () => Get.back(),
                            ),
                            _iconButton(
                              Icons.favorite_border,
                              Alignment.topRight,
                              () {},
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(width: 32),

                      // Details on right
                      Expanded(
                        flex: 5,
                        child: SingleChildScrollView(
                          child: Container(
                            padding: const EdgeInsets.all(24),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(18),
                              boxShadow: const [
                                BoxShadow(
                                  color: Colors.black12,
                                  blurRadius: 15,
                                  spreadRadius: 2,
                                  offset: Offset(0, 6),
                                ),
                              ],
                            ),
                            child: _buildDetailsContent(isMobile),
                          ),
                        ),
                      ),
                    ],
                  ),
                  if (isWeb || isTablet)
                    if (controllerSimilar.productListData != null &&
                        controllerSimilar.productListData.isNotEmpty)
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "Similar Products",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 10),
                          SizedBox(
                            height: 240,
                            child: ListView.builder(
                              scrollDirection: Axis.horizontal,
                              itemCount:
                                  controllerSimilar.productListData.length,
                              itemBuilder: (context, index) {
                                final item =
                                    controllerSimilar.productListData[index];
                                return GestureDetector(
                                  onTap: () {
                                    // Handle tap event here
                                  },
                                  child: Container(
                                    width: 160,
                                    padding: const EdgeInsets.all(10),
                                    margin: const EdgeInsets.only(right: 20),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFF1A1A1A),
                                      borderRadius: BorderRadius.circular(12),
                                      border: Border.all(color: Colors.white10),
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        ClipRRect(
                                          borderRadius: BorderRadius.circular(
                                            8,
                                          ),
                                          child: Image.network(
                                            item.image ?? '',
                                            // Null check for image URL
                                            height: 130,
                                            width: double.infinity,
                                            fit: BoxFit.cover,
                                            errorBuilder:
                                                (context, error, stackTrace) {
                                                  return Container(
                                                    height: isTablet ? 50 : 100,
                                                    width: double.infinity,
                                                    color: Colors.grey[300],
                                                    child: const Icon(
                                                      Icons.error_outline,
                                                      color: Colors.red,
                                                      size: 40,
                                                    ),
                                                  );
                                                },
                                          ),
                                        ),

                                        const SizedBox(height: 8),
                                        Text(
                                          item.title ?? 'No Title',
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                          style: const TextStyle(
                                            fontSize: 14,
                                            color: Colors.white,
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          "\$${(item.price ?? 0).toStringAsFixed(2)}",
                                          style: const TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.greenAccent,
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Row(
                                          children: List.generate(5, (i) {
                                            final ratingValue =
                                                item.rating != null
                                                ? (item.rating?.rate ?? 0.0)
                                                : 0.0;
                                            return Icon(
                                              i < ratingValue.floor()
                                                  ? Icons.star
                                                  : Icons.star_border,
                                              size: 12,
                                              color: Colors.amber,
                                            );
                                          }),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                ],
              ),
            );
          } else {
            // Mobile layout: stacked vertically, similar to your original code but with adjusted padding
            return Padding(
              padding: pagePadding,
              child: Column(
                children: [
                  Stack(
                    children: [
                      CarouselSlider(
                        items: images.map((image) {
                          return image != null
                              ? Hero(
                                  tag: 'product-${product!.id}',
                                  child: ClipRRect(
                                    borderRadius: const BorderRadius.only(
                                      bottomLeft: Radius.circular(25),
                                      bottomRight: Radius.circular(25),
                                    ),
                                    child: Image.network(
                                      image,
                                      fit: BoxFit.contain,
                                      width: double.infinity,
                                    ),
                                  ),
                                )
                              : const SizedBox();
                        }).toList(),
                        options: CarouselOptions(
                          height: 320,
                          viewportFraction: 1.0,
                          autoPlay: true,
                          autoPlayCurve: Curves.easeInOut,
                        ),
                      ),
                      _iconButton(
                        Icons.arrow_back,
                        Alignment.topLeft,
                        () => Get.back(),
                      ),
                      _iconButton(
                        Icons.favorite_border,
                        Alignment.topRight,
                        () {},
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),

                  Expanded(
                    child: SingleChildScrollView(
                      child: Container(
                        padding: const EdgeInsets.all(18),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(18),
                          boxShadow: const [
                            BoxShadow(
                              color: Colors.black12,
                              blurRadius: 15,
                              spreadRadius: 2,
                              offset: Offset(0, 6),
                            ),
                          ],
                        ),
                        child: _buildDetailsContent(isMobile),
                      ),
                    ),
                  ),
                ],
              ),
            );
          }
        },
      ),
      bottomNavigationBar: (MediaQuery.of(context).size.width < 600)
          ? _bottomButtonsApp()
          : null,
    );
  }

  Widget _bottomButtons() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 15),
      child: Row(
        children: [
          Expanded(
            child: _gradientButton(
              'Add to Cart',
              [Colors.black, Colors.black], // both colors same = solid black
              () {
                _handleCartAction('add');
              },
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: _gradientButton(
              'Buy Now',
              [Colors.black, Colors.black], // solid black
              () {
                _handleCartAction('buy');
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _bottomButtonsApp() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 19),
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: const [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 8,
            offset: Offset(0, -2),
          ),
        ],
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(18),
          topRight: Radius.circular(18),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: _gradientButton(
              'Add to Cart',
              [Colors.black, Colors.black], // both colors same = solid black
              () {
                _handleCartAction('add');
              },
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: _gradientButton(
              'Buy Now',
              [Colors.black, Colors.black], // solid black
              () {
                _handleCartAction('buy');
              },
            ),
          ),
        ],
      ),
    );
  }

  void _handleCartAction(String action) {
    final product = controller.product;
    if (product != null) {
      cartController.addToCart(
        CartItem(
          productId: product.id!,
          title: product.title!,
          price: product.price!,
          quantity: quantity,
          image: product.image ?? '',
        ),
      );

      if (action == 'add') {
        Get.snackbar(
          '',
          '',
          titleText: const Text(
            "Added to Cart",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18,
              color: Colors.white,
            ),
          ),
          messageText: Text(
            "${product.title}",
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.white70,
            ),
          ),
          backgroundColor: Colors.black87,
          snackPosition: SnackPosition.TOP,
          margin: const EdgeInsets.all(12),
          borderRadius: 8,
          mainButton: TextButton(
            onPressed: () {
              Get.back();
              Get.to(() => const CartPage());
            },
            child: const Text(
              "View Cart",
              style: TextStyle(
                color: Colors.orangeAccent,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        );
      } else {
        Get.toNamed(AppRoutes.cartDetails);
      }
    }
  }

  Widget _gradientButton(
    String text,
    List<Color> colors,
    VoidCallback onPressed,
  ) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: colors),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: colors.first.withOpacity(0.4),
            blurRadius: 6,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 20),
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: Text(
          text,
          style: GoogleFonts.poppins(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Text(
      title,
      style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600),
    );
  }

  Widget _discountBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Colors.redAccent, Colors.deepOrange],
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Text(
        '-20%',
        style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700),
      ),
    );
  }

  Widget _iconButton(IconData icon, Alignment alignment, VoidCallback onTap) {
    return Align(
      alignment: alignment,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: GestureDetector(
          onTap: onTap,
          child: CircleAvatar(
            radius: 20,
            backgroundColor: Colors.white,
            child: Icon(icon, color: Colors.black87),
          ),
        ),
      ),
    );
  }
}
