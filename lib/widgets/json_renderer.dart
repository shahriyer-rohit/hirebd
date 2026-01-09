import 'package:flutter/material.dart';
import 'common_widgets.dart';

/// A minimal JSON-driven renderer. Accepts a Map describing simple widgets.
/// Supported nodes: column, row, text, button, grid, list, card, search
class JsonRenderer extends StatelessWidget {
  final Map<String, dynamic> json;

  const JsonRenderer({super.key, required this.json});

  @override
  Widget build(BuildContext context) {
    return _buildFromMap(json);
  }

  Widget _buildFromMap(Map<String, dynamic> node) {
    final type = node['type'] as String? ?? 'column';
    switch (type) {
      case 'column':
        final children = (node['children'] as List? ?? []).cast<Map<String, dynamic>>();
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: children.map((c) => _buildFromMap(c)).toList(),
        );
      case 'row':
        final children = (node['children'] as List? ?? []).cast<Map<String, dynamic>>();
        return Row(children: children.map((c) => _buildFromMap(c)).toList());
      case 'text':
        return Text(node['value']?.toString() ?? '', style: _textStyle(node));
      case 'button':
        return ElevatedButton(
          onPressed: () {},
          child: Text(node['label'] ?? 'Button'),
        );
      case 'card':
        return Card(child: Padding(padding: const EdgeInsets.all(12), child: _buildFromMap(node['child'] ?? {})));
      case 'search':
        return const Padding(padding: EdgeInsets.symmetric(vertical: 8.0), child: SearchBarWidget());
      case 'grid':
        final items = (node['items'] as List? ?? []);
        return GridView.count(
          crossAxisCount: node['crossAxisCount'] ?? 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          children: items.map<Widget>((it) => CategoryCard.fromMap(it as Map<String, dynamic>)).toList(),
        );
      case 'list':
        final items = (node['items'] as List? ?? []);
        return Column(children: items.map<Widget>((it) => ProviderCard.fromMap(it as Map<String, dynamic>)).toList());
      default:
        return const SizedBox.shrink();
    }
  }

  TextStyle? _textStyle(Map<String, dynamic> n) {
    if (n['style'] == 'title') return const TextStyle(fontSize: 20, fontWeight: FontWeight.bold);
    if (n['style'] == 'subtitle') return const TextStyle(fontSize: 16, color: Colors.grey);
    return null;
  }
}
// End of file - single JsonRenderer implementation above retained.
