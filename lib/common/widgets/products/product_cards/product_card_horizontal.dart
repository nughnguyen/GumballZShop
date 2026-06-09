import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:gumballzshop/common/widgets/custom_shapes/containers/rounded_container.dart';
import 'package:gumballzshop/common/widgets/images/g_rounded_image.dart';
import 'package:gumballzshop/common/widgets/texts/product_price_text.dart';
import 'package:gumballzshop/common/widgets/texts/product_title_text.dart';
import 'package:gumballzshop/utils/constants/colors.dart';
import 'package:gumballzshop/utils/constants/image_strings.dart';
import 'package:gumballzshop/utils/constants/sizes.dart';
import 'package:gumballzshop/utils/helpers/helper_functions.dart';

import '../../icon/g_circular_icon.dart';
import '../../texts/brand_title_text_with_verified_icon.dart';

class GProductCardHorizontal extends StatelessWidget {
  const GProductCardHorizontal({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = GHelperFunctions.isDarkMode(context);

    return GRoundedContainer(
      width: 310,
      showBorder: true,
      borderColor: dark ? GColors.darkerGrey : GColors.grey.withValues(alpha: 0.1),
      backgroundColor: dark ? GColors.darkerGrey : GColors.softGrey,
      child: Row(
        children: [
          /// -------------------------------------------------------------------------
          /// KHỐI TRÁI: Thumbnail Ảnh sản phẩm + Thẻ Sale Tag + Nút Wishlist (Trái tim)
          /// -------------------------------------------------------------------------
          GRoundedContainer(
            height: 120,
            padding: const EdgeInsets.all(GSizes.sm),
            backgroundColor: dark ? GColors.dark : GColors.light,
            child: Stack(
              children: [
                /// 1. Ảnh sản phẩm chính
                const SizedBox(
                  width: 120,
                  height: 120,
                  child: GRoundedImage(
                    imageUrl: GImages.productImage1, // Thay bằng hình ảnh sản phẩm thực tế của bạn
                    applyImageRadius: true,
                    isNetworkImage: false,
                  ),
                ),

                /// 2. Nhãn giảm giá (Sale Tag) đặt ở góc trên bên trái
                Positioned(
                  top: 4,
                  left: 0,
                  child: GRoundedContainer(
                    radius: GSizes.sm,
                    backgroundColor: GColors.secondary.withValues(alpha: 0.8),
                    padding: const EdgeInsets.symmetric(horizontal: GSizes.sm, vertical: GSizes.xs),
                    child: Text(
                      '25%',
                      style: Theme.of(context).textTheme.labelLarge!.copyWith(color: GColors.black),
                    ),
                  ),
                ),

                /// 3. Nút Thêm vào mục yêu thích (Wishlist Button) ở góc trên bên phải
                const Positioned(
                  top: 0,
                  right: 0,
                  child: GCircularIcon(
                    icon: Iconsax.heart5,
                    color: Colors.red,
                  ),
                ),
              ],
            ),
          ),

          /// -------------------------------------------------------------------------
          /// KHỐI PHẢI: Toàn bộ thông tin chi tiết của sản phẩm (Tên, Hiệu, Giá, Nút Add)
          /// -------------------------------------------------------------------------
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top: GSizes.sm, left: GSizes.sm),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// 1. Tên tiêu đề sản phẩm (Product Title)
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      GProductTitleText(
                        title: 'Green Nike Air Shoes max v2',
                        smallSize: true,
                      ),
                      SizedBox(height: GSizes.spaceBtwItems / 2),

                      /// 2. Tên thương hiệu kèm tích xanh xác thực (Brand Name)
                      GBrandTitleWithVerifiedIcon(title: 'Nike'),
                    ],
                  ),

                  const Spacer(), // Đẩy phần giá cả và nút bấm xuống sát đáy thẻ ngang

                  /// 3. Hàng chân trang chứa Giá tiền và Nút thêm vào giỏ hàng (+)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      /// Hiển thị giá tiền của sản phẩm
                      const Padding(
                        padding: EdgeInsets.only(left: GSizes.sm),
                        child: GProductPriceText(price: '256.0'),
                      ),

                      /// Hộp bọc nút Thêm vào giỏ hàng màu đậm ở góc dưới cùng bên phải
                      Container(
                        decoration: const BoxDecoration(
                          color: GColors.dark,
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(GSizes.cardRadiusMd),
                            bottomRight: Radius.circular(GSizes.productImageRadius),
                          ),
                        ),
                        child: const SizedBox(
                          width: GSizes.iconMd * 1.2,
                          height: GSizes.iconMd * 1.2,
                          child: Center(
                            child: Icon(Iconsax.add, color: GColors.white),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}