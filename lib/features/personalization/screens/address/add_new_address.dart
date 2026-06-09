import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:gumballzshop/common/widgets/appBar/appbar.dart';
import 'package:gumballzshop/utils/constants/sizes.dart';

class AddNewAddressScreen extends StatelessWidget {
  const AddNewAddressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      /// --- Thanh AppBar tiêu đề trang có nút quay lại cố định phía trên
      appBar: const GAppBar(
        showBackArrow: true,
        title: Text('Add new Address'),
      ), // GAppBar

      /// --- Thân trang chứa Form điền thông tin địa chỉ
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(GSizes.defaultSpace),
          child: Form(
            child: Column(
              children: [
                /// 1. Ô nhập Họ và Tên (Name)
                TextFormField(
                  decoration: const InputDecoration(
                    prefixIcon: Icon(Iconsax.user),
                    labelText: 'Name',
                  ),
                ),
                const SizedBox(height: GSizes.spaceBtwInputFields),

                /// 2. Ô nhập Số điện thoại (Phone Number)
                TextFormField(
                  decoration: const InputDecoration(
                    prefixIcon: Icon(Iconsax.mobile),
                    labelText: 'Phone Number',
                  ),
                ),
                const SizedBox(height: GSizes.spaceBtwInputFields),

                /// 3. Khối Row song song: Ô nhập Số nhà/Tên đường và Ô nhập Mã bưu điện (Zip Code)
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        decoration: const InputDecoration(
                          prefixIcon: Icon(Iconsax.building_3),
                          labelText: 'Street',
                        ),
                      ),
                    ),
                    const SizedBox(width: GSizes.spaceBtwInputFields),
                    Expanded(
                      child: TextFormField(
                        decoration: const InputDecoration(
                          prefixIcon: Icon(Iconsax.code),
                          labelText: 'Postal Code',
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: GSizes.spaceBtwInputFields),

                /// 4. Khối Row song song: Ô nhập Thành phố và Ô nhập Tỉnh/Khu vực
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        decoration: const InputDecoration(
                          prefixIcon: Icon(Iconsax.building),
                          labelText: 'City',
                        ),
                      ),
                    ),
                    const SizedBox(width: GSizes.spaceBtwInputFields),
                    Expanded(
                      child: TextFormField(
                        decoration: const InputDecoration(
                          prefixIcon: Icon(Iconsax.activity),
                          labelText: 'State',
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: GSizes.spaceBtwInputFields),

                /// 5. Ô nhập Quốc gia (Country)
                TextFormField(
                  decoration: const InputDecoration(
                    prefixIcon: Icon(Iconsax.global),
                    labelText: 'Country',
                  ),
                ),
                const SizedBox(height: GSizes.spaceBtwSections),

                /// 6. Nút Lưu địa chỉ (Save Button) full width ở đáy form
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {},
                    child: const Text('Save'),
                  ),
                ),
              ],
            ), // Column
          ), // Form
        ), // Padding
      ), // SingleChildScrollView
    ); // Scaffold
  }
}