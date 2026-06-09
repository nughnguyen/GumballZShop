import 'package:flutter/material.dart';
import 'package:gumballzshop/common/widgets/appBar/appbar.dart';
import 'package:gumballzshop/features/shop/screens/order/widgets/orders_list.dart'; // Import file danh sách đơn hàng con
import 'package:gumballzshop/utils/constants/sizes.dart';

class OrderScreen extends StatelessWidget {
  const OrderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      /// --- 1. Thanh AppBar tiêu đề trang (My Orders) có tích hợp nút Back cố định phía trên
      appBar: const GAppBar(
        showBackArrow: true,
        title: Text('My Orders'), // Thuộc tính headlineSmall tự động áp dụng qua cấu hình GAppBar gốc của bạn
      ), // GAppBar

      /// --- 2. Thân trang chứa danh sách các thẻ đơn hàng (Body)
      /// LƯU Ý: Đã xóa từ khóa 'const' trước Padding vì widget con GOrderListItems() sẽ nhận dữ liệu động sau này
      body: const Padding(
        padding: EdgeInsets.all(GSizes.defaultSpace),

        /// Gọi khối danh sách đơn hàng đã tách biệt (Đồng bộ sang tiền tố G)
        child: GOrderListItems(),
      ), // Padding
    ); // Scaffold
  }
}