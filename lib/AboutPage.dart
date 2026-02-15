import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class About extends StatelessWidget {
  const About({super.key});

  Future<void> _launchEmail() async {
    final Uri emailUri = Uri(
      scheme: 'mailto',
      path: 'support@ramenhavensg.com',
      query: 'subject=App Feedback&body=Hello, I would like to give feedback...',
    );

    if (!await launchUrl(emailUri)) {
      throw 'Could not launch email';
    }
  }

  Future<void> launchPhone(String phoneNumber) async {
  final Uri phoneUri = Uri(
    scheme: 'tel',
    path: phoneNumber,
  );

  if (await canLaunchUrl(phoneUri)) {
    await launchUrl(phoneUri);
  } else {
    throw 'Could not launch phone dialer';
  }
}

 @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // App Title
            const Text(
              'Ramen Maven',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 12),

            // Application Description
            const Text(
              'Ramen Maven is a smart food discovery and delivery application designed to help users '
              'quickly find, customise, and order their favourite ramen from various shops around Singapore. '
              'The app enhances dining convenience by connecting users’ senses through visual menus, ratings, '
              'and personalised recommendations.',
              style: TextStyle(fontSize: 16),
            ),

            const SizedBox(height: 24),

            // Company Information
            const Text(
              'Company Information',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 8),

            const Text(
              'Ramen Maven Pte Ltd\n'
              'Bishan Street 24\n'
              'Singapore 576789',
              style: TextStyle(fontSize: 16),
            ),

            const SizedBox(height: 24),

            // Contact Section
            const Text(
              'Contact Us',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 12),

            // Email Feedback Button
            ElevatedButton.icon(
              onPressed: _launchEmail,
              icon: const Icon(Icons.email),
              label: const Text('Send Feedback via Email'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              ),
            ),

            const SizedBox(height: 12),

            ElevatedButton.icon(
              onPressed: () => launchPhone('81234567'),
              icon: const Icon(Icons.phone),
              label: const Text('Send Feedback via Phone'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              ),
            ),

            const SizedBox(height: 12),

            const Text(
              'We value your feedback and suggestions to improve our application.',
              style: TextStyle(fontSize: 14, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}