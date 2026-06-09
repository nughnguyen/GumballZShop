import 'package:flutter/material.dart';
import 'package:gumballzshop/common/widgets/appBar/appbar.dart';
import 'package:gumballzshop/common/widgets/appBar/tabbar.dart';
import 'package:gumballzshop/common/widgets/custom_shapes/containers/search_container.dart';
import 'package:gumballzshop/common/widgets/layouts/grid_layout.dart';
import 'package:gumballzshop/common/widgets/products/cart/cart_menu_icon.dart';
import 'package:gumballzshop/common/widgets/texts/section_heading.dart';
import 'package:gumballzshop/features/shop/screens/store/widgets/category_tab.dart';
import 'package:gumballzshop/utils/constants/colors.dart';
import 'package:gumballzshop/utils/constants/sizes.dart';
import 'package:gumballzshop/utils/helpers/helper_functions.dart';

// ĐÃ CẬP NHẬT: Import chính xác thẻ Brand Card tái sử dụng cao
import '../../../../common/widgets/brands/brand_card.dart';

class StoreScreen extends StatelessWidget {
  const StoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 5,
      child: Scaffold(
        /// -- Thanh điều hướng AppBar cố định phía trên
        appBar: GAppBar(
          title: Text('Store', style: Theme.of(context).textTheme.headlineMedium),
          actions: [
            GCartCounterIcon(
              onPressed: () {},
              iconColor: GHelperFunctions.isDarkMode(context) ? GColors.white : GColors.black,
            ),
          ],
        ),

        /// -- Khung cuộn lồng nhau cao cấp (NestedScrollView)
        body: NestedScrollView(
          headerSliverBuilder: (_, innerBoxIsScrolled) {
            return [
              SliverAppBar(
                automaticallyImplyLeading: false,
                pinned: true,
                floating: true,
                backgroundColor: GHelperFunctions.isDarkMode(context) ? GColors.black : GColors.white,
                expandedHeight: 440, // Đủ khoảng không cho Tìm kiếm + 4 Thương hiệu tiêu biểu

                /// ĐÃ SỬA: Bắt buộc dùng FlexibleSpaceBar bọc ngoài để quản lý hiệu ứng co giãn khi cuộn app lên
                flexibleSpace: FlexibleSpaceBar(
                  background: Padding(
                    padding: const EdgeInsets.all(GSizes.defaultSpace),
                    child: ListView(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      children: [
                        /// 1. Thanh tìm kiếm trong cửa hàng
                        const SizedBox(height: GSizes.spaceBtwItems),
                        const GSearchContainer(
                          text: 'Search in store',
                          showBorder: true,
                          showBackground: false,
                          padding: EdgeInsets.zero,
                        ),
                        const SizedBox(height: GSizes.spaceBtwSections),

                        /// 2. Tiêu đề mục Thương hiệu nổi bật
                        GSectionHeading(title: 'Featured Brands', onPressed: () {}),
                        const SizedBox(height: GSizes.spaceBtwItems / 1.5),

                        /// 3. Lưới hiển thị 4 thương hiệu nổi bật
                        GGridLayout(
                          itemCount: 4,
                          mainAxisExtent: 80, // ĐÃ SỬA: Tăng lên 80 để vừa vặn chiều dọc hiển thị text, tránh lỗi tràn viền chữ
                          itemBuilder: (_, index) {
                            // ĐÃ SỬA: Thay thế toàn bộ đoạn code thủ công dài dòng bằng widget GBrandCard đã tối ưu
                            return const GBrandCard(showBorder: true);
                          },
                        ),
                      ],
                    ),
                  ),
                ),

                /// -- Thanh phân mục Tabs ghim cứng ở cổ Slivers khi cuộn lên đỉnh
                bottom: const GTabBar(
                  tabs: [
                    Tab(child: Text('Sports')),
                    Tab(child: Text('Furniture')),
                    Tab(child: Text('Clothes')),
                    Tab(child: Text('Electronics')),
                    Tab(child: Text('Jewellery')),
                  ],
                ),
              ),
            ];
          },

          /// -- Nội dung thay đổi tương ứng theo từng Tab được lựa chọn
          body: const TabBarView(
            children: [
              GCategoryTab(),
              GCategoryTab(),
              GCategoryTab(),
              GCategoryTab(),
              GCategoryTab(),
            ],
          ),
        ),
      ),
    );
  }
}