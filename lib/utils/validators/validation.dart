class GValidator {
  GValidator._(); // Ngăn việc tạo instance của utility class

  /// -- 1. Kiểm tra văn bản rỗng thông thường (Họ tên, Địa chỉ, Danh mục...)
  static String? validateEmptyText(String? fieldName, String? value) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName is required.';
    }
    return null;
  }

  /// -- 2. Kiểm tra định dạng Email (Đã tối ưu RegExp chuẩn quốc tế)
  static String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Email is required.';
    }

    // Regular Expression chuẩn và bao quát hơn cho Email
    final emailRegExp = RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');

    if (!emailRegExp.hasMatch(value.trim())) {
      return 'Invalid email address.';
    }

    return null;
  }

  /// -- 3. Kiểm tra độ bảo mật của Mật khẩu (Password)
  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required.';
    }

    // Kiểm tra độ dài tối thiểu
    if (value.length < 6) {
      return 'Password must be at least 6 characters long.';
    }

    // Kiểm tra chữ hoa
    if (!value.contains(RegExp(r'[A-Z]'))) {
      return 'Password must contain at least one uppercase letter.';
    }

    // Kiểm tra chữ số
    if (!value.contains(RegExp(r'[0-9]'))) {
      return 'Password must contain at least one number.';
    }

    // Kiểm tra ký tự đặc biệt
    if (!value.contains(RegExp(r'[!@#\$%^&*(),.?":{}|<>]'))) {
      return 'Password must contain at least one special character.';
    }

    return null;
  }

  /// -- 4. Kiểm tra số điện thoại (Đã điều chỉnh phù hợp với định dạng Việt Nam / Quốc tế)
  static String? validatePhoneNumber(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Phone number is required.';
    }

    // Lọc sạch khoảng trắng, dấu gạch ngang nếu có
    final cleanValue = value.replaceAll(RegExp(r'\s+|-'), '');

    // RegExp kiểm tra số điện thoại từ 10 đến 11 chữ số (phù hợp cả định dạng Việt Nam lẫn Mỹ)
    final phoneRegExp = RegExp(r'^\d{10,11}$');

    if (!phoneRegExp.hasMatch(cleanValue)) {
      return 'Invalid phone number format (10-11 digits required).';
    }

    return null;
  }
}