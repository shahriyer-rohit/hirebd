import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hire_bd/models/job_model.dart';
import 'package:hire_bd/models/category_model.dart';
import 'package:hire_bd/models/provider_model.dart';
import 'package:hire_bd/services/storage_service.dart';
import '../../widgets/job_card.dart';

/// My Jobs dashboard with pending and accepted jobs tabs
class MyJobsPage extends StatefulWidget {
  const MyJobsPage({Key? key}) : super(key: key);

  @override
  State<MyJobsPage> createState() => _MyJobsPageState();
}

class _MyJobsPageState extends State<MyJobsPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  List<JobModel> _pendingJobs = [];
  List<JobModel> _acceptedJobs = [];
  List<CategoryModel> _categories = [];
  List<ProviderModel> _providers = [];
  bool _isLoading = true;
  String _currentUserId = 'default_user';

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _loadData();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _loadData() async {
    setState(() => _isLoading = true);

    try {
      // Load categories and providers from JSON
      final catRaw = await rootBundle.loadString('assets/json/categories.json');
      final provRaw = await rootBundle.loadString('assets/json/providers.json');

      _categories = (jsonDecode(catRaw) as List<dynamic>)
          .map((e) => CategoryModel.fromMap(e as Map<String, dynamic>))
          .toList();

      _providers = (jsonDecode(provRaw) as List<dynamic>)
          .map((e) => ProviderModel.fromMap(e as Map<String, dynamic>))
          .toList();

      // Load jobs from storage
      final currentUser = StorageService.getCurrentUser();
      if (currentUser != null) {
        _currentUserId = currentUser.id;
        _pendingJobs = StorageService.getPendingJobs(_currentUserId);
        _acceptedJobs = StorageService.getAcceptedJobs(_currentUserId);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Error loading jobs: $e')));
      }
    }

    if (mounted) {
      setState(() => _isLoading = false);
    }
  }

  CategoryModel? _getCategoryById(String categoryId) {
    try {
      return _categories.firstWhere((cat) => cat.id == categoryId);
    } catch (e) {
      return null;
    }
  }

  ProviderModel? _getProviderById(String? providerId) {
    if (providerId == null) return null;
    try {
      return _providers.firstWhere((prov) => prov.id == providerId);
    } catch (e) {
      return null;
    }
  }

  Future<void> _deleteJob(JobModel job) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Job'),
        content: const Text('Are you sure you want to delete this job?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await StorageService.deleteJob(job.id);
      _loadData();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Job deleted successfully')),
        );
      }
    }
  }

  Future<void> _markAsCompleted(JobModel job) async {
    final updatedJob = job.copyWith(status: 'completed');
    await StorageService.updateJob(updatedJob);
    _loadData();
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Job marked as completed!'),
          backgroundColor: Colors.green,
        ),
      );
    }
  }

  void _contactProvider() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Contact feature coming soon!')),
    );
  }

  void _editJob(JobModel job) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Edit feature coming soon!')));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: const Text(
          'My Jobs',
          style: TextStyle(fontWeight: FontWeight.bold),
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
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.white,
          indicatorWeight: 3,
          tabs: [
            Tab(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('Pending'),
                  if (_pendingJobs.isNotEmpty) ...[
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.orange,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        '${_pendingJobs.length}',
                        style: const TextStyle(fontSize: 12),
                      ),
                    ),
                  ],
                ],
              ),
            ),
            Tab(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('Accepted'),
                  if (_acceptedJobs.isNotEmpty) ...[
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.green,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        '${_acceptedJobs.length}',
                        style: const TextStyle(fontSize: 12),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : TabBarView(
              controller: _tabController,
              children: [_buildPendingJobsTab(), _buildAcceptedJobsTab()],
            ),
    );
  }

  Widget _buildPendingJobsTab() {
    if (_pendingJobs.isEmpty) {
      return _buildEmptyState(
        icon: Icons.work_outline,
        title: 'No Pending Jobs',
        message:
            'You haven\'t posted any jobs yet.\nTap the button below to post your first job!',
        actionLabel: 'Post a Job',
        onAction: () => Navigator.of(context).pushNamed('/post-job'),
      );
    }

    return RefreshIndicator(
      onRefresh: _loadData,
      child: ListView.builder(
        padding: const EdgeInsets.only(top: 16, bottom: 80),
        itemCount: _pendingJobs.length,
        itemBuilder: (context, index) {
          final job = _pendingJobs[index];
          final category = _getCategoryById(job.categoryId);

          return JobCard(
            job: job,
            category: category,
            onTap: () {
              Navigator.of(
                context,
              ).pushNamed('/job-detail', arguments: job.toMap());
            },
            onEdit: () => _editJob(job),
            onDelete: () => _deleteJob(job),
          );
        },
      ),
    );
  }

  Widget _buildAcceptedJobsTab() {
    if (_acceptedJobs.isEmpty) {
      return _buildEmptyState(
        icon: Icons.check_circle_outline,
        title: 'No Accepted Jobs',
        message: 'No providers have accepted your jobs yet.\nCheck back later!',
      );
    }

    return RefreshIndicator(
      onRefresh: _loadData,
      child: ListView.builder(
        padding: const EdgeInsets.only(top: 16, bottom: 80),
        itemCount: _acceptedJobs.length,
        itemBuilder: (context, index) {
          final job = _acceptedJobs[index];
          final category = _getCategoryById(job.categoryId);
          final provider = _getProviderById(job.acceptedProviderId);

          return JobCard(
            job: job,
            category: category,
            providerName: provider?.name,
            providerRating: provider?.rating,
            onTap: () {
              Navigator.of(
                context,
              ).pushNamed('/job-detail', arguments: job.toMap());
            },
            onContact: _contactProvider,
            onComplete: job.status != 'completed'
                ? () => _markAsCompleted(job)
                : null,
          );
        },
      ),
    );
  }

  Widget _buildEmptyState({
    required IconData icon,
    required String title,
    required String message,
    String? actionLabel,
    VoidCallback? onAction,
  }) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 80, color: Colors.grey.shade300),
            const SizedBox(height: 24),
            Text(
              title,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey.shade600, fontSize: 14),
            ),
            if (actionLabel != null && onAction != null) ...[
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: onAction,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2575FC),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 32,
                    vertical: 16,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  actionLabel,
                  style: const TextStyle(color: Colors.white),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
