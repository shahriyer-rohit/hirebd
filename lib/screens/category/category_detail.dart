import 'package:flutter/material.dart';
import 'package:hire_bd/models/category_model.dart';
import 'package:hire_bd/models/provider_model.dart';
import 'package:hire_bd/utils/sample_data.dart';
import '../../widgets/provider_card.dart';

class CategoryDetailPage extends StatefulWidget {
  const CategoryDetailPage({super.key});

  @override
  State<CategoryDetailPage> createState() => _CategoryDetailPageState();
}

class _CategoryDetailPageState extends State<CategoryDetailPage> {
  void openProvider(ProviderModel provider) {
    Navigator.of(context).pushNamed('/provider', arguments: provider);
  }

  @override
  Widget build(BuildContext context) {
    final category = ModalRoute.of(context)?.settings.arguments as CategoryModel?;
    final color = parseColor(category?.color);
    final visibleProviders = providers.where((provider) => provider.categoryId == category?.id).toList();

    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: Text(category?.name ?? 'Category'),
        backgroundColor: color,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Column(
        children: [
          buildHeader(category, color, visibleProviders.length),
          Expanded(
            child: visibleProviders.isEmpty
                ? const Center(child: Text('No providers found in this category'))
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    itemCount: visibleProviders.length,
                    itemBuilder: (context, index) {
                      final provider = visibleProviders[index];
                      return ProviderCard(
                        provider: provider,
                        onTap: () => openProvider(provider),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.of(context).pushNamed('/post-job', arguments: category),
        backgroundColor: color,
        label: const Text('Post a Job'),
        icon: const Icon(Icons.add),
      ),
    );
  }

  Widget buildHeader(CategoryModel? category, Color color, int providerCount) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: color,
        borderRadius: const BorderRadius.vertical(bottom: Radius.circular(30)),
      ),
      child: Column(
        children: [
          const Icon(Icons.category, size: 64, color: Colors.white),
          const SizedBox(height: 16),
          Text(
            category?.name ?? 'Category',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '$providerCount providers available',
            style: const TextStyle(color: Colors.white70),
          ),
        ],
      ),
    );
  }

  Color parseColor(String? colorText) {
    if (colorText == null || colorText.isEmpty) return Colors.blue;

    try {
      final hex = colorText.replaceAll('#', '');
      if (hex.length == 6) {
        return Color(int.parse('0xFF$hex'));
      }
    } catch (_) {
      return Colors.blue;
    }

    return Colors.blue;
  }
}

