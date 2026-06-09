import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gumballzshop/common/widgets/appBar/appbar.dart';
import 'package:gumballzshop/common/widgets/success_screen/success_screen.dart';
import 'package:gumballzshop/features/shop/screens/cart/widgets/cart_items.dart';
import 'package:gumballzshop/features/shop/screens/checkout/widgets/billing_address_section.dart';
import 'package:gumballzshop/features/shop/screens/checkout/widgets/billing_amount_section.dart';
import 'package:gumballzshop/features/shop/screens/checkout/widgets/billing_payment_section.dart';
import 'package:gumballzshop/navigation_menu.dart';
import 'package:gumballzshop/utils/constants/colors.dart';
import 'package:gumballzshop/utils/constants/image_strings.dart';
import 'package:gumballzshop/utils/constants/sizes.dart';
import '../../../../common/widgets/custom_shapes/containers/rounded_container.dart';
import '../../../../common/widgets/products/cart/coupon_widget.dart';
import '../../../../utils/helpers/helper_functions.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = GHelperFunctions.isDarkMode(context);

    return Scaffold(
      /// --- 1. Thanh AppBar Tiêu đề trang (Checkout) có nút Back
      appBar: GAppBar(
        showBackArrow: true,
        title: Text('Order Review', style: Theme.of(context).textTheme.headlineSmall),
      ), // GAppBar

      /// --- 2. Thân trang hiển thị danh sách sản phẩm cần thanh toán (Body)
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(GSizes.defaultSpace),
          child: Column(
            children: [
              /// 2.1 Hiển thị lại toàn bộ danh sách sản phẩm trong giỏ hàng cần thanh toán
              const GCartItems(showAddRemoveButtons: false),
              const SizedBox(height: GSizes.spaceBtwSections),

              /// 2.2 Ô nhập mã giảm giá nằm gọn gàng bên trong vùng nội dung cuộn
              const GCouponCode(),
              const SizedBox(height: GSizes.spaceBtwSections),

              /// Ở các bước tiếp theo, bạn sẽ thiết kế thêm Hộp hóa đơn chi tiết (GBillingSection)
              /// gồm: Tổng tiền hàng, Tiền Ship, Thuế, Phương thức thanh toán, Địa chỉ nhận hàng tại đây...
              GRoundedContainer(
                showBorder: true,
                padding: const EdgeInsets.all(GSizes.md),
                backgroundColor: dark ? GColors.black : GColors.white,
                child: const Column(
                  children: [
                    ///Pricing
                    GBillingAmountSection(),
                    SizedBox(height: GSizes.spaceBtwItems),
                    ///Divider
                    Divider(),
                    SizedBox(height: GSizes.spaceBtwItems),
                    ///Payment
                    GBillingPaymentSection(),
                    SizedBox(height: GSizes.spaceBtwItems),
                    ///Address
                    GBillingAddressSection(),
                  ],
                ),
              ),

            ],
          ), // Column
        ), // Padding
      ), // SingleChildScrollView

      /// --- 3. Nút bấm Xác nhận đặt hàng ghim cứng cố định ở đáy màn hình
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(GSizes.defaultSpace),
        child: ElevatedButton(
          onPressed: () => Get.to(() => SuccessScreen(image: GImages.successfulPaymentIcon, title: 'Payment Success', subTitle: 'Your item will be shipped soon!', onPressed: () => Get.offAll(() => NavigationMenu()))), // Nơi xử lý điều hướng sang trang Đặt hàng thành công (SuccessScreen) sau này
          child: const Text('Checkout \$3267.0'),
        ),
      ), // bottomNavigationBar
    ); // Scaffold
  }
}