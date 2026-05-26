import 'package:flutter/foundation.dart'; // Bắt buộc import thêm thư viện này để dùng kDebugMode
import 'package:logger/logger.dart';

class GLoggerHelper {
  GLoggerHelper._(); // Ngăn việc tạo instance của utility class

  // Khởi tạo đối tượng Logger với cấu hình PrettyPrinter để hiển thị log có màu sắc và khung viền đẹp mắt
  static final Logger _logger = Logger(
    printer: PrettyPrinter(
      methodCount: 2, // Số lượng dòng trong stack trace được hiển thị khi gọi log
      errorMethodCount: 8, // Số lượng dòng stack trace khi có lỗi xảy ra
      lineLength: 120, // Chiều rộng của đường kẻ khung log
      colors: true, // Bật màu sắc cho log (giúp phân biệt các cấp độ log trên console)
      printEmojis: true, // Hiển thị kèm emoji (icon) đại diện cho từng cấp độ log
      dateTimeFormat: DateTimeFormat.dateAndTime, // Hiển thị thời gian cụ thể lúc ghi log
    ),

    // =========================================================================
    // HƯỚNG DẪN CẤU HÌNH LEVEL KHI RELEASE:
    // =========================================================================

    // CHẾ ĐỘ 1: TỰ ĐỘNG (KHUYÊN DÙNG) - Tự bật khi code (Debug) và tự tắt sạch khi xuất bản app (Release)
    level: kDebugMode ? Level.debug : Level.off,

    // CHẾ ĐỘ 2: THỦ CÔNG (Nếu bạn muốn tự tay đóng/mở comment khi làm app)
    // --- [BẬT KHI CODE] Bỏ comment dòng dưới, comment dòng Level.off lại:
    // level: Level.debug,
    // --- [TẮT KHI RELEASE] Bỏ comment dòng dưới, comment dòng Level.debug lại:
    // level: Level.off,

    // =========================================================================
  );

  /// -- Log thông tin phục vụ Debug (Mã lỗi, giá trị biến tạm...)
  static void debug(String message) => _logger.d(message);

  /// -- Log thông tin thông thường (Luồng chạy thành công, chuyển màn hình...)
  static void info(String message) => _logger.i(message);

  /// -- Log cảnh báo (Các trường hợp có nguy cơ gây lỗi hoặc không tối ưu)
  static void warning(String message) => _logger.w(message);

  /// -- Log lỗi nghiêm trọng (Các khối try-catch, crash hệ thống)
  static void error(String message, [dynamic error]) {
    _logger.e(
      message,
      error: error,
      stackTrace: StackTrace.current, // Ghi lại dấu vết dòng code chính xác gây ra lỗi
    );
  }
}