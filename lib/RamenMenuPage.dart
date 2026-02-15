import 'package:flutter/material.dart';
import 'RamenCustomisationPage.dart';

class RamenMenuPage extends StatefulWidget {
  final String shopName;
  final String emailId;

  const RamenMenuPage({super.key, required this.shopName, required this.emailId});

  @override
  State<RamenMenuPage> createState() => _RamenMenuPageState();
}

class _RamenMenuPageState extends State<RamenMenuPage> {
  String selectedSoupBase = 'All';
  double maxPrice = 20.0;
  int selectedSpiceLevel = 5;

  final List<Map<String, dynamic>> ramenMenu = [
    {
      'name': 'Classic Tonkotsu Ramen',
      'image': 'images/ramen.jpg',
      'price': 12.50,
      'soup': 'Tonkotsu',
      'spice': 2,
    },
    {
      'name': 'Spicy Miso Ramen',
      'image': 'images/ramen.jpg',
      'price': 14.00,
      'soup': 'Miso',
      'spice': 4,
    },
    {
      'name': 'Shoyu Ramen',
      'image': 'images/ramen.jpg',
      'price': 11.00,
      'soup': 'Shoyu',
      'spice': 1,
    },
    {
      'name': 'Extreme Fire Ramen',
      'image': 'images/ramen.jpg',
      'price': 16.50,
      'soup': 'Tonkotsu',
      'spice': 5,
    },
  ];

  List<Map<String, dynamic>> get filteredMenu {
    return ramenMenu.where((ramen) {
      final bool soupMatch =
          selectedSoupBase == 'All' || ramen['soup'] == selectedSoupBase;
      final bool priceMatch = ramen['price'] <= maxPrice;
      final bool spiceMatch = ramen['spice'] <= selectedSpiceLevel;
      return soupMatch && priceMatch && spiceMatch;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('${widget.shopName} Menu'), backgroundColor: Colors.redAccent
      ),
      body: Column(
        children: [
          // Filters
          ExpansionTile(
            title: const Text('Filter Options'),
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  children: [
                    // Soup Base Filter
                    Row(
                      children: [
                        const Text('Soup Base: '),
                        const SizedBox(width: 12),
                        DropdownButton<String>(
                          value: selectedSoupBase,
                          items: const [
                            DropdownMenuItem(
                              value: 'All',
                              child: Text('All'),
                            ),
                            DropdownMenuItem(
                              value: 'Tonkotsu',
                              child: Text('Tonkotsu'),
                            ),
                            DropdownMenuItem(
                              value: 'Miso',
                              child: Text('Miso'),
                            ),
                            DropdownMenuItem(
                              value: 'Shoyu',
                              child: Text('Shoyu'),
                            ),
                          ],
                          onChanged: (value) {
                            setState(() {
                              selectedSoupBase = value!;
                            });
                          },
                        ),
                      ],
                    ),

                    const SizedBox(height: 12),

                    // Price Filter
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Max Price: \$${maxPrice.toStringAsFixed(2)}'),
                        Slider(
                          value: maxPrice,
                          min: 5,
                          max: 30,
                          divisions: 25,
                          label: maxPrice.toStringAsFixed(2),
                          onChanged: (value) {
                            setState(() {
                              maxPrice = value;
                            });
                          },
                        ),
                      ],
                    ),

                    const SizedBox(height: 12),

                    // Spice Level Filter
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Max Spice Level: $selectedSpiceLevel'),
                        Slider(
                          value: selectedSpiceLevel.toDouble(),
                          min: 1,
                          max: 5,
                          divisions: 4,
                          label: selectedSpiceLevel.toString(),
                          onChanged: (value) {
                            setState(() {
                              selectedSpiceLevel = value.toInt();
                            });
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),

          // Menu List
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: filteredMenu.length,
              itemBuilder: (context, index) {
                final ramen = filteredMenu[index];

                return Card(
                  elevation: 4,
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  child: ListTile(
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.asset(
                        ramen['image'],
                        width: 60,
                        height: 60,
                        fit: BoxFit.cover,
                      ),
                    ),
                    title: Text(
                      ramen['name'],
                      style: const TextStyle(
                          fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Soup Base: ${ramen['soup']}'),
                        Text('Spice Level: ${ramen['spice']} 🌶️'),
                        Text('Price: \$${ramen['price'].toStringAsFixed(2)}'),
                      ],
                    ),
                    trailing: const Icon(Icons.arrow_forward_ios),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => RamenCustomisationPage(
                            ramenName: ramen['name'],
                            basePrice: ramen['price'], 
                            emailId: widget.emailId,
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}