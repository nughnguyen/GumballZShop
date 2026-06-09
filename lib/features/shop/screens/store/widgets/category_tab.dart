import 'package:flutter/material.dart';
import 'package:gumballzshop/common/widgets/texts/section_heading.dart';

import '../../../../../common/widgets/brands/brand_showcase.dart';
import '../../../../../common/widgets/layouts/grid_layout.dart';
import '../../../../../common/widgets/products/product_cards/product_card_vertical.dart';
import '../../../../../utils/constants/image_strings.dart';
import '../../../../../utils/constants/sizes.dart';

class GCategoryTab extends StatelessWidget {
  const GCategoryTab({super.key});

  @override
  Widget build(BuildContext context) {
    // Thay vì dùng SingleChildScrollView + Column, dùng ListView giúp tối ưu cuộn mượt và tránh lỗi Unbounded Height khi thêm GridView sản phẩm sau này
    return ListView(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(), // Để cuộn mượt mà theo tiến trình của NestedScrollView cha bên ngoài StoreScreen
      children: [
        Padding(
          padding: const EdgeInsets.all(GSizes.defaultSpace),
          child: Column(
            children: [
              /// 1. Khối trưng bày thương hiệu (Brands Showcase)
              const GBrandShowcase(
                images: [
                  GImages.productImage1,
                  GImages.productImage5,
                  GImages.productImage10,
                ],
              ),

              const SizedBox(height: GSizes.spaceBtwItems),

              /// 2. Tiêu đề mục sản phẩm gợi ý (Products Section Heading)
              GSectionHeading(
                title: 'You may like',
                onPressed: () {},
              ),
              const SizedBox(height: GSizes.spaceBtwItems),

              /// 3. Lưới sản phẩm (GGridView + GProductCardVertical) sẽ được bạn thêm ở đây ở bước tiếp theo...
              GGridLayout(itemCount: 4, itemBuilder: (_, index) => const GProductCardVertical()),

            ],
          ),
        ),
      ],
    ); // Đã sửa: Đóng ngoặc đúng chuẩn cho hàm build và class
  }
}