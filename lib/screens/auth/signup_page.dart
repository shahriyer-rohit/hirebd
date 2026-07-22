import 'package:flutter/material.dart';
import 'package:hire_bd/models/user_model.dart';
import 'package:hire_bd/utils/sample_data.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _contact = TextEditingController();
  final _password = TextEditingController();
  String _role = 'user';

  @override
  void dispose() {
    _name.dispose();
    _contact.dispose();
    _password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sign up')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(controller: _name, decoration: const InputDecoration(labelText: 'Full name'), validator: (v) => (v == null || v.isEmpty) ? 'Required' : null),
              const SizedBox(height: 12),
              TextFormField(controller: _contact, decoration: const InputDecoration(labelText: 'Email or Phone'), validator: (v) => (v == null || v.isEmpty) ? 'Required' : null),
              const SizedBox(height: 12),
              TextFormField(controller: _password, obscureText: true, decoration: const InputDecoration(labelText: 'Password'), validator: (v) => (v == null || v.isEmpty) ? 'Required' : null),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(initialValue: _role, items: const [DropdownMenuItem(value: 'user', child: Text('User')), DropdownMenuItem(value: 'provider', child: Text('Service Provider'))], onChanged: (v) => setState(() => _role = v ?? 'user')),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () async {
                  if (_formKey.currentState?.validate() ?? false) {
                    final user = UserModel(
                      id: DateTime.now().microsecondsSinceEpoch.toString(),
                      name: _name.text.trim(),
                      contact: _contact.text.trim(),
                      password: _password.text,
                      role: _role,
                      userType: _role == 'provider' ? 'Service Provider' : 'Service Seeker',
                    );

                    users.add(user);
                    currentUser = user;

                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Registered locally')));
                    Navigator.of(context).pop();
                  }
                },
                child: const Text('Create account'),
              )
            ],
          ),
        ),
      ),
    );
  }
}

