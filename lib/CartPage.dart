import 'package:flutter/material.dart';
import 'Cart.dart';
import 'CheckoutConfirmationPage.dart';

class CartPage extends StatefulWidget {
  final String emailId;
  const CartPage({super.key, required this.emailId});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  double get totalAmount =>
      Cart.items.fold(0, (sum, item) => sum + item.price);

  int get totalPrepTime =>
      Cart.items.fold(0, (sum, item) => sum + item.prepTime);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Your Cart'), backgroundColor: Colors.redAccent),
      body: Cart.items.isEmpty
          ? const Center(child: Text('Your cart is empty 🛒'))
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: Cart.items.length,
                    itemBuilder: (context, index) {
                      final item = Cart.items[index];
                      return Card(
                        margin: const EdgeInsets.all(8),
                        child: ListTile(
                          title: Text(item.ramenName),
                          subtitle: Text(
                            'Firmness: ${item.noodleFirmness}\n'
                            'Richness: ${item.soupRichness}\n'
                            'Spice: ${item.spiceLevel} 🌶️\n'
                            'Toppings: ${item.toppings.isEmpty ? 'None' : item.toppings.join(', ')}',
                          ),
                          trailing:
                              Text('\$${item.price.toStringAsFixed(2)}'),
                          isThreeLine: true,
                          onLongPress: () {
                            setState(() {
                              Cart.items.removeAt(index);
                            });
                          },
                        ),
                      );
                    },
                  ),
                ),
                const Divider(),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Text(
                        'Total: \$${totalAmount.toStringAsFixed(2)}',
                        style: const TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Estimated Preparation Time: $totalPrepTime minutes',
                        style: const TextStyle(fontSize: 16),
                      ),
                      const SizedBox(height: 16),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.redAccent),
                          icon: const Icon(Icons.payment),
                          label: const Text('Checkout'),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => CheckoutConfirmationPage(emailId: widget.emailId),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}
