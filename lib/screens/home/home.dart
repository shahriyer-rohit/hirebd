import 'package:flutter/material.dart';
import 'package:hire_bd/models/category_model.dart';
import 'package:hire_bd/models/provider_model.dart';
import 'package:hire_bd/utils/sample_data.dart';
import '../../widgets/asset_image.dart';
import '../../widgets/provider_card.dart';
import '../../widgets/common_widgets.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController searchTextController = TextEditingController();

  String searchText = '';

  @override
  void dispose() {
    searchTextController.dispose();
    super.dispose();
  }

  List<ProviderModel> getFilteredProviders() {
    if (searchText.trim().isEmpty) return providers;

    final query = searchText.toLowerCase();
    return providers.where((provider) {
      return provider.name.toLowerCase().contains(query) ||
          provider.serviceName.toLowerCase().contains(query) ||
          provider.location.toLowerCase().contains(query);
    }).toList();
  }

  void updateSearch(String value) {
    setState(() {
      searchText = value;
    });
  }

  void clearSearch() {
    setState(() {
      searchText = '';
      searchTextController.clear();
    });
  }

  void openProvider(ProviderModel provider) {
    Navigator.of(context).pushNamed('/provider', arguments: provider);
  }

  void openCategory(CategoryModel category) {
    Navigator.of(context).pushNamed('/service-specification', arguments: category);
  }

  void showChatMessage() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Chat feature coming soon!')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final filteredProviders = getFilteredProviders();

    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      extendBodyBehindAppBar: true,
      appBar: buildAppBar(),
      body: RefreshIndicator(
        onRefresh: () async {
          setState(() {});
        },
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            buildHeader(),
            const SizedBox(height: 20),
            buildSectionTitle('Categories'),
            const SizedBox(height: 12),
            buildCategories(),
            const SizedBox(height: 24),
            buildSectionTitle('Top Providers'),
            const SizedBox(height: 8),
            buildProviders(filteredProviders),
            const SizedBox(height: 80),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: showChatMessage,
        backgroundColor: const Color(0xFF2575FC),
        child: const Icon(Icons.chat_bubble_outline),
      ),
    );
  }

  PreferredSizeWidget buildAppBar() {
    return AppBar(
      title: const Text(
        'DailyFix Pro',
        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
      ),
      backgroundColor: Colors.transparent,
      flexibleSpace: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF6A11CB), Color(0xFF2575FC)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
      ),
      elevation: 0,
      foregroundColor: Colors.white,
      actions: [
        IconButton(
          icon: const Icon(Icons.work_outline),
          tooltip: 'My Jobs',
          onPressed: () => Navigator.of(context).pushNamed('/my-jobs'),
        ),
        IconButton(
          icon: const Icon(Icons.person_outline),
          tooltip: 'Profile',
          onPressed: () => Navigator.of(context).pushNamed('/profile'),
        ),
        const SizedBox(width: 8),
      ],
    );
  }

  Widget buildHeader() {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 120, 16, 24),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF6A11CB), Color(0xFF2575FC)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Welcome back!',
            style: TextStyle(color: Colors.white70, fontSize: 16),
          ),
          const SizedBox(height: 8),
          const Text(
            'Find the best\nservice near you',
            style: TextStyle(
              color: Colors.white,
              fontSize: 26,
              fontWeight: FontWeight.bold,
              height: 1.2,
            ),
          ),
          const SizedBox(height: 24),
          SearchBarWidget(
            controller: searchTextController,
            onChanged: updateSearch,
            onClear: clearSearch,
            hintText: 'Search experts...',
          ),
        ],
      ),
    );
  }

  Widget buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget buildCategories() {
    return SizedBox(
      height: 110,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final category = categories[index];
          final color = parseColor(category.color);

          return GestureDetector(
            onTap: () => openCategory(category),
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 6),
              width: 80,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withAlpha(10),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: color.withAlpha(26),
                      shape: BoxShape.circle,
                    ),
                    child: RobustImage(
                      assetPath: category.icon,
                      fallbackQuery: category.name,
                      width: 32,
                      height: 32,
                      fit: BoxFit.contain,
                      borderRadius: 0,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    category.name,
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget buildProviders(List<ProviderModel> visibleProviders) {
    if (visibleProviders.isEmpty) {
      return const Padding(
        padding: EdgeInsets.all(32),
        child: Center(child: Text('No providers found')),
      );
    }

    return ListView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: visibleProviders.length,
      padding: EdgeInsets.zero,
      itemBuilder: (context, index) {
        final provider = visibleProviders[index];
        return ProviderCard(
          provider: provider,
          highlightQuery: searchText,
          onTap: () => openProvider(provider),
        );
      },
    );
  }

  Color parseColor(String colorText) {
    if (colorText.isEmpty) return Colors.blue;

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

