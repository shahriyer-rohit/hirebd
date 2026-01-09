import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:hire_bd/models/category_model.dart';
import 'package:hire_bd/models/provider_model.dart';

class DataService {
  static List<CategoryModel> _categories = [];
  static List<ProviderModel> _providers = [];
  static bool _isLoaded = false;

  static Future<void> loadData() async {
    if (_isLoaded) return;

    try {
      final catRaw = await rootBundle.loadString('assets/json/categories.json');
      final provRaw = await rootBundle.loadString('assets/json/providers.json');

      _categories = (jsonDecode(catRaw) as List<dynamic>)
          .map((e) => CategoryModel.fromMap(e as Map<String, dynamic>))
          .toList();

      _providers = (jsonDecode(provRaw) as List<dynamic>)
          .map((e) => ProviderModel.fromMap(e as Map<String, dynamic>))
          .toList();

      _isLoaded = true;
    } catch (e) {
      throw Exception('Failed to load data: $e');
    }
  }

  static List<CategoryModel> getCategories() => _categories;
  static List<ProviderModel> getProviders() => _providers;

  static List<ProviderModel> getProvidersByCategory(String categoryId) {
    final filtered = _providers.where((p) => p.categoryId == categoryId).toList();
    filtered.sort((a, b) => b.rating.compareTo(a.rating));
    return filtered;
  }

  static List<ProviderModel> searchProviders(String query) {
    if (query.isEmpty) return _providers;
    final lowerQuery = query.toLowerCase();
    return _providers.where((provider) {
      if (provider.name.toLowerCase().contains(lowerQuery)) return true;
      if (provider.serviceName.toLowerCase().contains(lowerQuery)) return true;
      final category = _categories.firstWhere(
        (cat) => cat.id == provider.categoryId,
        orElse: () => CategoryModel(id: '', name: '', icon: '', color: ''),
      );
      if (category.name.toLowerCase().contains(lowerQuery)) return true;
      return false;
    }).toList();
  }

  static CategoryModel? getCategoryById(String categoryId) {
    try {
      return _categories.firstWhere((cat) => cat.id == categoryId);
    } catch (e) {
      return null;
    }
  }

  static Future<void> reloadData() async {
    _isLoaded = false;
    await loadData();
  }
}
