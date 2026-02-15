import 'package:evan_mad_project/LoginPage.dart';
import 'package:flutter/material.dart';


class AppScaffold extends StatelessWidget {
  final Widget body;
  final String title;
  final String emailId;

  const AppScaffold({
    super.key,
    required this.body,
    required this.title,
    required this.emailId,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        backgroundColor: Colors.redAccent,
      ),
      drawer: MyDrawer(emailId: emailId, onTap: (BuildContext context, int index, String title) {  },),
      body: body,
    );
  }
}

class MyDrawer extends StatelessWidget {
  final void Function(BuildContext context, int index, String title) onTap;
  final String emailId;

  const MyDrawer({super.key, required this.onTap, required this.emailId});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.of(context).size.width * 0.8,
      child: Drawer(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(color: Colors.redAccent),
              child: Padding(
                padding: const EdgeInsets.all(6),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    const SizedBox(
                      width: 60,
                      height: 60,
                      child: CircleAvatar(
                        backgroundImage: AssetImage('images/guest.jpg'),
                      ),
                    ),
                    const SizedBox(height: 15),
                    const Text(
                      'Welcome',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      emailId,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text('Home'),
              onTap: () => onTap(context, 0, 'Home'),
            ),
            ListTile(
              leading: const Icon(Icons.store),
              title: const Text('Restaurants'),
              onTap: () => onTap(context, 1, 'Restaurants'),
            ),
            ListTile(
              leading: const Icon(Icons.person),
              title: const Text('Profile'),
              onTap: () => onTap(context, 2, 'Profile'),
            ),
            ListTile(
              leading: const Icon(Icons.info),
              title: const Text('About'),
              onTap: () => onTap(context, 3, 'About'),
            ),
            const Spacer(),
            ListTile(
              leading: const Icon(Icons.exit_to_app),
              title: const Text('Logout'),
              onTap: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => const LoginPage()),
                  (route) => false,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}