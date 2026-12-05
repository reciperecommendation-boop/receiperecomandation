import 'package:flutter/material.dart';
import 'page2.dart';
import 'home.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({Key? key}) : super(key: key);

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  String email = '';
  String password = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.orange[50],

      appBar: AppBar(
        title: const Text(''),
        centerTitle: true,
      ),

      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),

          child: Column(
            children: [
              const SizedBox(height: 20),

              const Text(
                'Welcome!',
                style: TextStyle(
                  fontSize: 24,
                  color: Colors.brown,
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                'Recipe Recommendation',
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: Colors.brown,
                ),
              ),

              const SizedBox(height: 32),

              // Email
              SizedBox(
                width: 300,
                height: 50,
                child: TextField(
                  keyboardType: TextInputType.emailAddress,
                  style: const TextStyle(fontSize: 18),
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    hintText: 'Enter your email',
                  ),
                  onChanged: (value) {
                    email = value;
                  },
                ),
              ),

              const SizedBox(height: 20),

              // Password
              SizedBox(
                width: 300,
                height: 50,
                child: TextField(
                  obscureText: true,
                  style: const TextStyle(fontSize: 18),
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    hintText: 'Enter your password',
                  ),
                  onChanged: (value) {
                    password = value;
                  },
                ),
              ),

              const SizedBox(height: 20),

              // Login Button
              ElevatedButton(
                onPressed: () {
                  final matchingUsers = users.where(
                        (user) =>
                    user['email']!.toLowerCase() ==
                        email.trim().toLowerCase() &&
                        user['password'] == password,
                  ).toList();

                  if (matchingUsers.isNotEmpty) {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => Home(
                          name: matchingUsers.first['name'] ?? 'user',
                        ),
                      ),
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Invalid email or password'),
                      ),
                    );
                  }
                },

                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.brown,
                  foregroundColor: Colors.white,
                ),

                child: const Text(
                  'Log in',
                  style: TextStyle(fontSize: 20),
                ),
              ),

              const SizedBox(height: 20),

              // Create Account
              TextButton(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => const Page2(),
                    ),
                  );
                },

                child: const Text(
                  'Create account',
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.brown,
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