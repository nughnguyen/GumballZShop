import 'package:flutter/material.dart';
import 'package:gumballzshop/common/widgets/custom_shapes/containers/rounded_container.dart';
import 'package:gumballzshop/common/widgets/images/g_circular_image.dart';
import 'package:gumballzshop/utils/constants/colors.dart';
import 'package:gumballzshop/utils/constants/image_strings.dart';
import 'package:gumballzshop/utils/constants/sizes.dart';
import 'package:gumballzshop/utils/helpers/helper_functions.dart';

import '../../../utils/constants/enums.dart';
import '../texts/brand_title_text_with_verified_icon.dart';

class GBrandCard extends StatelessWidget {
  const GBrandCard({
    super.key,
    this.onTap,
    required this.showBorder,
  });

  final bool showBorder;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    final isDark = GHelperFunctions.isDarkMode(context);

    return GestureDetector(
      onTap: onTap,
      child: GRoundedContainer(
        showBorder: showBorder,
        backgroundColor: Colors.transparent,
        padding: const EdgeInsets.all(GSizes.sm),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            /// -- Icon Thương hiệu (Brand Icon)
            Flexible(
              child: GCircularImage(
                isNetworkImage: false,
                image: GImages.clothIcon, // Hãy chắc chắn bạn đã định nghĩa clothIcon trong GImages
                backgroundColor: Colors.transparent,
                overlayColor: isDark ? GColors.white : GColors.black,
              ), // GCircularImage
            ), // Flexible
            const SizedBox(width: GSizes.spaceBtwItems / 2),

            /// -- Khối Văn bản (Brand Texts)
            /// [Expanded] & Column [MainAxisSize.min] rất quan trọng để giữ các phần tử nằm chính giữa trục dọc
            /// và ép văn bản tự động xuống dòng/hiển thị dấu 3 chấm nếu vượt quá giới hạn khung chứa.
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Tên thương hiệu kèm tích xanh verify
                  const GBrandTitleWithVerifiedIcon(
                    title: 'Nike',
                    brandTextSize: TextSizes.large, // Hoặc enum tương ứng của bạn
                  ),

                  // Số lượng sản phẩm của thương hiệu
                  Text(
                    '256 products',
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.labelMedium,
                  ),
                ],
              ), // Column
            ), // Expanded
          ],
        ), // Row
      ), // GRoundedContainer
    ); // GestureDetector
  }
}