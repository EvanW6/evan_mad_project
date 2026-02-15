import 'package:evan_mad_project/ShopDetailsPage.dart';
import 'package:flutter/material.dart';

import 'Drawer.dart';

class PopularRamenShopPage extends StatelessWidget {
  final String emailId;
  const PopularRamenShopPage({super.key, required this.emailId});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> ramenShops = [
      {
        'name': 'Takagi Ramen',
        'image': 'images/takagi-ramen.jpg',
        'area': 'Orchard',
        'rating': 4.5,
      },
      {
        'name': 'Yokohama Ramen',
        'image': 'images/yokohama-ramen.jpg',
        'area': 'Bugis',
        'rating': 4.2,
      },
    ];

    return Scaffold(
      drawer: MyDrawer(
        onTap: (context, i, txt) {
          Navigator.pop(context);
          Navigator.pop(context);
        }, emailId: '',
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: ramenShops.length,
        itemBuilder: (context, index) {
          final shop = ramenShops[index];

          return Card(
            elevation: 4,
            margin: const EdgeInsets.symmetric(vertical: 8),
            child: ListTile(
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.asset(
                  shop['image'],
                  width: 60,
                  height: 60,
                  fit: BoxFit.cover,
                ),
              ),
              title: Text(
                shop['name'],
                style:
                    const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Area: ${shop['area']}'),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.amber, size: 18),
                      const SizedBox(width: 4),
                      Text(shop['rating'].toString()),
                    ],
                  ),
                ],
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ShopDetailsPage(
                      shopName: shop['name'],
                      image: shop['image'],
                      area: shop['area'],
                      rating: shop['rating'], 
                      emailId: emailId,
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}