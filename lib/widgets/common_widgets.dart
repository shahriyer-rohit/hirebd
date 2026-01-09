import 'package:flutter/material.dart';

/// Small reusable widgets used by the JSON renderer and screens.
class SearchBarWidget extends StatelessWidget {
  const SearchBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return TextField(
      decoration: InputDecoration(
        prefixIcon: const Icon(Icons.search),
        hintText: 'Search services, providers...',
        filled: true,
        fillColor: Colors.grey[100],
      ),
    );
  }
}

class CategoryCard extends StatelessWidget {
  final String id;
  final String title;
  final String icon;

  const CategoryCard({super.key, required this.id, required this.title, required this.icon});

  factory CategoryCard.fromMap(Map<String, dynamic> m) => CategoryCard(id: m['id'] ?? '', title: m['title'] ?? '', icon: m['icon'] ?? '');

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.home_repair_service, size: 28),
            const SizedBox(height: 8),
            Text(title, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}

class ProviderCard extends StatelessWidget {
  final String id;
  final String name;
  final String category;
  final String location;
  final double rating;

  const ProviderCard({super.key, required this.id, required this.name, required this.category, required this.location, required this.rating});

  factory ProviderCard.fromMap(Map<String, dynamic> m) => ProviderCard(
        id: m['id'] ?? '',
        name: m['name'] ?? '',
        category: m['category'] ?? '',
        location: m['location'] ?? '',
        rating: (m['rating'] is num) ? (m['rating'] as num).toDouble() : double.tryParse(m['rating']?.toString() ?? '0') ?? 0.0,
      );

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(name),
        subtitle: Text('$category • $location'),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.star, color: Colors.amber, size: 18),
            Text(rating.toStringAsFixed(1)),
          ],
        ),
      ),
    );
  }
}
