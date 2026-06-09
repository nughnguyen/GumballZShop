import 'package:flutter/material.dart';

import '../../../utils/constants/colors.dart';
import '../../../utils/constants/sizes.dart';
import '../../../utils/helpers/helper_functions.dart';
import '../custom_shapes/containers/rounded_container.dart';
import 'brand_card.dart';

class GBrandShowcase extends StatelessWidget {
  const GBrandShowcase({
    super.key,
    required this.images,
  });

  final List<String> images;

  @override
  Widget build(BuildContext context) {
    return GRoundedContainer(
      showBorder: true,
      borderColor: GColors.darkerGrey,
      backgroundColor: Colors.transparent,
      padding: const EdgeInsets.all(GSizes.md),
      margin: const EdgeInsets.only(bottom: GSizes.spaceBtwItems),
      child: Column(
        children: [
          /// Thẻ hiển thị tên và logo thương hiệu hàng đầu
          const GBrandCard(showBorder: false),
          const SizedBox(height: GSizes.spaceBtwItems), // Thêm khoảng cách giữa tên hãng và danh sách ảnh nền bên dưới

          /// Hàng hiển thị top 3 sản phẩm tiêu biểu của hãng
          Row(
            children: images.map((image) => brandTopProductImageWidget(image, context)).toList(),
          ),
        ],
      ),
    );
  }

  /// Widget bổ trợ xây dựng ô vuông bo góc hiển thị ảnh sản phẩm của hãng
  Widget brandTopProductImageWidget(String image, BuildContext context) {
    return Expanded(
      child: GRoundedContainer(
        height: 100,
        padding: const EdgeInsets.all(GSizes.md),
        margin: const EdgeInsets.only(right: GSizes.sm),
        backgroundColor: GHelperFunctions.isDarkMode(context)
            ? GColors.darkerGrey
            : GColors.light,
        child: Image(
          fit: BoxFit.contain,
          image: AssetImage(image),
        ),
      ),
    ); // Đã sửa: Đóng ngoặc đúng chuẩn cho Expanded
  }
}