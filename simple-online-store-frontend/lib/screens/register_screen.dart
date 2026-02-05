import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  final _confirmCtrl = TextEditingController();

  bool loading = false;
  String error = '';

  Future<void> register() async {
    if (_passwordCtrl.text != _confirmCtrl.text) {
      setState(() => error = 'Passwords do not match');
      return;
    }

    setState(() {
      loading = true;
      error = '';
    });

    final url = Uri.parse('http://localhost:5000/api/auth/register');

    try {
      final res = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'name': _nameCtrl.text.trim(),
          'email': _emailCtrl.text.trim(),
          'password': _passwordCtrl.text,
        }),
      );

      if (!mounted) return;

     if (res.statusCode == 201) {
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text('Register Successful'),
      backgroundColor: Colors.green,
    ),
  );

  // clear inputs
  _nameCtrl.clear();
  _emailCtrl.clear();
  _passwordCtrl.clear();

  // ⏳ sug 1 ilbiriqsi si user-ku u arko message-ka
  await Future.delayed(const Duration(seconds: 1));

  if (!mounted) return;

  // 🔁 KU CELI LOGIN AUTOMATIC
  Navigator.pushReplacementNamed(context, '/login');
} else {
        final data = jsonDecode(res.body);
        setState(() {
          error = data['message'] ?? 'Registration failed';
        });
      }
    } catch (_) {
      if (!mounted) return;
      setState(() {
        error = 'Server error';
      });
    }

    if (!mounted) return;
    setState(() {
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width >= 900;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color.fromARGB(255, 122, 0, 179), Color.fromARGB(255, 5, 188, 201)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1100),
            child: Card(
              elevation: 12,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(28),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Sign Up',
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 6),
                          const Text(
                            'Ku soo dhawoow! Fadlan buuxi xogta.',
                            style: TextStyle(color: Colors.black54),
                          ),
                          const SizedBox(height: 20),
                          _input(_nameCtrl, 'Full Name', Icons.person_outline),
                          const SizedBox(height: 12),
                          _input(_emailCtrl, 'Email', Icons.email_outlined),
                          const SizedBox(height: 12),
                          _input(_passwordCtrl, 'Password',
                              Icons.lock_outline,
                              obscure: true),
                          const SizedBox(height: 12),
                          _input(_confirmCtrl, 'Confurm Password',
                              Icons.lock_reset,
                              obscure: true),
                          if (error.isNotEmpty) ...[
                            const SizedBox(height: 10),
                            Text(error,
                                style: const TextStyle(color: Colors.red)),
                          ],
                          const SizedBox(height: 18),
                          SizedBox(
                            height: 48,
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: loading ? null : register,
                              style: ElevatedButton.styleFrom(
                                backgroundColor:
                                    const Color(0xFF5B86E5),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              child: loading
                                  ? const CircularProgressIndicator(
                                      color: Color.fromARGB(255, 255, 255, 255))
                                  : const Text('Register',
                                      style: TextStyle(fontSize: 16, color: Colors.white)),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  if (isWide)
                    Expanded(
                      child: Center(
                        child: Icon(Icons.verified_user,
                            size: 140, color: Color(0xFF5B86E5)),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _input(TextEditingController c, String h, IconData i,
      {bool obscure = false}) {
    return TextField(
      controller: c,
      obscureText: obscure,
      decoration: InputDecoration(
        prefixIcon: Icon(i),
        hintText: h,
        filled: true,
        fillColor: Colors.grey.shade100,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}