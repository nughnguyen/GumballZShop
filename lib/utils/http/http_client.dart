import 'dart:convert';
import 'package:http/http.dart' as http;

class GHttpHelper {
  GHttpHelper._(); // Ngăn việc tạo instance của utility class

  static const String _baseUrl = 'https://your-api-base-url.com'; // Thay thế bằng API Base URL của bạn

  // Headers mặc định cho các yêu cầu gửi lên API
  static const Map<String, String> _headers = {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };

  /// -- Helper method phục vụ GET request
  static Future<Map<String, dynamic>> get(String endpoint) async {
    final response = await http.get(
      Uri.parse('$_baseUrl/$endpoint'),
      headers: _headers,
    );
    return _handleResponse(response);
  }

  /// -- Helper method phục vụ POST request
  static Future<Map<String, dynamic>> post(String endpoint, dynamic data) async {
    final response = await http.post(
      Uri.parse('$_baseUrl/$endpoint'),
      headers: _headers,
      body: json.encode(data),
    );
    return _handleResponse(response);
  }

  /// -- Helper method phục vụ PUT request
  static Future<Map<String, dynamic>> put(String endpoint, dynamic data) async {
    final response = await http.put(
      Uri.parse('$_baseUrl/$endpoint'),
      headers: _headers,
      body: json.encode(data),
    );
    return _handleResponse(response);
  }

  /// -- Helper method phục vụ DELETE request
  static Future<Map<String, dynamic>> delete(String endpoint) async {
    final response = await http.delete(
      Uri.parse('$_baseUrl/$endpoint'),
      headers: _headers,
    );
    return _handleResponse(response);
  }

  /// -- Xử lý phản hồi từ HTTP Response (Đã tối ưu dải mã trạng thái thành công)
  static Map<String, dynamic> _handleResponse(http.Response response) {
    // Các mã trạng thái nằm trong khoảng 200 - 299 đều là thành công
    if (response.statusCode >= 200 && response.statusCode < 300) {
      if (response.body.isEmpty) {
        return <String, dynamic>{}; // Trả về Map rỗng nếu gặp mã 204 (No Content)
      }
      return json.decode(response.body) as Map<String, dynamic>;
    } else {
      throw Exception('Failed to load data: ${response.statusCode} - ${response.reasonPhrase}');
    }
  }
}