/// Provider model used for local persistence and JSON-driven UI.
class ProviderModel {
  final String id;
  final String name;
  final String serviceName;
  final String categoryId;
  final String location;
  final double rating;
  final double startingPrice;
  final bool isVerified;
  final String? experience;
  final String? priceRange;
  final String? shortBio;
  final String? professionalExperience;
  final int? age;

  ProviderModel({
    required this.id,
    required this.name,
    required this.serviceName,
    required this.categoryId,
    required this.location,
    required this.rating,
    required this.startingPrice,
    required this.isVerified,
    this.experience,
    this.priceRange,
    this.shortBio,
    this.professionalExperience,
    this.age,
  });

  Map<String, dynamic> toMap() => {
    'id': id,
    'name': name,
    'serviceName': serviceName,
    'categoryId': categoryId,
    'location': location,
    'rating': rating,
    'startingPrice': startingPrice,
    'isVerified': isVerified,
    'experience': experience,
    'priceRange': priceRange,
    'shortBio': shortBio,
    'professionalExperience': professionalExperience,
    'age': age,
  };

  factory ProviderModel.fromMap(Map<dynamic, dynamic> m) => ProviderModel(
    id: m['id'] as String,
    name: m['name'] as String,
    serviceName: m['serviceName'] as String? ?? m['service'] as String? ?? '',
    categoryId: m['categoryId'] as String? ?? m['category'] as String? ?? '',
    location: m['location'] as String? ?? '',
    rating: (m['rating'] is num)
        ? (m['rating'] as num).toDouble()
        : double.tryParse(m['rating']?.toString() ?? '0') ?? 0.0,
    startingPrice: (m['startingPrice'] is num)
        ? (m['startingPrice'] as num).toDouble()
        : double.tryParse(m['startingPrice']?.toString() ?? '0') ?? 0.0,
    isVerified: m['isVerified'] is bool
        ? (m['isVerified'] as bool)
        : (m['isVerified']?.toString() == 'true'),
    experience: m['experience'] as String?,
    priceRange: m['priceRange'] as String?,
    shortBio: m['shortBio'] as String?,
    professionalExperience: m['professionalExperience'] as String?,
    age: int.tryParse(m['age']?.toString() ?? ''),
  );
}
