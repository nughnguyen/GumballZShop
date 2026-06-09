import 'package:flutter/material.dart';
import 'package:gumballzshop/common/widgets/appBar/appbar.dart';
import 'package:gumballzshop/common/widgets/images/g_rounded_image.dart';
import 'package:gumballzshop/common/widgets/texts/section_heading.dart';
import 'package:gumballzshop/utils/constants/image_strings.dart';
import 'package:gumballzshop/utils/constants/sizes.dart';

import '../../../../common/widgets/products/product_cards/product_card_horizontal.dart';

class SubCategoriesScreen extends StatelessWidget {
  const SubCategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      /// --- 1. Thanh AppBar tiêu đề Danh mục (Ví dụ: Sports) có nút Quay lại
      appBar: const GAppBar(
        title: Text('Sports'),
        showBackArrow: true,
      ), // GAppBar

      /// --- 2. Thân trang cho phép cuộn nội dung (Body)
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(GSizes.defaultSpace),
          child: Column(
            children: [
              /// --- 2.1 Banner quảng cáo phía trên (Banner)
              const GRoundedImage(
                width: double.infinity,
                imageUrl: GImages.promoBanner1, // Đảm bảo hằng số này đã được định nghĩa trong GImages của bạn
                applyImageRadius: true,
              ),
              const SizedBox(height: GSizes.spaceBtwSections),

              /// --- 2.2 Khối danh mục con chi tiết (Sub-Categories)
              Column(
                children: [
                  /// Tiêu đề nhóm sản phẩm con kèm nút "See all" (Heading)
                  GSectionHeading(
                    title: 'Sports shirts',
                    onPressed: () {}, // Nơi xử lý logic chuyển hướng xem toàn bộ sản phẩm thuộc nhóm này
                  ),
                  const SizedBox(height: GSizes.spaceBtwItems / 2),

                  /// Ở các bước tiếp theo của video, bạn sẽ làm thêm danh sách sản phẩm nằm ngang
                  /// (Sử dụng ListView.separated lồng các thẻ GProductCardHorizontal) ngay dưới dòng này...
                  SizedBox(
                    height: 120, // Khớp với chiều cao ảnh
                    child: ListView.separated(
                      itemCount: 4,
                      scrollDirection: Axis.horizontal,
                      separatorBuilder: (context, index) => const SizedBox(width: GSizes.spaceBtwItems),
                      itemBuilder: (context, index) => const GProductCardHorizontal(),
                    ),
                  ),

                ],
              ), // Column Sub-Categories
            ],
          ), // Column tổng
        ), // Padding
      ), // SingleChildScrollView
    ); // Scaffold
  }
}