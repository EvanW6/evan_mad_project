import 'dart:convert';

import 'package:flutter/material.dart';

import 'package:shared_preferences/shared_preferences.dart';

class RegistrationPage extends StatefulWidget {
  const RegistrationPage({super.key});

  @override
  State<RegistrationPage> createState() => _RegistrationPageState();
}

class _RegistrationPageState extends State<RegistrationPage> {
  final IDController = TextEditingController();
  final PWDController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('REGISTRATION Page'),
        backgroundColor: Colors.redAccent,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              height: 180,
              child: Image.asset('images/ramen_banner.jpg'),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextField(
                controller: IDController,
                decoration: const InputDecoration(
                  hintText: 'Email',
                  hintStyle:
                      TextStyle(fontWeight: FontWeight.w300, color: Colors.blue),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.blue),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.red),
                  ),
                  contentPadding: EdgeInsets.all(20),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextField(
                controller: PWDController,
                obscureText: true,
                decoration: const InputDecoration(
                  hintText: 'Password',
                  hintStyle:
                      TextStyle(fontWeight: FontWeight.w300, color: Colors.blue),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.blue),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.red),
                  ),
                  contentPadding: EdgeInsets.all(20),
                ),
              ),
            ),
            ElevatedButton(
              style:
                  ElevatedButton.styleFrom(backgroundColor: Colors.redAccent),
              onPressed: () async {
                final prefs = await SharedPreferences.getInstance();

                String email = IDController.text.trim();
                String password = PWDController.text.trim();

                if (email.isEmpty || password.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Please fill all fields")),
                  );
                  return;
                }

                if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(email)) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Invalid email format")),
                  );
                  return;
                }

                List<String> users = prefs.getStringList('users') ?? [];

                // Convert to list of maps
                List<Map<String, dynamic>> userList = users
                    .map((user) => jsonDecode(user) as Map<String, dynamic>)
                    .toList();

                // Check if email already exists
                bool exists = userList.any((user) => user['email'] == email);

                if (exists) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Email already registered")),
                  );
                  return;
                }

                // Add new user
                userList.add({
                  "email": email,
                  "password": password,
                });

                // Save updated list
                await prefs.setStringList(
                  'users',
                  userList.map((user) => jsonEncode(user)).toList(),
                );

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Registration successful!")),
                );

                Navigator.pop(context);
              },
              child: const Text('SIGN UP'),
            ),
          ],
        ),
      ),
    );
  }
}