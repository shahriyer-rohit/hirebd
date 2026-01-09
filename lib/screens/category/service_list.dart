import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hire_bd/controllers/category_controller.dart';
import '../../widgets/asset_image.dart';

class ServiceListScreen extends StatelessWidget {
  final String? categoryId;
  final String? categoryName;
  
  const ServiceListScreen({Key? key, this.categoryId, this.categoryName})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    final CategoryController categoryController = Get.put(CategoryController());
    
    if (categoryId != null) {
      categoryController.selectCategory(categoryId);
    }

    return Scaffold(
      appBar: AppBar(title: Text(categoryName ?? 'Services')),
      body: Obx(() {
        final providers = categoryController.filteredProviders;

        if (providers.isEmpty) {
          return const Center(child: Text('No providers found'));
        }

        return ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: providers.length,
          itemBuilder: (ctx, i) {
            final p = providers[i];
            return Card(
              margin: const EdgeInsets.symmetric(vertical: 8),
              child: ListTile(
                leading: RobustImage(
                  fallbackQuery: p.name,
                  width: 48,
                  height: 48,
                ),
                title: Text(p.name),
                subtitle: Text(p.location),
                trailing: Text('⭐ ${p.rating.toStringAsFixed(1)}'),
                onTap: () => Get.toNamed('/provider', arguments: p.toMap()),
              ),
            );
          },
        );
      }),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Get.snackbar('Coming soon', 'Post a job feature'),
        label: const Text('Post a Job'),
        icon: const Icon(Icons.add),
      ),
    );
  }
}
