import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:gumballzshop/common/widgets/appBar/appbar.dart';
import 'package:gumballzshop/utils/constants/sizes.dart';
import '../checkout/checkout.dart';
import 'widgets/cart_items.dart'; // Đảm bảo import đúng đường dẫn file danh sách dưới đây

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      /// --- 1. Thanh AppBar Giỏ hàng có nút quay lại (AppBar)
      appBar: const GAppBar(
        showBackArrow: true,
        title: Text('Cart'),
      ),

      /// --- 2. Thân trang chứa danh sách các sản phẩm (Đã sửa lỗi đóng ngoặc)
      body: const SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(GSizes.defaultSpace),
          child: GCartItems(), // Gọi widget danh sách đã tách biệt
        ),
      ),

      /// --- 3. Nút bấm thanh toán ghim cứng cố định dưới đáy màn hình
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(GSizes.defaultSpace),
        child: ElevatedButton(
          onPressed: () => Get.to(() => CheckoutScreen()),
          child: const Text('Checkout \$3267.0'),
        ),
      ),
    );
  }
}