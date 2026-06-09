import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import '../../../../../utils/constants/sizes.dart';

class GProfileMenu extends StatelessWidget {
  const GProfileMenu({
    super.key,
    this.icon = Iconsax.arrow_right_34,
    required this.onPressed,
    required this.title,
    required this.value,
  });

  final IconData icon;
  final VoidCallback onPressed;
  final String title, value;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: GSizes.spaceBtwItems / 1.5),
        // Đfont SỬA: Row bây giờ nằm gọn gàng bên trong làm child của Padding
        child: Row(
          children: [
            /// 1. Cột hiển thị tiêu đề mục (Ví dụ: Name, Username, Email, UID...)
            Expanded(
              flex: 3,
              child: Text(
                title, // Đfont SỬA: Thay thế chữ 'Name' cố định bằng biến title động
                style: Theme.of(context).textTheme.bodySmall,
                overflow: TextOverflow.ellipsis,
              ),
            ),

            /// 2. Cột hiển thị giá trị cụ thể của thông tin người dùng
            Expanded(
              flex: 5,
              child: Text(
                value, // Đfont SỬA: Thay thế chữ 'QuocHung' cố định bằng biến value động
                style: Theme.of(context).textTheme.bodyMedium,
                overflow: TextOverflow.ellipsis,
              ),
            ),

            /// 3. Biểu tượng mũi tên trỏ sang phải báo hiệu có thể nhấn vào để chỉnh sửa
            Expanded(
              child: Icon(
                icon, // Đfont SỬA: Thay thế cứng Iconsax bằng biến icon động từ constructor
                size: 18,
              ),
            ),
          ],
        ),
      ),
    ); // Đfont SỬA: Đóng ngoặc chuẩn xác cho GestureDetector
  }
}