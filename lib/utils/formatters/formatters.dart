import 'package:intl/intl.dart';

class GFormatter {
  GFormatter._(); // Ngăn việc tạo instance của utility class

  // 1. Định dạng Ngày tháng (dd-MMM-yyyy)
  static String formatDate(DateTime? date) {
    date ??= DateTime.now();
    return DateFormat('dd-MMM-yyyy').format(date);
  }

  // 2. Định dạng Tiền tệ (Mặc định: vi_VN cho tiền Việt, hoặc en_US cho Đô-la)
  static String formatCurrency(double amount) {
    // Bạn có thể đổi locale sang 'vi_VN' và symbol sang '₫' nếu làm app Việt Nam nhé
    return NumberFormat.currency(locale: 'vi_VN', symbol: '₫').format(amount);
  }

  // 3. Định dạng Số điện thoại nội địa (10 hoặc 11 số)
  static String formatPhoneNumber(String phoneNumber) {
    // Loại bỏ toàn bộ ký tự không phải số trước khi xử lý
    final digitsOnly = phoneNumber.replaceAll(RegExp(r'\D'), '');

    if (digitsOnly.length == 10) {
      return '(${digitsOnly.substring(0, 3)}) ${digitsOnly.substring(3, 6)}-${digitsOnly.substring(6)}';
    } else if (digitsOnly.length == 11) {
      return '(${digitsOnly.substring(0, 4)}) ${digitsOnly.substring(4, 7)}-${digitsOnly.substring(7)}';
    }

    return phoneNumber; // Trả về chuỗi gốc nếu không khớp độ dài
  }

  // 4. Định dạng Số điện thoại Quốc tế (Đã tối ưu và fix bug vòng lặp vô hạn)
  static String internationalFormatPhoneNumber(String phoneNumber) {
    // Loại bỏ ký tự không phải số
    var digitsOnly = phoneNumber.replaceAll(RegExp(r'\D'), '');

    if (digitsOnly.length < 3) return phoneNumber;

    // Trích xuất mã quốc gia (2 số đầu)
    String countryCode = '+${digitsOnly.substring(0, 2)}';
    digitsOnly = digitsOnly.substring(2);

    final formattedNumber = StringBuffer();
    formattedNumber.write('($countryCode) ');

    int i = 0;
    while (i < digitsOnly.length) {
      int groupLength = 2;

      // Định dạng kiểu Mỹ nếu mã quốc gia là +1 (Cần xử lý chuẩn chuỗi số đầu)
      if (i == 0 && countryCode == '(+1)') {
        groupLength = 3;
      }

      int end = i + groupLength;

      // Ngăn chặn lỗi RangeError nếu phần số còn lại ngắn hơn groupLength
      if (end > digitsOnly.length) {
        end = digitsOnly.length;
      }

      formattedNumber.write(digitsOnly.substring(i, end));

      if (end < digitsOnly.length) {
        formattedNumber.write(' ');
      }

      i = end; // Di chuyển con trỏ i một cách an toàn
    }

    return formattedNumber.toString();
  }
}