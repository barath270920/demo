import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';
import '../../routes/app_routes.dart';
import 'cart_controller.dart';

class CheckoutPage extends StatefulWidget {
  const CheckoutPage({super.key});

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage>
    with SingleTickerProviderStateMixin {
  final cartController = Get.find<CartController>();
  final double shippingCharge = 5.0;
  String selectedPayment = 'Credit Card';

  @override
  Widget build(BuildContext context) {
    final estimatedDate = DateTime.now().add(const Duration(days: 5));
    final totalAmount = cartController.totalPrice + shippingCharge;

    return Scaffold(
      backgroundColor: const Color(0xFF1C1C1E),
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        leading: _roundButton(
          onPressed: () => Get.back(),
          icon: Icons.arrow_back_rounded,
        ),
        title: Text(
          "Checkout",
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: Obx(() {
        if (cartController.cartList.isEmpty) {
          return _emptyCartWidget();
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _sectionTitle("Your Items"),
              const SizedBox(height: 8),
              ...cartController.cartList.map(
                (item) => _animatedCard(
                  child: ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(
                        item.image,
                        width: 50,
                        height: 50,
                        fit: BoxFit.cover,
                      ),
                    ),
                    title: Text(
                      "${item.title} x${item.quantity}",
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontSize: 14,
                      ),
                    ),
                    trailing: Text(
                      "₹${(item.price * item.quantity).toStringAsFixed(2)}",
                      style: GoogleFonts.poppins(
                        color: Colors.orangeAccent,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),
              _sectionTitle("Order Summary"),
              _glassCard(
                Column(
                  children: [
                    _buildRow(
                      'Order Total',
                      '₹${cartController.totalPrice.toStringAsFixed(2)}',
                    ),
                    const Divider(color: Colors.white24),
                    _buildRow(
                      'Shipping Charge',
                      '₹${shippingCharge.toStringAsFixed(2)}',
                    ),
                    const Divider(color: Colors.white24),
                    _buildRow(
                      'Estimated Delivery',
                      '${estimatedDate.day}-${estimatedDate.month}-${estimatedDate.year}',
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              _sectionTitle("Select Payment Method"),
              _glassCard(
                Column(
                  children: [
                    _buildPaymentOption('Credit Card', Icons.credit_card),
                    _buildPaymentOption('PayPal', Icons.account_balance_wallet),
                    _buildPaymentOption('Cash on Delivery', Icons.money),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              Center(
                child: Text(
                  'Total: ₹${totalAmount.toStringAsFixed(2)}',
                  style: GoogleFonts.poppins(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.orangeAccent,
                  ),
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        );
      }),
      bottomNavigationBar: _bottomPlaceOrderButton(),
    );
  }

  Widget _sectionTitle(String text) => Text(
    text,
    style: GoogleFonts.poppins(
      fontSize: 18,
      fontWeight: FontWeight.bold,
      color: Colors.white,
    ),
  );

  Widget _buildRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: GoogleFonts.poppins(fontSize: 14, color: Colors.white70),
          ),
          Text(
            value,
            style: GoogleFonts.poppins(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentOption(String method, IconData icon) {
    return RadioListTile<String>(
      title: Row(
        children: [
          Icon(icon, color: Colors.orangeAccent),
          const SizedBox(width: 10),
          Text(method, style: GoogleFonts.poppins(color: Colors.white)),
        ],
      ),
      value: method,
      groupValue: selectedPayment,
      activeColor: Colors.orange,
      onChanged: (value) {
        setState(() {
          selectedPayment = value!;
        });
      },
    );
  }

  Widget _glassCard(Widget child) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.white.withOpacity(0.08),
            Colors.white.withOpacity(0.03),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
      ),
      child: child,
    );
  }

  Widget _roundButton({
    required VoidCallback onPressed,
    required IconData icon,
  }) {
    return Container(
      margin: EdgeInsets.only(left: 4.w),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white.withOpacity(0.9),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: IconButton(
        onPressed: onPressed,
        icon: Icon(icon, size: 5.w, color: Colors.black),
      ),
    );
  }

  Widget _animatedCard({required Widget child}) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      margin: const EdgeInsets.only(bottom: 12),
      child: _glassCard(child),
    );
  }

  Widget _emptyCartWidget() {
    return Center(
      child: Text(
        'Your cart is empty 🛒',
        style: GoogleFonts.poppins(fontSize: 18, color: Colors.white70),
      ),
    );
  }

  Widget _bottomPlaceOrderButton() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(18),
          topRight: Radius.circular(18),
        ),
      ),
      child: ElevatedButton(
        onPressed: () {
          cartController.cartList.clear();
          Get.dialog(_orderSuccessDialog(), barrierDismissible: false);
        },
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 14),
          backgroundColor: Colors.black,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: Text(
          'Place Order',
          style: GoogleFonts.poppins(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
    );
  }

  Widget _orderSuccessDialog() {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.check_circle, color: Colors.green, size: 80),
            const SizedBox(height: 12),
            Text(
              "Order Placed!",
              style: GoogleFonts.poppins(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              "Payment Method: $selectedPayment\nYour order will be delivered soon.",
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(fontSize: 15, color: Colors.grey[700]),
            ),
            const SizedBox(height: 18),
            ElevatedButton(
              onPressed: () => Get.offAllNamed(AppRoutes.productListScreen),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: Text(
                "OK",
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
