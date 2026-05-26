import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class GHelperFunctions {
  GHelperFunctions._(); // Ngăn việc tạo instance của một helper class

  // 1. Lấy mã màu Color từ chuỗi String nhập vào (Đã tối ưu bằng Map thay vì chuỗi if-else dài)
  static Color? getColor(String value) {
    final Map<String, Color> colorMap = {
      'green': Colors.green,
      'red': Colors.red,
      'blue': Colors.blue,
      'pink': Colors.pink,
      'grey': Colors.grey,
      'purple': Colors.purple,
      'black': Colors.black,
      'white': Colors.white,
      'yellow': Colors.yellow,
      'orange': Colors.deepOrange,
      'brown': Colors.brown,
      'teal': Colors.teal,
      'indigo': Colors.indigo,
    };

    // Chuyển về chữ thường để tránh lỗi viết hoa/viết thường khi so sánh
    return colorMap[value.trim().toLowerCase()];
  }

  // 2. Hiển thị thông báo nhanh (SnackBar)
  static void showSnackBar(String message) {
    ScaffoldMessenger.of(Get.context!).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  // 3. Hiển thị hộp thoại Cảnh báo (AlertDialog)
  static void showAlert(String title, String message) {
    showDialog(
      context: Get.context!,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(title),
          content: Text(message),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }

  // 4. Chuyển màn hình (Navigation)
  static void navigateToScreen(BuildContext context, Widget screen) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => screen),
    );
  }

  // 5. Cắt ngắn chuỗi văn bản nếu quá dài và thêm dấu "..."
  static String truncateText(String text, int maxLength) {
    if (text.length <= maxLength) {
      return text;
    }
    return '${text.substring(0, maxLength)}...';
  }

  // 6. Kiểm tra xem ứng dụng có đang ở chế độ nền tối (Dark Mode) không
  static bool isDarkMode(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark;
  }

  // 7. Các hàm lấy thông tin kích thước màn hình hệ thống (Đã đồng bộ sang BuildContext an toàn)
  static Size screenSize(BuildContext context) => MediaQuery.of(context).size;
  static double screenHeight(BuildContext context) => MediaQuery.of(context).size.height;
  static double screenWidth(BuildContext context) => MediaQuery.of(context).size.width;

  // 8. Định dạng Ngày tháng năm theo chuỗi định dạng tùy chỉnh
  static String getFormattedDate(DateTime date, {String format = 'dd MMM yyyy'}) {
    return DateFormat(format).format(date);
  }

  // 9. Loại bỏ các phần tử trùng lặp trong một Danh sách (List)
  static List<T> removeDuplicates<T>(List<T> list) {
    return list.toSet().toList();
  }

  // 10. Gom các Widget con thành từng dòng (Row) dựa trên số lượng cột chỉ định (rowSize)
  static List<Widget> wrapWidgets(List<Widget> widgets, int rowSize) {
    final wrappedList = <Widget>[];
    for (var i = 0; i < widgets.length; i += rowSize) {
      final rowChildren = widgets.sublist(
        i,
        i + rowSize > widgets.length ? widgets.length : i + rowSize,
      );
      wrappedList.add(Row(children: rowChildren));
    }
    return wrappedList;
  }
}