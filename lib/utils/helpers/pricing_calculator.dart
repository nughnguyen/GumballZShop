class GPricingCalculator {
  GPricingCalculator._(); // Ngăn việc tạo instance của utility class

  /// -- Tính tổng giá tiền (Giá sản phẩm + Thuế + Phí vận chuyển)
  static double calculateTotalPrice(double productPrice, String location) {
    double taxRate = getTaxRateForLocation(location);
    double taxAmount = productPrice * taxRate;
    double shippingCost = getShippingCost(location);

    return productPrice + taxAmount + shippingCost;
  }

  /// -- Tính và trả về chuỗi định dạng của phí vận chuyển
  static String calculateShippingCost(double productPrice, String location) {
    double shippingCost = getShippingCost(location);
    return shippingCost.toStringAsFixed(2);
  }

  /// -- Tính và trả về chuỗi định dạng của tiền thuế
  static String calculateTax(double productPrice, String location) {
    double taxRate = getTaxRateForLocation(location);
    double taxAmount = productPrice * taxRate;
    return taxAmount.toStringAsFixed(2);
  }

  /// -- Lấy tỷ lệ thuế theo từng khu vực / vị trí
  static double getTaxRateForLocation(String location) {
    // Tra cứu tỷ lệ thuế từ database hoặc API theo vị trí (đang để mặc định 10%)
    return 0.10;
  }

  /// -- Lấy phí vận chuyển theo từng khu vực / vị trí
  static double getShippingCost(String location) {
    // Tính toán phí vận chuyển dựa trên khoảng cách, khối lượng, API (đang để mặc định $5)
    return 5.00;
  }

  /// -- Tính tổng tiền của toàn bộ giỏ hàng (Đã mở khóa và tối ưu cú pháp)
  static double calculateCartTotal(CartModel cart) {
    return cart.items.fold(0.0, (previousPrice, item) => previousPrice + (item.price ?? 0.0));
  }
}

/// Khai báo lớp mô phỏng cấu trúc CartModel để hàm calculateCartTotal không bị báo đỏ
class CartModel {
  final List<CartItemModel> items;
  CartModel({required this.items});
}

class CartItemModel {
  final double? price;
  CartItemModel({this.price});
}