import 'package:get_storage/get_storage.dart';

class GLocalStorage {
  // 1. Tạo một instance static duy nhất của class (Singleton)
  static final GLocalStorage _instance = GLocalStorage._internal();

  // 2. Factory constructor luôn trả về instance duy nhất đã tạo ở trên
  factory GLocalStorage() {
    return _instance;
  }

  // 3. Private constructor nội bộ dùng để khởi tạo class
  GLocalStorage._internal();

  // Khởi tạo instance của GetStorage
  final _storage = GetStorage();

  /// -- Hàm generic để lưu dữ liệu vào bộ nhớ (Hỗ trợ mọi kiểu dữ liệu)
  Future<void> saveData<T>(String key, T value) async {
    await _storage.write(key, value);
  }

  /// -- Hàm generic để đọc dữ liệu từ bộ nhớ theo Key
  T? readData<T>(String key) {
    return _storage.read<T>(key);
  }

  /// -- Hàm xóa một dữ liệu cụ thể theo Key
  Future<void> removeData(String key) async {
    await _storage.remove(key);
  }

  /// -- Hàm xóa toàn bộ dữ liệu có trong bộ nhớ cục bộ
  Future<void> clearAll() async {
    await _storage.erase();
  }
}