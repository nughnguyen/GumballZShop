import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:gumballzshop/common/widgets/texts/section_heading.dart';
import 'package:gumballzshop/features/shop/screens/product_details/widgets/bottom_add_to_cart_widget.dart';
import 'package:gumballzshop/features/shop/screens/product_details/widgets/product_attributes.dart';
import 'package:gumballzshop/features/shop/screens/product_details/widgets/product_detail_image_slider.dart';
import 'package:gumballzshop/features/shop/screens/product_details/widgets/product_meta_data.dart';
import 'package:gumballzshop/features/shop/screens/product_details/widgets/rating_share_widget.dart';
import 'package:gumballzshop/utils/constants/sizes.dart';
import 'package:gumballzshop/utils/helpers/helper_functions.dart';
import 'package:iconsax/iconsax.dart';
import 'package:readmore/readmore.dart';

import '../product_reviews/product_reviews.dart';

class ProductDetailScreen extends StatelessWidget {
  const ProductDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Biến dark dùng để check chế độ giao diện tối nếu cần cấu hình màu sắc riêng biệt
    final dark = GHelperFunctions.isDarkMode(context);

    return Scaffold(
      /// --- Thanh công cụ tăng giảm số lượng & Thêm vào giỏ hàng cố định dưới đáy
      bottomNavigationBar: const GBottomAddToCart(),

      body: SingleChildScrollView(
        child: Column(
          children: [
            /// --- 1. Bộ thanh trượt ảnh sản phẩm phía trên (Product Image Slider)
            const GProductImageSlider(),

            /// --- 2. Khối thông tin chi tiết của sản phẩm (Product Details)
            Padding(
              padding: const EdgeInsets.only(
                right: GSizes.defaultSpace,
                left: GSizes.defaultSpace,
                bottom: GSizes.defaultSpace,
              ),
              child: Column(
                children: [
                  /// Biểu tượng đánh giá sao và chia sẻ (Rating & Share)
                  const GRatingAndShare(),

                  /// Thông tin cơ bản: Giá, Tiêu đề, Kho hàng, Thương hiệu (Price, Title, Stock, Brand)
                  const GProductMetaData(),

                  /// Lựa chọn biến thể sản phẩm: Màu sắc, Kích thước (Attributes Selection)
                  const GProductAttributes(),
                  const SizedBox(height: GSizes.spaceBtwSections),

                  /// Nút tiến hành thanh toán (Checkout Button)
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {},
                      child: const Text('Checkout'),
                    ),
                  ),
                  const SizedBox(height: GSizes.spaceBtwSections),

                  /// Khối mô tả sản phẩm (Description)
                  const GSectionHeading(title: 'Description', showActionButton: false),
                  const SizedBox(height: GSizes.spaceBtwItems),
                  const ReadMoreText(
                    'This is the full description text of the product in GumballZ Shop. You can write a detailed paragraph here to let customers know everything about the materials, sizes, and features.',
                    trimLines: 2,
                    trimMode: TrimMode.Line,
                    trimCollapsedText: ' Show more',
                    trimExpandedText: ' Less',
                    moreStyle: TextStyle(fontSize: 14, fontWeight: FontWeight.w800),
                    lessStyle: TextStyle(fontSize: 14, fontWeight: FontWeight.w800),
                  ),

                  /// Khối chuyển hướng xem đánh giá của khách hàng (Reviews)
                  const Divider(),
                  const SizedBox(height: GSizes.spaceBtwItems),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const GSectionHeading(title: 'Reviews (999)', showActionButton: false),
                      IconButton(
                        icon: const Icon(Iconsax.arrow_right_3, size: 18),
                        onPressed: () => Get.to(() => const ProductReviewsScreen()), // Nơi xử lý logic chuyển sang màn hình ProductReviewsScreen sau này
                      ),
                    ],
                  ),
                  const SizedBox(height: GSizes.spaceBtwSections),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}