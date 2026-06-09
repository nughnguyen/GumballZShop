import 'package:flutter/material.dart';
import 'package:gumballzshop/common/widgets/appBar/appbar.dart';
import 'package:gumballzshop/common/widgets/custom_shapes/containers/primary_header_container.dart';
import 'package:gumballzshop/common/widgets/texts/section_heading.dart';
import 'package:gumballzshop/features/personalization/screens/address/address.dart';
import 'package:gumballzshop/features/shop/screens/cart/cart.dart';
import 'package:gumballzshop/utils/constants/colors.dart';
import 'package:gumballzshop/utils/constants/sizes.dart';
import 'package:iconsax/iconsax.dart';
import 'package:get/get.dart';

import '../../../../common/widgets/list_tiles/setting_menu_tile.dart';
import '../../../../common/widgets/list_tiles/user_profile_tile.dart';
import '../../../shop/screens/order/order.dart';
import '../profile/profile.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            /// -- 1. Phần Header bo cong nền xanh (Header)
            GPrimaryHeaderContainer(
              child: Column(
                children: [
                  /// Thanh AppBar tùy chỉnh hiển thị tiêu đề trang Account
                  GAppBar(
                    title: Text(
                      'Account',
                      style: Theme.of(context).textTheme.headlineMedium!.apply(color: GColors.white),
                    ),
                  ),

                  /// User Profile Card (GUserProfileTile)
                  GUserProfileTile(onPressed: () => Get.to(() => const ProfileScreen())),
                  const SizedBox(height: GSizes.spaceBtwSections),
                ],
              ), // Column
            ),

            /// -- 2. Phần Thân chứa các tùy chọn cài đặt (Body)
            Padding(
              padding: const EdgeInsets.all(GSizes.defaultSpace),
              child: Column(
                children: [
                  /// --- Account Settings Section
                  const GSectionHeading(
                    title: 'Account Settings',
                    showActionButton: false,
                  ),
                  const SizedBox(height: GSizes.spaceBtwItems),

                  GSettingsMenuTile(
                    icon: Iconsax.safe_home,
                    title: 'My Address',
                    subTitle: 'Set your home address',
                    onTap: () => Get.to(() => UserAddressScreen()),
                  ),
                  GSettingsMenuTile(
                    icon: Iconsax.shopping_cart,
                    title: 'My Cart',
                    subTitle: 'Add, remove and update items',
                    onTap: () => Get.to(() => CartScreen()),
                  ),
                  GSettingsMenuTile(
                    icon: Iconsax.bag_tick,
                    title: 'My Orders',
                    subTitle: 'Track your orders',
                    onTap: () => Get.to(() => OrderScreen()),
                  ),
                  GSettingsMenuTile(
                    icon: Iconsax.bank,
                    title: 'Payment Methods',
                    subTitle: 'Add, remove and update payment methods',
                    onTap: () {},
                  ),
                  GSettingsMenuTile(
                    icon: Iconsax.discount_shape,
                    title: 'Coupons',
                    subTitle: 'Add, remove and update coupons',
                    onTap: () {},
                  ),
                  GSettingsMenuTile(
                    icon: Iconsax.notification,
                    title: 'Notifications',
                    subTitle: 'Turn on/off notifications',
                    onTap: () {},
                  ),
                  GSettingsMenuTile(
                    icon: Iconsax.security_card,
                    title: 'Security',
                    subTitle: 'Change password, security questions',
                    onTap: () {},
                  ),

                  /// --- App Settings Section
                  const SizedBox(height: GSizes.spaceBtwSections),
                  const GSectionHeading(title: 'App Settings', showActionButton: false),
                  const SizedBox(height: GSizes.spaceBtwItems),

                  GSettingsMenuTile(
                    icon: Iconsax.document_upload,
                    title: 'Load Data',
                    subTitle: 'Upload Data to your Cloud Storage',
                    onTap: () {},
                  ),
                  GSettingsMenuTile(
                    icon: Iconsax.location,
                    title: 'Geolocation',
                    subTitle: 'Set recommendation based on location',
                    trailing: Switch(value: true, onChanged: (value) {}),
                  ),
                  GSettingsMenuTile(
                    icon: Iconsax.security_user,
                    title: 'Safe Mode',
                    subTitle: 'Search result is safe for all ages',
                    trailing: Switch(value: false, onChanged: (value) {}),
                  ),
                  GSettingsMenuTile(
                    icon: Iconsax.image,
                    title: 'HD Image Quality',
                    subTitle: 'Set image quality',
                    trailing: Switch(value: false, onChanged: (value) {}),
                  ),

                  /// Thêm nút Đăng xuất (Logout Button) ở đáy màn hình theo cấu trúc chuẩn
                  // const SizedBox(height: GSizes.spaceBtwSections),
                  // SizedBox(
                  //   width: double.infinity,
                  //   child: OutlinedButton(
                  //     onPressed: () {},
                  //     child: const Text('Logout'),
                  //   ),
                  // ),
                  // const SizedBox(height: GSizes.spaceBtwSections * 2.5),
                ],
              ),
            ),
          ],
        ),
      ),
    ); // Đã sửa: Đóng ngoặc chuẩn xác không thừa thiếu cho hàm build
  }
}