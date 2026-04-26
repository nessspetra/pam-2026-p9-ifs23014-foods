import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../core/constants/api_constants.dart';

class FoodService {
  // 1. Mengambil riwayat makanan (Public/No Token needed based on your backend)
  static Future<Map<String, dynamic>> getFoods(int page) async {
    final response = await http.get(
      Uri.parse("${ApiConstants.foods}?page=$page&per_page=10"),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception("Gagal mengambil data makanan");
    }
  }

  // 2. Generate makanan baru (WAJIB mengirim Token JWT)
  static Future<void> generateFood(String theme, int total, String token) async {
    final response = await http.post(
      Uri.parse(ApiConstants.generate),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token", // Menambahkan header Authorization
      },
      body: jsonEncode({
        "theme": theme,
        "total": total
      }),
    );

    if (response.statusCode != 200) {
      // Jika error 401, berarti token tidak valid atau expired
      if (response.statusCode == 401) {
        throw Exception("Sesi habis, silakan login kembali");
      }
      throw Exception("Gagal generate rekomendasi makanan");
    }
  }
}