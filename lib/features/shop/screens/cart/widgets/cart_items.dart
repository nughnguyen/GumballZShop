import 'package:flutter/material.dart';
import '../../../../../common/widgets/products/cart/add_remove_button.dart';
import '../../../../../common/widgets/products/cart/cart_item.dart'; // Đã thêm import này để nhận diện GCartItem
import '../../../../../common/widgets/texts/product_price_text.dart';
import '../../../../../utils/constants/sizes.dart';

class GCartItems extends StatelessWidget {
  // Đfont SỬA: Bổ sung cú pháp đóng constructor chuẩn chỉnh
  const GCartItems({super.key, this.showAddRemoveButtons = true});

  final bool showAddRemoveButtons;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: 5,
      separatorBuilder: (_, __) => const SizedBox(height: GSizes.spaceBtwSections),
      itemBuilder: (_, index) => Column(
        children: [
          /// 2.1 Khối thông tin chi tiết sản phẩm (Ảnh, Tên, Thuộc tính)
          const GCartItem(),
          if(showAddRemoveButtons)SizedBox(height: GSizes.spaceBtwItems),

          /// 2.2 Hàng điều khiển: Nút Tăng/Giảm số lượng & Hiển thị tổng giá tiền
          if(showAddRemoveButtons)Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  // Căn chỉnh thẳng hàng với phần chữ của GCartItem bên trên
                  const SizedBox(width: 70),

                  /// Gọi Widget tăng giảm số lượng gọn gàng
                  const GProductQuantityWithAddRemoveButton(),
                ],
              ),

              /// Tổng giá tiền của sản phẩm (Product Price)
              const GProductPriceText(price: '350'),
            ],
          ),
        ],
      ),
    ); // Đfont SỬA: Đóng ngoặc chuẩn xác cho ListView và loại bỏ các thẻ đóng thừa của file cũ
  }
}