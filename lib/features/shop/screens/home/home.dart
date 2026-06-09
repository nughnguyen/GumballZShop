import 'package:flutter/material.dart';
import 'package:gumballzshop/common/widgets/layouts/grid_layout.dart';
import 'package:gumballzshop/features/shop/screens/home/widgets/home_appbar.dart';
import 'package:gumballzshop/features/shop/screens/home/widgets/home_categories.dart';
import 'package:gumballzshop/features/shop/screens/home/widgets/promo_slider.dart';
import 'package:gumballzshop/utils/constants/image_strings.dart';
import 'package:gumballzshop/utils/constants/sizes.dart';
import '../../../../common/widgets/custom_shapes/containers/primary_header_container.dart';
import '../../../../common/widgets/custom_shapes/containers/search_container.dart';
import '../../../../common/widgets/products/product_cards/product_card_vertical.dart';
import '../../../../common/widgets/texts/section_heading.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [

            /// -- Header tùy biến hình khối (Custom Curved Edges Header)
            GPrimaryHeaderContainer(
              child: Column(
                children: [

                  /// Appbar
                  const GHomeAppbar(),
                  const SizedBox(height: GSizes.spaceBtwSections),

                  /// Searchbar
                  const GSearchContainer(text: 'Search for products'),
                  const SizedBox(height: GSizes.spaceBtwSections),

                  /// Heading & Categories
                  Padding(
                    padding: const EdgeInsets.only(left: GSizes.defaultSpace),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      // Tối ưu UI: Căn lề trái toàn bộ danh mục cho chuẩn giao diện
                      children: [
                        GSectionHeading(
                          title: 'Popular Categories',
                          showActionButton: false,
                          textColor: Colors.white,
                        ),
                        const SizedBox(height: GSizes.spaceBtwItems),

                        /// Categories
                        const GHomeCategories(),
                      ],
                    ),
                  ),
                  const SizedBox(height: GSizes.spaceBtwSections),
                  // Tối ưu: Tạo khoảng trống đệm ở đáy Header trước khi sang phần nội dung dưới
                ],
              ),
            ),

            /// -- Body Phần Thân (Nội dung dưới Header)
            Padding(
                padding: const EdgeInsets.all(GSizes.defaultSpace),
                child: Column(
                  children: [

                    ///PromoSlider
                    const GPromoSlider(banners: [
                      GImages.promoBanner1,
                      GImages.promoBanner2,
                      GImages.promoBanner3
                    ]),
                    const SizedBox(height: GSizes.spaceBtwSections),
                    ///Heaing
                    GSectionHeading(title: 'Popular Product', onPressed: (){}),
                    const SizedBox(height: GSizes.spaceBtwItems),

                    ///Product
                    GGridLayout(itemCount: 3, itemBuilder: (_, index) => const GProductCardVertical())
                  ],
                )
            ),
          ],
        ), // Column
      ), // SingleChildScrollView
    ); // Scaffold
  }
}
