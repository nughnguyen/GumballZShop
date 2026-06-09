import 'package:flutter/material.dart';
import 'package:gumballzshop/common/widgets/custom_shapes/containers/rounded_container.dart';
import 'package:gumballzshop/common/widgets/images/g_circular_image.dart';
import 'package:gumballzshop/common/widgets/texts/product_price_text.dart';
import 'package:gumballzshop/common/widgets/texts/product_title_text.dart';
import 'package:gumballzshop/utils/constants/colors.dart';
import 'package:gumballzshop/utils/constants/enums.dart';
import 'package:gumballzshop/utils/constants/image_strings.dart';
import 'package:gumballzshop/utils/constants/sizes.dart';
import 'package:gumballzshop/utils/helpers/helper_functions.dart';

import '../../../../../common/widgets/texts/brand_title_text_with_verified_icon.dart';

class GProductMetaData extends StatelessWidget {
  const GProductMetaData({super.key});

  @override
  Widget build(BuildContext context) {
    final darkMode = GHelperFunctions.isDarkMode(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// --- 1. Giá & Thẻ giảm giá (Price & Sale Price)
        Row(
          children: [
            /// Thẻ hiển thị % giảm giá (Sale Tag)
            GRoundedContainer(
              radius: GSizes.sm,
              backgroundColor: GColors.secondary.withValues(alpha: 0.8),
              padding: const EdgeInsets.symmetric(horizontal: GSizes.sm, vertical: GSizes.xs),
              child: Text(
                '25%',
                style: Theme.of(context).textTheme.labelLarge!.apply(color: GColors.black),
              ),
            ), // GRoundedContainer
            const SizedBox(width: GSizes.spaceBtwItems),

            /// Giá gốc cũ (Price trước khi giảm - Hiển thị gạch ngang)
            Text(
              '\$350',
              style: Theme.of(context).textTheme.titleSmall!.apply(decoration: TextDecoration.lineThrough),
            ),
            const SizedBox(width: GSizes.spaceBtwItems),

            /// Giá bán hiện tại (Sale Price - Hiển thị đậm lớn)
            const GProductPriceText(price: '175', isLarge: true),
          ],
        ), // Row
        const SizedBox(height: GSizes.spaceBtwItems / 1.5),

        /// --- 2. Tiêu đề sản phẩm (Title)
        const GProductTitleText(title: 'Green Nike Sports Shirt'),
        const SizedBox(height: GSizes.spaceBtwItems / 1.5),

        /// --- 3. Trạng thái kho hàng (Stock Status)

            Row(
              children: [
                const GProductTitleText(title: 'Status', smallSize: true),
                const SizedBox(width: GSizes.spaceBtwItems),
                Text('In Stock', style: Theme.of(context).textTheme.titleMedium),

              ],
            ),
            const SizedBox(height: GSizes.spaceBtwItems / 1.5),

        /// --- 4. Thương hiệu nhà sản xuất (Brand)
        Row(
          children: [
            GCircularImage(
              image: GImages.shoeIcon,
              width: 32,
              height: 32,
              overlayColor: darkMode ? GColors.white : GColors.black,
            ),
            const SizedBox(width: GSizes.spaceBtwItems / 2),
            const GBrandTitleWithVerifiedIcon(title: 'Nike', brandTextSize: TextSizes.medium),
          ],
        ),
      ],
    ); // Column
  }
}