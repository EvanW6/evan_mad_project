import 'package:flutter/material.dart';
import 'RamenMenuPage.dart';

class ShopDetailsPage extends StatelessWidget {
  final String shopName;
  final String image;
  final String area;
  final double rating;
  final String emailId;

  const ShopDetailsPage({super.key, required this.shopName, required this.image, required this.area, required this.rating, required this.emailId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(shopName), backgroundColor: Colors.redAccent),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Shop Image
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(image, fit: BoxFit.cover),
            ),

            const SizedBox(height: 16),

            // Shop Name
            Text(
              shopName,
              style: const TextStyle(
                  fontSize: 28, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 8),

            // Location Area
            Row(
              children: [
                const Icon(Icons.location_on, color: Colors.redAccent),
                const SizedBox(width: 6),
                Text(area),
              ],
            ),

            const SizedBox(height: 8),

            // Rating
            Row(
              children: [
                const Icon(Icons.star, color: Colors.amber),
                const SizedBox(width: 6),
                Text(rating.toString()),
              ],
            ),

            const SizedBox(height: 24),

            // View Menu Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.redAccent),
                icon: const Icon(Icons.restaurant_menu),
                label: const Text('View Menu'),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          RamenMenuPage(shopName: shopName, emailId: emailId,),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}