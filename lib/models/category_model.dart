/// Simple category model for local JSON-driven UI.
class CategoryModel {
  final String id;
  final String name;
  final String icon;
  final String color;

  CategoryModel({required this.id, required this.name, required this.icon, required this.color});

  Map<String, dynamic> toMap() => {
        'id': id,
        'name': name,
        'icon': icon,
        'color': color,
      };

  factory CategoryModel.fromMap(Map<dynamic, dynamic> m) => CategoryModel(
        id: m['id'] as String,
        name: m['name'] as String,
        icon: m['icon'] as String,
        color: m['color'] as String,
      );
}
