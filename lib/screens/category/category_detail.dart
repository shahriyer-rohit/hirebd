import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hire_bd/controllers/category_controller.dart';
import '../../widgets/provider_card.dart';

class CategoryDetailPage extends StatelessWidget {
  const CategoryDetailPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final CategoryController categoryController = Get.put(CategoryController());
    
    final args = Get.arguments as Map<String, dynamic>?;
    final categoryId = args?['categoryId'] as String?;
    final categoryName = args?['categoryName'] as String?;
    final categoryColor = args?['categoryColor'] as String?;
    
    if (categoryId != null) {
      categoryController.selectCategory(categoryId);
    }

    final color = _parseColor(categoryColor);

    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: Text(categoryName ?? 'Category'),
        backgroundColor: color,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: color,
              borderRadius: const BorderRadius.vertical(
                bottom: Radius.circular(30),
              ),
            ),
            child: Column(
              children: [
                const Icon(Icons.category, size: 64, color: Colors.white),
                const SizedBox(height: 16),
                Text(
                  categoryName ?? 'Category',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Obx(() => Text(
                      '${categoryController.filteredProviders.length} providers available',
                      style: const TextStyle(color: Colors.white70),
                    )),
              ],
            ),
          ),
          Expanded(
            child: Obx(() {
              final providers = categoryController.filteredProviders;

              if (providers.isEmpty) {
                return const Center(
                  child: Text('No providers found in this category'),
                );
              }

              return ListView.builder(
                padding: const EdgeInsets.symmetric(vertical: 16),
                itemCount: providers.length,
                itemBuilder: (context, index) {
                  final provider = providers[index];
                  return ProviderCard(
                    provider: provider,
                    onTap: () => Get.toNamed('/provider', arguments: provider.toMap()),
                  );
                },
              );
            }),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Get.toNamed('/post-job', arguments: {
          'categoryId': categoryId,
          'categoryName': categoryName,
        }),
        backgroundColor: color,
        label: const Text('Post a Job'),
        icon: const Icon(Icons.add),
      ),
    );
  }

  static Color _parseColor(String? colorStr) {
    if (colorStr == null || colorStr.isEmpty) return Colors.blue;
    try {
      final hex = colorStr.replaceAll('#', '');
      if (hex.length == 6) {
        return Color(int.parse('0xFF$hex'));
      }
    } catch (_) {}
    return Colors.blue;
  }
}
