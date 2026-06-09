import 'package:flutter/material.dart';
import 'package:gumballzshop/common/widgets/custom_shapes/containers/circular_container.dart';
import 'package:gumballzshop/utils/constants/colors.dart';

import '../curved_edges/curved_edges_widget.dart';

class GPrimaryHeaderContainer extends StatelessWidget {
  const GPrimaryHeaderContainer({
    super.key,
    required this.child,
  });

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return GCurvedEdgeWidget(
      child: Container(
        color: GColors.primaryColor,

        /// -- [size.isFinite]: is not true] Error -> Xem hướng dẫn sửa lỗi thiết kế trong file README.md tại [DESIGN ERRORS] # 1
        /// Nếu gặp lỗi sập layout do tràn bộ đệm kích thước vô hạn khi bọc Column bên trong child,
        /// đó là do Stack cố phình to ra theo trục dọc. Việc bọc Stack/child vào cấu trúc Container này đã được tối ưu.
        child: Stack(
          children: [
            /// -- Các hình tròn trang trí nền (Background Custom Shapes)
            Positioned(
              top: -150,
              right: -250,
              child: GCircularContainer(
                backgroundColor: GColors.textWhite.withValues(alpha: 0.1),
              ),
            ), // Positioned
            Positioned(
              top: 100,
              right: -300,
              child: GCircularContainer(
                backgroundColor: GColors.textWhite.withValues(alpha: 0.1),
              ),
            ), // Positioned

            /// Nội dung chính được truyền từ ngoài vào (Ví dụ: Thanh tìm kiếm, AppBar, Categories...)
            child,
          ],
        ), // Stack
      ), // Container
    ); // GCurvedEdgesWidget
  }
}