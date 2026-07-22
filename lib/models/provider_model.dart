class ProviderModel {
  String id;
  String name;
  String serviceName;
  String categoryId;
  String location;
  double rating;
  double startingPrice;
  bool isVerified;
  String? experience;
  String? priceRange;
  String? shortBio;
  String? professionalExperience;
  int? age;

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
}

