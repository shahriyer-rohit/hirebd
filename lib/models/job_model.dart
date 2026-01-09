/// Job model for local job posting feature.
class JobModel {
  final String id;
  final String title;
  final String description;
  final String categoryId;
  final String location;
  final String preferredDate;
  final String userId;
  final String status;
  final String? acceptedProviderId;
  final DateTime createdAt;

  JobModel({
    required this.id,
    required this.title,
    required this.description,
    required this.categoryId,
    required this.location,
    required this.preferredDate,
    required this.userId,
    this.status = 'pending',
    this.acceptedProviderId,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  Map<String, dynamic> toMap() => {
    'id': id,
    'title': title,
    'description': description,
    'categoryId': categoryId,
    'location': location,
    'preferredDate': preferredDate,
    'userId': userId,
    'status': status,
    'acceptedProviderId': acceptedProviderId,
    'createdAt': createdAt.toIso8601String(),
  };

  factory JobModel.fromMap(Map<dynamic, dynamic> m) => JobModel(
    id: m['id'] as String,
    title: m['title'] as String,
    description: m['description'] as String,
    categoryId: m['categoryId'] as String,
    location: m['location'] as String,
    preferredDate: m['preferredDate'] as String,
    userId: m['userId'] as String,
    status: m['status'] as String? ?? 'pending',
    acceptedProviderId: m['acceptedProviderId'] as String?,
    createdAt: m['createdAt'] != null
        ? DateTime.parse(m['createdAt'] as String)
        : DateTime.now(),
  );

  JobModel copyWith({
    String? id,
    String? title,
    String? description,
    String? categoryId,
    String? location,
    String? preferredDate,
    String? userId,
    String? status,
    String? acceptedProviderId,
    DateTime? createdAt,
  }) {
    return JobModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      categoryId: categoryId ?? this.categoryId,
      location: location ?? this.location,
      preferredDate: preferredDate ?? this.preferredDate,
      userId: userId ?? this.userId,
      status: status ?? this.status,
      acceptedProviderId: acceptedProviderId ?? this.acceptedProviderId,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
