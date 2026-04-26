import 'package:flutter/material.dart';
import '../data/models/food_model.dart';
import '../data/services/food_service.dart';

class FoodProvider extends ChangeNotifier {
  List<FoodModel> foods = [];
  int page = 1;
  bool isLoading = false;
  bool hasMore = true;
  bool isGenerating = false;

  // Variabel untuk menampung token access
  String? _token;

  // Fungsi untuk menset token setelah login berhasil
  void setToken(String token) {
    _token = token;
    notifyListeners();
  }

  Future<void> fetchFoods() async {
    if (isLoading || !hasMore) return;

    isLoading = true;
    notifyListeners();

    try {
      final result = await FoodService.getFoods(page);
      List data = result["data"];

      if (data.isEmpty) {
        hasMore = false;
      } else {
        foods.addAll(
          data.map((e) => FoodModel.fromJson(e)).toList(),
        );
        page++;
      }
    } catch (e) {
      debugPrint("Error fetching foods: $e");
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> generate(String theme, int total) async {
    // Pastikan token tersedia sebelum generate
    if (_token == null) {
      debugPrint("Error: Token tidak ditemukan. Silakan login.");
      return;
    }

    isGenerating = true;
    notifyListeners();

    try {
      // Mengirim theme, total, dan token ke service
      await FoodService.generateFood(theme, total, _token!);

      // Reset list untuk menampilkan data terbaru di paling atas
      foods.clear();
      page = 1;
      hasMore = true;

      await fetchFoods();
    } catch (e) {
      debugPrint("Error generating foods: $e");
    } finally {
      isGenerating = false;
      notifyListeners();
    }
  }
}