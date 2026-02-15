import 'package:evan_mad_project/CartPage.dart';
import 'package:flutter/material.dart';
import 'Cart.dart';

class RamenCustomisationPage extends StatefulWidget {
  final String ramenName;
  final double basePrice;
  final String emailId;

  const RamenCustomisationPage({super.key, required this.ramenName, required this.basePrice, required this.emailId});

  @override
  State<RamenCustomisationPage> createState() => _RamenCustomisationPageState();
}

class _RamenCustomisationPageState extends State<RamenCustomisationPage> {
  String noodleFirmness = 'Normal';
  double soupRichness = 3;
  int spiceLevel = 2;
  Map<String, bool> toppings = {
    'Extra Chashu': false,
    'Ajitama Egg': false,
    'Seaweed': false,
    'Corn': false,
    'Extra Noodles': false,
  };

  double get totalPrice {
    double total = widget.basePrice;
    toppings.forEach((key, value) {
      if (value) total += 1.50; // Each topping costs $1.50
    });
    return total;
  }

  int get estimatedTime {
    int baseTime = 10;
    int toppingTime = toppings.values.where((v) => v).length * 2;
    return baseTime + toppingTime;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Customise Your Ramen'), backgroundColor: Colors.redAccent
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Ramen Name
            Text(
              widget.ramenName,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            // Noodle Firmness
            const Text(
              'Noodle Firmness',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Wrap(
              spacing: 8,
              children: ['Soft', 'Normal', 'Firm', 'Extra Firm']
                  .map(
                    (firmness) => ChoiceChip(
                      label: Text(firmness),
                      selected: noodleFirmness == firmness,
                      onSelected: (selected) {
                        setState(() {
                          noodleFirmness = firmness;
                        });
                      },
                    ),
                  )
                  .toList(),
            ),

            const SizedBox(height: 20),

            // Soup Richness
            const Text(
              'Soup Richness',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Slider(
              value: soupRichness,
              min: 1,
              max: 5,
              divisions: 4,
              label: soupRichness.toInt().toString(),
              onChanged: (value) {
                setState(() {
                  soupRichness = value;
                });
              },
            ),

            const SizedBox(height: 20),

            // Spice Level
            const Text(
              'Spice Level',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Wrap(
              spacing: 8,
              children: List.generate(5,
                (index) => ChoiceChip(
                  label: Text('${index + 1} 🌶️'),
                  selected: spiceLevel == index + 1,
                  onSelected: (selected) {
                    setState(() {
                      spiceLevel = index + 1;
                    });
                  },
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Toppings
            const Text(
              'Additional Toppings',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Column(
              children: toppings.keys.map((topping) {
                return CheckboxListTile(
                  title: Text('$topping (+\$1.50)'),
                  value: toppings[topping],
                  onChanged: (value) {
                    setState(() {
                      toppings[topping] = value!;
                    });
                  },
                );
              }).toList(),
            ),

            const Divider(height: 32, thickness: 1),

            // Place Order Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent),
                icon: const Icon(Icons.add_shopping_cart),
                label: const Text('Add to Cart'),
                onPressed: () {
                  final cartItem = CartItem(
                    ramenName: widget.ramenName,
                    price: totalPrice,
                    noodleFirmness: noodleFirmness,
                    soupRichness: soupRichness.toInt(),
                    spiceLevel: spiceLevel,
                    toppings: toppings.entries
                        .where((e) => e.value)
                        .map((e) => e.key)
                        .toList(),
                    prepTime: estimatedTime,
                  );

                  Cart.items.add(cartItem);

                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Added to cart! 🛒')),
                  );

                  Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => CartPage(emailId: widget.emailId,),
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