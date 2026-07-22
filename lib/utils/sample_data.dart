import '../models/category_model.dart';
import '../models/job_model.dart';
import '../models/provider_model.dart';
import '../models/user_model.dart';

final List<CategoryModel> categories = [
  CategoryModel(id: 'c1', name: 'Home Cleaning', icon: 'assets/images/cleaning.png', color: '#FFB6C1'),
  CategoryModel(id: 'c2', name: 'Plumbing', icon: 'assets/images/plumbing.png', color: '#AED581'),
  CategoryModel(id: 'c3', name: 'Electrical', icon: 'assets/images/electrical.png', color: '#FFD54F'),
  CategoryModel(id: 'c4', name: 'Carpenter', icon: 'assets/images/carpentry.png', color: '#90CAF9'),
  CategoryModel(id: 'c5', name: 'Painter', icon: 'assets/images/painter.png', color: '#F48FB1'),
  CategoryModel(id: 'c6', name: 'AC Repair', icon: 'assets/images/ac.png', color: '#B39DDB'),
  CategoryModel(id: 'c7', name: 'Tutor', icon: 'assets/images/tutor.png', color: '#FFE082'),
  CategoryModel(id: 'c8', name: 'Event Services', icon: 'assets/images/event.png', color: '#80CBC4'),
  CategoryModel(id: 'c9', name: 'Vehicle Repair', icon: 'assets/images/vehicle.png', color: '#FFAB91'),
  CategoryModel(id: 'c10', name: 'Emergency Help', icon: 'assets/images/emergency.png', color: '#EF9A9A'),
];

final List<ProviderModel> providers = [
  ProviderModel(id: 'p1', name: 'A1 Home Care', serviceName: 'Home Cleaning', categoryId: 'c1', location: 'Dhaka', rating: 4.6, startingPrice: 250, isVerified: true, experience: '3 Years', age: 28),
  ProviderModel(id: 'p2', name: 'PlumbRight', serviceName: 'Plumbing Services', categoryId: 'c2', location: 'Dhaka', rating: 4.4, startingPrice: 300, isVerified: true, experience: '5 Years', age: 34),
  ProviderModel(id: 'p3', name: 'SparkElect', serviceName: 'Electrical Repair', categoryId: 'c3', location: 'Chittagong', rating: 4.5, startingPrice: 350, isVerified: false, experience: '2 Years'),
  ProviderModel(id: 'p4', name: 'WoodWorks', serviceName: 'Carpentry', categoryId: 'c4', location: 'Sylhet', rating: 4.3, startingPrice: 400, isVerified: false, experience: '4 Years'),
  ProviderModel(id: 'p5', name: 'ColorSplash', serviceName: 'House Painting', categoryId: 'c5', location: 'Dhaka', rating: 4.2, startingPrice: 500, isVerified: true, experience: '6 Years'),
  ProviderModel(id: 'p6', name: 'CoolAir Tech', serviceName: 'AC Repair', categoryId: 'c6', location: 'Rajshahi', rating: 4.7, startingPrice: 600, isVerified: true, experience: '4 Years'),
  ProviderModel(id: 'p7', name: 'TutorTime', serviceName: 'Private Tutor', categoryId: 'c7', location: 'Khulna', rating: 4.8, startingPrice: 200, isVerified: false, experience: '3 Years'),
  ProviderModel(id: 'p8', name: 'EventPros', serviceName: 'Event Management', categoryId: 'c8', location: 'Dhaka', rating: 4.1, startingPrice: 1500, isVerified: true, experience: '7 Years'),
  ProviderModel(id: 'p9', name: 'AutoFix', serviceName: 'Vehicle Repair', categoryId: 'c9', location: 'Chittagong', rating: 4.0, startingPrice: 700, isVerified: false, experience: '5 Years'),
  ProviderModel(id: 'p10', name: 'RapidHelp', serviceName: 'Emergency Assistance', categoryId: 'c10', location: 'Dhaka', rating: 4.9, startingPrice: 1200, isVerified: true, experience: '8 Years'),
  ProviderModel(id: 'p11', name: 'CleanQuick', serviceName: 'Home Cleaning', categoryId: 'c1', location: 'Barisal', rating: 4.3, startingPrice: 220, isVerified: false, experience: '2 Years'),
  ProviderModel(id: 'p12', name: 'FixIt Plumbing', serviceName: 'Plumbing Services', categoryId: 'c2', location: 'Sylhet', rating: 4.0, startingPrice: 280, isVerified: false, experience: '3 Years'),
  ProviderModel(id: 'p13', name: 'BrightLight Electrics', serviceName: 'Electrical Repair', categoryId: 'c3', location: 'Dhaka', rating: 4.6, startingPrice: 360, isVerified: true, experience: '5 Years'),
  ProviderModel(id: 'p14', name: 'HandyCarpentry', serviceName: 'Carpentry', categoryId: 'c4', location: 'Khulna', rating: 4.2, startingPrice: 420, isVerified: false, experience: '4 Years'),
  ProviderModel(id: 'p15', name: 'PainterPro', serviceName: 'House Painting', categoryId: 'c5', location: 'Rajshahi', rating: 4.5, startingPrice: 480, isVerified: true, experience: '5 Years'),
];

final List<UserModel> users = [
  UserModel(
    id: 'u1',
    name: 'Demo User',
    contact: 'demo@dailyfix.com',
    password: '123456',
    role: 'user',
    location: 'Dhaka, Bangladesh',
    userType: 'Service Seeker',
    bio: 'I use DailyFix Pro to find local service experts.',
  ),
];

UserModel currentUser = users.first;

final List<JobModel> jobs = [
  JobModel(
    id: 'j1',
    title: 'Fix kitchen sink',
    description: 'The kitchen sink is leaking and needs a quick repair.',
    categoryId: 'c2',
    location: 'Dhaka, Gulshan',
    preferredDate: DateTime.now().add(const Duration(days: 2)).toIso8601String(),
    userId: 'u1',
    status: 'pending',
  ),
  JobModel(
    id: 'j2',
    title: 'Deep clean apartment',
    description: 'Need full apartment cleaning before guests arrive.',
    categoryId: 'c1',
    location: 'Dhaka, Banani',
    preferredDate: DateTime.now().add(const Duration(days: 4)).toIso8601String(),
    userId: 'u1',
    status: 'accepted',
    acceptedProviderId: 'p1',
  ),
];

final List<String> favoriteProviderIds = [];

final List<String> recentSearches = [];

CategoryModel? findCategory(String id) {
  for (final category in categories) {
    if (category.id == id) return category;
  }
  return null;
}

ProviderModel? findProvider(String? id) {
  if (id == null) return null;
  for (final provider in providers) {
    if (provider.id == id) return provider;
  }
  return null;
}

