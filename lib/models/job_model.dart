class JobModel {
  String id;
  String title;
  String description;
  String categoryId;
  String location;
  String preferredDate;
  String userId;
  String status;
  String? acceptedProviderId;
  DateTime createdAt;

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
}

