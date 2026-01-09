import 'package:flutter/material.dart';
import 'package:hire_bd/services/storage_service.dart';
import 'package:hire_bd/models/user_model.dart';
import '../../widgets/social_login_button.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _phoneCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;

  @override
  void dispose() {
    _phoneCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  Future<void> _handleLogin() async {
    if (_formKey.currentState?.validate() ?? false) {
      setState(() => _isLoading = true);

      try {
        final contact = _phoneCtrl.text.trim();
        final pass = _passwordCtrl.text;
        final user = await StorageService.validateLogin(contact, pass);

        if (!mounted) return;

        if (user != null) {
          await _saveSession(user.id);
          if (!mounted) return;
          Navigator.of(
            context,
          ).pushNamedAndRemoveUntil('/home', (route) => false);
        } else {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(const SnackBar(content: Text('Invalid credentials')));
        }
      } finally {
        if (mounted) setState(() => _isLoading = false);
      }
    }
  }

  Future<void> _handleSocialLogin(String provider) async {
    setState(() => _isLoading = true);

    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));

    // Create demo user for social login
    final demoUser = UserModel(
      id: 'demo_${provider.toLowerCase()}_user',
      name: 'Demo ${provider} User',
      contact: 'demo@${provider.toLowerCase()}.com',
      password: '', // No password for social login
      role: 'user',
      userType: 'Service Seeker',
      location: 'Dhaka, Bangladesh',
      bio: 'Logged in via $provider (Demo)',
    );

    // Save user to local storage and session
    await StorageService.saveCurrentUser(demoUser);
    await _saveSession(demoUser.id);

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Logged in with $provider (demo)'),
        backgroundColor: Colors.green,
      ),
    );

    Navigator.of(context).pushNamedAndRemoveUntil('/home', (route) => false);

    if (mounted) setState(() => _isLoading = false);
  }

  Future<void> _saveSession(String userId) async {
    final sp = await SharedPreferences.getInstance();
    await sp.setBool('loggedIn', true);
    await sp.setString('userId', userId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Login'),
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.black,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 16),
              // Header
              const Text(
                'Welcome Back',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1A1A1A),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Sign in to your account',
                style: TextStyle(fontSize: 16, color: Colors.grey.shade600),
              ),
              const SizedBox(height: 32),

              // Email/Phone Input
              TextFormField(
                controller: _phoneCtrl,
                keyboardType: TextInputType.emailAddress,
                enabled: !_isLoading,
                decoration: InputDecoration(
                  labelText: 'Email or Phone',
                  prefixIcon: const Icon(Icons.email_outlined),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  filled: true,
                  fillColor: Colors.grey.shade50,
                ),
                validator: (v) => (v == null || v.isEmpty) ? 'Required' : null,
              ),
              const SizedBox(height: 16),

              // Password Input
              TextFormField(
                controller: _passwordCtrl,
                obscureText: true,
                enabled: !_isLoading,
                decoration: InputDecoration(
                  labelText: 'Password',
                  prefixIcon: const Icon(Icons.lock_outline),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  filled: true,
                  fillColor: Colors.grey.shade50,
                ),
                validator: (v) =>
                    (v == null || v.isEmpty) ? 'Password required' : null,
              ),

              // Forgot Password link (optional, for visual completeness)
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: _isLoading ? null : () {},
                  child: const Text('Forgot Password?'),
                ),
              ),

              const SizedBox(height: 16),

              // Login Button
              SizedBox(
                height: 50,
                child: ElevatedButton(
                  onPressed: _isLoading ? null : _handleLogin,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2575FC),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 2,
                  ),
                  child: _isLoading
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2,
                          ),
                        )
                      : const Text(
                          'Login',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                ),
              ),

              const SizedBox(height: 32),

              // Divider
              Row(
                children: [
                  Expanded(child: Divider(color: Colors.grey.shade300)),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      'or continue with',
                      style: TextStyle(
                        color: Colors.grey.shade600,
                        fontSize: 14,
                      ),
                    ),
                  ),
                  Expanded(child: Divider(color: Colors.grey.shade300)),
                ],
              ),

              const SizedBox(height: 24),

              // Social Login Buttons
              SocialLoginButton(
                text: 'Continue with Google',
                onPressed: _isLoading
                    ? () {}
                    : () => _handleSocialLogin('Google'),
                iconData: Icons.g_mobiledata, // Fallback icon
                // In a real app, use SvgPicture.asset('assets/icons/google.svg')
                textColor: Colors.black87,
              ),

              SocialLoginButton(
                text: 'Continue with Facebook',
                onPressed: _isLoading
                    ? () {}
                    : () => _handleSocialLogin('Facebook'),
                iconData: Icons.facebook,
                textColor: const Color(0xFF1877F2),
              ),

              SocialLoginButton(
                text: 'Continue with Apple',
                onPressed: _isLoading
                    ? () {}
                    : () => _handleSocialLogin('Apple'),
                iconData: Icons.apple,
                textColor: Colors.black,
              ),

              const SizedBox(height: 24),

              // Footer
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Don't have an account? ",
                    style: TextStyle(color: Colors.grey.shade600),
                  ),
                  GestureDetector(
                    onTap: _isLoading
                        ? null
                        : () => Navigator.of(context).pushNamed('/signup'),
                    child: const Text(
                      'Sign up',
                      style: TextStyle(
                        color: Color(0xFF2575FC),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // Demo Skip
              Center(
                child: TextButton(
                  onPressed: _isLoading
                      ? null
                      : () => _handleSocialLogin('Guest'),
                  child: const Text(
                    'Skip (Demo Mode)',
                    style: TextStyle(color: Colors.grey),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
