import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import 'package:gumballzshop/common/widgets/appBar/appbar.dart';
import 'package:gumballzshop/common/widgets/layouts/grid_layout.dart';
import 'package:gumballzshop/common/widgets/products/product_cards/product_card_vertical.dart';
import 'package:gumballzshop/features/shop/screens/home/home.dart';
import 'package:gumballzshop/utils/constants/sizes.dart';

// Đã đồng bộ import chuẩn theo tiền tố G của hệ thống widgets
import '../../../../common/widgets/icon/g_circular_icon.dart';

class FavouriteScreen extends StatelessWidget {
  const FavouriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      /// -- Thanh AppBar tùy chỉnh phiên bản GumballZ
      appBar: GAppBar(
        title: Text(
          'Wishlist',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        actions: [
          GCircularIcon(
            icon: Iconsax.add,
            onPressed: () => Get.to(const HomeScreen()),
          ),
        ],
      ),

      /// -- Nội dung danh sách sản phẩm yêu thích dạng lưới
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(GSizes.defaultSpace),
          child: Column(
            children: [
              GGridLayout(
                itemCount: 4,
                itemBuilder: (_, index) => const GProductCardVertical(),
              ),
            ],
          ),
        ),
      ),
    ); // Đã sửa: Đóng ngoặc chuẩn xác cho các Widget con và Scaffold
  }
}