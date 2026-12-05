import 'package:flutter/material.dart';
import 'home.dart';

List<Map<String, String>> users = [];

class Page2 extends StatefulWidget {
  const Page2({super.key});

  @override
  State<Page2> createState() => _Page2State();
}

class _Page2State extends State<Page2> {
  String fullName = '';
  String email = '';
  String password = '';
  String gender = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.orange[50],

      appBar: AppBar(
        title: const Text(
          'Create Account',
          style: TextStyle(fontSize: 18),
        ),
        backgroundColor: Colors.orange[100],
      ),

      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20),

            child: Column(
              children: [
                const Text(
                  'Create Your Account',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.brown,
                  ),
                ),

                const SizedBox(height: 25),

                // Full Name
                TextField(
                  decoration: const InputDecoration(
                    labelText: 'Full Name',
                    border: OutlineInputBorder(),
                  ),
                  onChanged: (value) {
                    fullName = value;
                  },
                ),

                const SizedBox(height: 15),

                // Email
                TextField(
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    labelText: 'Email Address',
                    border: OutlineInputBorder(),
                  ),
                  onChanged: (value) {
                    email = value;
                  },
                ),

                const SizedBox(height: 15),

                // Password
                TextField(
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: 'Password',
                    border: OutlineInputBorder(),
                  ),
                  onChanged: (value) {
                    password = value;
                  },
                ),

                const SizedBox(height: 20),

                // Gender
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Gender:',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.brown,
                    ),
                  ),
                ),

                RadioListTile<String>(
                  title: const Text('Female'),
                  value: 'Female',
                  groupValue: gender,
                  activeColor: Colors.brown,
                  onChanged: (value) {
                    setState(() {
                      gender = value!;
                    });
                  },
                ),

                RadioListTile<String>(
                  title: const Text('Male'),
                  value: 'Male',
                  groupValue: gender,
                  activeColor: Colors.brown,
                  onChanged: (value) {
                    setState(() {
                      gender = value!;
                    });
                  },
                ),

                const SizedBox(height: 20),

                // Create Account Button
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.brown,
                    foregroundColor: Colors.white,
                    minimumSize: const Size(double.infinity, 50),
                  ),

                  onPressed: () {
                    if (fullName.trim().isEmpty ||
                        email.trim().isEmpty ||
                        password.isEmpty ||
                        gender.isEmpty) {

                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Please fill in all fields'),
                        ),
                      );

                    } else if (users.any(
                          (user) =>
                      user['email']!.toLowerCase() ==
                          email.trim().toLowerCase(),
                    )) {

                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Email already exists'),
                        ),
                      );

                    } else {
                      users.add({
                        'name': fullName.trim(),
                        'email': email.trim(),
                        'password': password,
                        'gender': gender,
                      });

                      Navigator.of(context).pushReplacement(
                        MaterialPageRoute(
                          builder: (context) =>
                              Home(name: fullName.trim()),
                        ),
                      );
                    }
                  },

                  child: const Text(
                    'Create Account',
                    style: TextStyle(fontSize: 18),
                  ),
                ),

                const SizedBox(height: 15),

                // Already Registered
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  child: const Text(
                    'Already Registered? Log in',
                    style: TextStyle(color: Colors.brown),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}