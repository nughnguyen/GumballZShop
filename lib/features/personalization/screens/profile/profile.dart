import 'package:flutter/material.dart';
import 'package:gumballzshop/common/widgets/appBar/appbar.dart';
import 'package:gumballzshop/common/widgets/images/g_circular_image.dart';
import 'package:gumballzshop/common/widgets/texts/section_heading.dart';
import 'package:gumballzshop/features/personalization/screens/profile/widgets/profile_menu.dart';
import 'package:gumballzshop/utils/constants/sizes.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../utils/constants/image_strings.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      /// -- Thanh AppBar tùy chỉnh có nút quay lại (Back Arrow)
      appBar: GAppBar(showBackArrow: true, title: Text('Profile')), // GAppBar
      /// -- Thân trang cho phép cuộn nội dung
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(GSizes.defaultSpace),
          child: Column(
            children: [
              ///Profile picture
              SizedBox(
                width: double.infinity,
                child: Column(
                  children: [
                    const GCircularImage(
                      image: GImages.user,
                      height: 80,
                      width: 80,
                    ),
                    TextButton(
                      onPressed: () {},
                      child: const Text('Change Profile Picture'),
                    ),
                  ],
                ),
              ),

              ///Detail
              const SizedBox(height: GSizes.spaceBtwItems / 2),
              const Divider(),
              const SizedBox(height: GSizes.spaceBtwItems),

              ///Info
              /// --- 1. Khối thông tin tài khoản (Heading Profile Info)
              const GSectionHeading(title: 'Profile Information', showActionButton: false),
              const SizedBox(height: GSizes.spaceBtwItems),

              GProfileMenu(title: 'Name', value: 'Nguyễn Quốc Hưng', onPressed: () {}),
              GProfileMenu(title: 'Username', value: 'quochung_august', onPressed: () {}),

              const SizedBox(height: GSizes.spaceBtwItems),
              const Divider(),
              const SizedBox(height: GSizes.spaceBtwItems),

              /// --- 2. Khối thông tin cá nhân (Heading Personal Info)
              const GSectionHeading(title: 'Personal Information', showActionButton: false),
              const SizedBox(height: GSizes.spaceBtwItems),

              GProfileMenu(title: 'User ID', value: '45689', icon: Iconsax.copy, onPressed: () {}), // Có thể đổi icon thành copy cho ID
              GProfileMenu(title: 'E-mail', value: 'hungnq.august@gmail.com', onPressed: () {}),
              GProfileMenu(title: 'Phone Number', value: '+84 317 8059528', onPressed: () {}),
              GProfileMenu(title: 'Gender', value: 'Male', onPressed: () {}),
              GProfileMenu(title: 'Date of Birth', value: '18 Aug, 2005', onPressed: () {}),

              const Divider(),
              const SizedBox(height: GSizes.spaceBtwItems),

              Center(
                child: TextButton(onPressed: (){}, child: const Text('Close Account', style: TextStyle(color: Colors.red))),
              )
            ],
          ),
        ),
      ), // SingleChildScrollView
    ); // Scaffold
  }
}
