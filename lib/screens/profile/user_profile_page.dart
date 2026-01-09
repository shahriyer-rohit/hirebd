import 'package:flutter/material.dart';
import 'package:hire_bd/models/user_model.dart';
import 'package:hire_bd/services/storage_service.dart';
import '../../widgets/profile_header.dart';

/// User profile page with view and edit modes
class UserProfilePage extends StatefulWidget {
  const UserProfilePage({Key? key}) : super(key: key);

  @override
  State<UserProfilePage> createState() => _UserProfilePageState();
}

class _UserProfilePageState extends State<UserProfilePage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _locationController = TextEditingController();
  final _bioController = TextEditingController();

  bool _isEditMode = false;
  UserModel? _currentUser;
  String _selectedUserType = 'Service Seeker';

  @override
  void initState() {
    super.initState();
    _loadUserProfile();
  }

  void _loadUserProfile() {
    _currentUser = StorageService.getCurrentUser();
    if (_currentUser != null) {
      _nameController.text = _currentUser!.name;
      _phoneController.text = _currentUser!.contact;
      _locationController.text = _currentUser!.location ?? '';
      _bioController.text = _currentUser!.bio ?? '';
      _selectedUserType = _currentUser!.userType ?? 'Service Seeker';
    }
    setState(() {});
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _locationController.dispose();
    _bioController.dispose();
    super.dispose();
  }

  Future<void> _saveProfile() async {
    if (!_formKey.currentState!.validate()) return;

    final updatedUser = _currentUser!.copyWith(
      name: _nameController.text.trim(),
      contact: _phoneController.text.trim(),
      location: _locationController.text.trim(),
      userType: _selectedUserType,
      bio: _bioController.text.trim(),
    );

    await StorageService.saveCurrentUser(updatedUser);

    if (mounted) {
      setState(() {
        _currentUser = updatedUser;
        _isEditMode = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Profile updated successfully!'),
          backgroundColor: Colors.green,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: const Text(
          'My Profile',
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
        actions: [
          if (!_isEditMode)
            IconButton(
              icon: const Icon(Icons.edit),
              onPressed: () => setState(() => _isEditMode = true),
            ),
        ],
      ),
      body: _currentUser == null
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              child: Column(
                children: [
                  // Profile Header
                  ProfileHeader(
                    name: _currentUser!.name,
                    subtitle: _currentUser!.userType ?? 'Service Seeker',
                    onEditTap: _isEditMode
                        ? null
                        : () => setState(() => _isEditMode = true),
                  ),
                  const SizedBox(height: 24),

                  // Profile Form
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Full Name
                          _buildSectionTitle('Full Name'),
                          const SizedBox(height: 8),
                          _buildTextField(
                            controller: _nameController,
                            hint: 'Enter your full name',
                            icon: Icons.person,
                            enabled: _isEditMode,
                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return 'Please enter your name';
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 20),

                          // Phone Number
                          _buildSectionTitle('Phone Number'),
                          const SizedBox(height: 8),
                          _buildTextField(
                            controller: _phoneController,
                            hint: 'Enter your phone number',
                            icon: Icons.phone,
                            enabled: _isEditMode,
                            keyboardType: TextInputType.phone,
                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return 'Please enter your phone number';
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 20),

                          // Location
                          _buildSectionTitle('Location'),
                          const SizedBox(height: 8),
                          _buildTextField(
                            controller: _locationController,
                            hint: 'e.g., Dhaka, Gulshan',
                            icon: Icons.location_on,
                            enabled: _isEditMode,
                          ),
                          const SizedBox(height: 20),

                          // User Type
                          _buildSectionTitle('User Type'),
                          const SizedBox(height: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: DropdownButtonHideUnderline(
                              child: DropdownButton<String>(
                                value: _selectedUserType,
                                isExpanded: true,
                                items: ['User', 'Service Seeker']
                                    .map(
                                      (type) => DropdownMenuItem(
                                        value: type,
                                        child: Text(type),
                                      ),
                                    )
                                    .toList(),
                                onChanged: _isEditMode
                                    ? (value) {
                                        if (value != null) {
                                          setState(
                                            () => _selectedUserType = value,
                                          );
                                        }
                                      }
                                    : null,
                              ),
                            ),
                          ),
                          const SizedBox(height: 20),

                          // Bio
                          _buildSectionTitle('Bio (Optional)'),
                          const SizedBox(height: 8),
                          _buildTextField(
                            controller: _bioController,
                            hint: 'Tell us about yourself...',
                            icon: Icons.info_outline,
                            enabled: _isEditMode,
                            maxLines: 3,
                          ),
                          const SizedBox(height: 32),

                          // Action Buttons
                          if (_isEditMode)
                            Row(
                              children: [
                                Expanded(
                                  child: OutlinedButton(
                                    onPressed: () {
                                      _loadUserProfile();
                                      setState(() => _isEditMode = false);
                                    },
                                    style: OutlinedButton.styleFrom(
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 16,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                    ),
                                    child: const Text('Cancel'),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: ElevatedButton(
                                    onPressed: _saveProfile,
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: const Color(0xFF2575FC),
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 16,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                    ),
                                    child: const Text(
                                      'Save Changes',
                                      style: TextStyle(color: Colors.white),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    bool enabled = true,
    int maxLines = 1,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      enabled: enabled,
      maxLines: maxLines,
      keyboardType: keyboardType,
      validator: validator,
      decoration: InputDecoration(
        hintText: hint,
        prefixIcon: Icon(icon),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
      ),
    );
  }
}
