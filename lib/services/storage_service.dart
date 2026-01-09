import 'package:hire_bd/models/job_model.dart';
import 'package:hire_bd/models/user_model.dart';

/// In-memory storage service to replace Hive-based persistence.
/// Keeps jobs and current user in memory for UI-only application.
class StorageService {
  static final Map<String, JobModel> _jobs = {};
  static UserModel? _currentUser;

  static Future<void> init() async {
    // No-op for in-memory storage. Kept for compatibility with previous API.
    return;
  }

  // USER MANAGEMENT
  static Future<void> saveCurrentUser(UserModel user) async {
    _currentUser = user;
  }

  static UserModel? getCurrentUser() {
    if (_currentUser != null) return _currentUser;
    return UserModel(
      id: 'default_user',
      name: 'Guest User',
      contact: '',
      password: '',
      role: 'user',
      userType: 'Service Seeker',
      location: '',
    );
  }

  static Future<void> updateUserProfile(UserModel user) async {
    _currentUser = user;
  }

  // JOB MANAGEMENT
  static Future<void> saveJob(JobModel job) async {
    _jobs[job.id] = job;
  }

  static List<JobModel> getAllJobs() => _jobs.values.toList();

  static List<JobModel> getJobsByUserId(String userId) {
    return _jobs.values.where((j) => j.userId == userId).toList();
  }

  static List<JobModel> getPendingJobs(String userId) {
    return getJobsByUserId(userId)
        .where((job) => job.status == 'pending')
        .toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  }

  static List<JobModel> getAcceptedJobs(String userId) {
    return getJobsByUserId(userId)
        .where((job) => job.status == 'accepted' || job.status == 'completed')
        .toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  }

  static Future<void> updateJob(JobModel job) async {
    _jobs[job.id] = job;
  }

  static Future<void> deleteJob(String jobId) async {
    _jobs.remove(jobId);
  }

  static JobModel? getJobById(String jobId) {
    return _jobs[jobId];
  }

  static Future<void> clearAll() async {
    _jobs.clear();
    _currentUser = null;
  }

  static Map<String, int> getJobStats(String userId) {
    final jobs = getJobsByUserId(userId);
    return {
      'total': jobs.length,
      'pending': jobs.where((j) => j.status == 'pending').length,
      'accepted': jobs.where((j) => j.status == 'accepted').length,
      'completed': jobs.where((j) => j.status == 'completed').length,
    };
  }

  // Simple auth/register helpers (in-memory)
  static Future<String> registerUser({required String name, required String contact, required String password, String role = 'user'}) async {
    final id = DateTime.now().microsecondsSinceEpoch.toString();
    final user = UserModel(id: id, name: name, contact: contact, password: password, role: role);
    _currentUser = user;
    return id;
  }

  static Future<UserModel?> validateLogin(String contact, String password) async {
    // In-memory/fixture behavior: accept if contact is non-empty and password non-empty
    if (contact.isNotEmpty && password.isNotEmpty) {
      final id = 'user_${contact.hashCode}';
      final u = UserModel(id: id, name: 'User', contact: contact, password: password, role: 'user');
      _currentUser = u;
      return u;
    }
    return null;
  }

  static Future<void> saveBooking(Map<String, dynamic> booking) async {
    // Save booking as a job entry for demo purposes
    final id = DateTime.now().microsecondsSinceEpoch.toString();
    final job = JobModel(
      id: id,
      title: booking['service'] ?? 'Booking',
      description: booking['service'] ?? 'Booking',
      categoryId: '',
      location: '',
      preferredDate: booking['date'] ?? '',
      userId: getCurrentUser()?.id ?? 'guest',
    );
    _jobs[id] = job;
  }
}
