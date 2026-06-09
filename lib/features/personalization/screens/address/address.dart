import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gumballzshop/features/personalization/screens/address/widgets/single_address.dart';
import 'package:iconsax/iconsax.dart';
import 'package:gumballzshop/common/widgets/appBar/appbar.dart';
import 'package:gumballzshop/features/personalization/screens/address/add_new_address.dart'; // Đảm bảo import đúng file thêm địa chỉ mới
import 'package:gumballzshop/utils/constants/colors.dart';
import 'package:gumballzshop/utils/constants/sizes.dart';

class UserAddressScreen extends StatelessWidget {
  const UserAddressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      /// --- Thanh AppBar tiêu đề trang có nút quay lại cố định phía trên
      appBar: const GAppBar(
        showBackArrow: true,
        title: Text('Addresses'), // Style headlineSmall sẽ tự động được áp dụng thông qua cấu hình AppBar gốc của bạn
      ), // GAppBar

      /// --- Thân trang chứa danh sách các địa chỉ đã lưu (Body)
      body: const SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(GSizes.defaultSpace),
          child: Column(
            children: [
              GSingleAddress(selectedAddress: true),
              GSingleAddress(selectedAddress: false),
              GSingleAddress(selectedAddress: true),


            ],
          ), // Column
        ), // Padding
      ), // SingleChildScrollView

      /// --- Nút tròn nổi ở góc dưới bên phải để thêm địa chỉ mới (FloatingActionButton)
      floatingActionButton: FloatingActionButton(
        backgroundColor: GColors.primaryColor,
        onPressed: () => Get.to(() => const AddNewAddressScreen()), // Điều hướng mượt mà sang trang điền thông tin địa chỉ mới
        child: const Icon(Iconsax.add, color: GColors.white),
      ), // FloatingActionButton
    ); // Scaffold
  }
}