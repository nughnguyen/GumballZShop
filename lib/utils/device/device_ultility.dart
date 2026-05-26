import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher_string.dart';

class GDeviceUtils {
  GDeviceUtils._(); // Khởi tạo private constructor để ngăn việc tạo instance của utility class

  // 1. Ẩn bàn phím ảo
  static void hideKeyboard(BuildContext context) {
    FocusScope.of(context).requestFocus(FocusNode());
  }

  // 2. Đổi màu thanh trạng thái (Status Bar)
  static Future<void> setStatusBarColor(Color color) async {
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(statusBarColor: color),
    );
  }

  // 3. Kiểm tra màn hình NGANG (Đã tối ưu theo cách bạn chọn)
  static bool isLandscapeOrientation(BuildContext context) {
    return MediaQuery.of(context).orientation == Orientation.landscape;
  }

  // 4. Kiểm tra màn hình DỌC (Đã tối ưu theo cách bạn chọn)
  static bool isPortraitOrientation(BuildContext context) {
    return MediaQuery.of(context).orientation == Orientation.portrait;
  }

  // 5. Bật/Tắt chế độ toàn màn hình
  static void setFullScreen(bool enable) {
    SystemChrome.setEnabledSystemUIMode(
      enable ? SystemUiMode.immersiveSticky : SystemUiMode.edgeToEdge,
    );
  }

  // 6. Các hàm lấy kích thước màn hình (Đã đồng bộ hóa dùng BuildContext của hệ thống)
  static double getScreenHeight(BuildContext context) => MediaQuery.of(context).size.height;
  static double getScreenWidth(BuildContext context) => MediaQuery.of(context).size.width;
  static double getPixelRatio(BuildContext context) => MediaQuery.of(context).devicePixelRatio;
  static double getStatusBarHeight(BuildContext context) => MediaQuery.of(context).padding.top;

  // 7. Chiều cao thanh điều hướng dưới và thanh công cụ trên
  static double getBottomNavigationBarHeight() => kBottomNavigationBarHeight;
  static double getAppBarHeight() => kToolbarHeight;

  // 8. Các hàm xử lý Bàn phím ảo
  static double getKeyboardHeight(BuildContext context) => MediaQuery.of(context).viewInsets.bottom;
  static bool isKeyboardVisible(BuildContext context) => MediaQuery.of(context).viewInsets.bottom > 0;

  // 9. Kiểm tra thiết bị vật lý thực tế (không phải máy ảo)
  static Future<bool> isPhysicalDevice() async {
    return defaultTargetPlatform == TargetPlatform.android || defaultTargetPlatform == TargetPlatform.iOS;
  }

  // 10. Kích hoạt rung thiết bị
  static void vibrate(Duration duration) {
    HapticFeedback.vibrate();
    Future.delayed(duration, () => HapticFeedback.vibrate());
  }

  // 11. Khóa/Cố định hướng xoay màn hình mong muốn
  static Future<void> setPreferredOrientations(List<DeviceOrientation> orientations) async {
    await SystemChrome.setPreferredOrientations(orientations);
  }

  // 12. Ẩn / Hiện thanh trạng thái (Status Bar)
  static void hideStatusBar() {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual, overlays: []);
  }

  static void showStatusBar() {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual, overlays: SystemUiOverlay.values);
  }

  // 13. Kiểm tra kết nối Internet thực tế
  static Future<bool> hasInternetConnection() async {
    try {
      final result = await InternetAddress.lookup('example.com');
      return result.isNotEmpty && result[0].rawAddress.isNotEmpty;
    } on SocketException catch (_) {
      return false;
    }
  }

  // 14. Kiểm tra hệ điều hành nền tảng
  static bool isIOS() => Platform.isIOS;
  static bool isAndroid() => Platform.isAndroid;

  // 15. Mở liên kết URL bên ngoài ứng dụng (Đã tối ưu kiểu dữ liệu void thành Future<void>)
  static Future<void> launchUrl(String url) async {
    if (await canLaunchUrlString(url)) {
      await launchUrlString(url);
    } else {
      throw 'Could not launch $url';
    }
  }
}