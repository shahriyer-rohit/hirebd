import 'package:flutter/material.dart';
import 'package:hire_bd/models/category_model.dart';
import 'package:hire_bd/models/provider_model.dart';
import 'package:hire_bd/utils/sample_data.dart';
import '../../widgets/asset_image.dart';

class ServiceListScreen extends StatefulWidget {
  final String? categoryId;
  final String? categoryName;

  const ServiceListScreen({super.key, this.categoryId, this.categoryName});

  @override
  State<ServiceListScreen> createState() => _ServiceListScreenState();
}

class _ServiceListScreenState extends State<ServiceListScreen> {
  CategoryModel? getCategory() {
    final args = ModalRoute.of(context)?.settings.arguments;
    if (args is CategoryModel) return args;
    if (widget.categoryId != null) return findCategory(widget.categoryId!);
    return null;
  }

  void openProvider(ProviderModel provider) {
    Navigator.of(context).pushNamed('/provider', arguments: provider);
  }

  @override
  Widget build(BuildContext context) {
    final category = getCategory();
    final categoryId = category?.id ?? widget.categoryId ?? '';
    final title = category?.name ?? widget.categoryName ?? 'Services';
    final visibleProviders = providers.where((provider) => provider.categoryId == categoryId).toList();

    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: visibleProviders.isEmpty
          ? const Center(child: Text('No providers found'))
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: visibleProviders.length,
              itemBuilder: (context, index) {
                final provider = visibleProviders[index];
                return Card(
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  child: ListTile(
                    leading: RobustImage(
                      fallbackQuery: provider.name,
                      width: 48,
                      height: 48,
                    ),
                    title: Text(provider.name),
                    subtitle: Text(provider.location),
                    trailing: Text('★ ${provider.rating.toStringAsFixed(1)}'),
                    onTap: () => openProvider(provider),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.of(context).pushNamed('/post-job', arguments: category),
        label: const Text('Post a Job'),
        icon: const Icon(Icons.add),
      ),
    );
  }
}

