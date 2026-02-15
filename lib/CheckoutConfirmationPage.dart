import 'package:evan_mad_project/main.dart';
import 'package:flutter/material.dart';
import 'Cart.dart';
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'Order.dart';

class CheckoutConfirmationPage extends StatefulWidget {
  final String emailId;
  const CheckoutConfirmationPage({super.key, required this.emailId});

  @override
  State<CheckoutConfirmationPage> createState() =>
      _CheckoutConfirmationPageState();
}

class _CheckoutConfirmationPageState extends State<CheckoutConfirmationPage> {
  String selectedPaymentMethod = 'Credit/Debit Card';

  double get totalAmount =>
      Cart.items.fold(0, (sum, item) => sum + item.price);

  int get totalPrepTime =>
      Cart.items.fold(0, (sum, item) => sum + item.prepTime);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Checkout Confirmation'), backgroundColor: Colors.redAccent),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Order Summary
            const Text(
              'Order Summary',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            ...Cart.items.map((item) => Card(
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
                  ),
                )),

            const Divider(height: 32),

            // Total and Prep Time
            Text(
              'Total Amount: \$${totalAmount.toStringAsFixed(2)}',
              style:
                  const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              'Estimated Preparation Time: $totalPrepTime minutes',
              style: const TextStyle(fontSize: 16),
            ),

            const SizedBox(height: 24),

            // Payment Options
            const Text(
              'Select Payment Method',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            RadioListTile<String>(
              title: const Text('Credit / Debit Card'),
              value: 'Credit/Debit Card',
              groupValue: selectedPaymentMethod,
              onChanged: (value) {
                setState(() {
                  selectedPaymentMethod = value!;
                });
              },
            ),
            RadioListTile<String>(
              title: const Text('PayNow'),
              value: 'PayNow',
              groupValue: selectedPaymentMethod,
              onChanged: (value) {
                setState(() {
                  selectedPaymentMethod = value!;
                });
              },
            ),
            RadioListTile<String>(
              title: const Text('Cash on Delivery'),
              value: 'Cash on Delivery',
              groupValue: selectedPaymentMethod,
              onChanged: (value) {
                setState(() {
                  selectedPaymentMethod = value!;
                });
              },
            ),

            const SizedBox(height: 24),

            // Confirm Payment Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.redAccent),
                icon: const Icon(Icons.check_circle),
                label: const Text('Confirm Payment'),
                onPressed: () async {
                  final prefs = await SharedPreferences.getInstance();

                  final totalAmount =
                      Cart.items.fold(0.0, (sum, item) => sum + item.price);
                  final totalPrepTime =
                      Cart.items.fold(0, (sum, item) => sum + item.prepTime);

                  final order = Order(
                    orderId: DateTime.now().toString(),
                    dateTime: DateTime.now().toString(),
                    items: Cart.items.map((item) {
                      return {
                        'ramenName': item.ramenName,
                        'price': item.price,
                        'noodleFirmness': item.noodleFirmness,
                        'soupRichness': item.soupRichness,
                        'spiceLevel': item.spiceLevel,
                        'toppings': item.toppings,
                        'prepTime': item.prepTime,
                      };
                    }).toList(),
                    totalAmount: totalAmount,
                    totalPrepTime: totalPrepTime,
                    paymentMethod: selectedPaymentMethod,
                  );

                  List<String> orderList =
                      prefs.getStringList('order_history_${widget.emailId}') ?? [];

                  orderList.add(jsonEncode(order.toJson()));
                  await prefs.setStringList('order_history_${widget.emailId}', orderList);

                  Cart.items.clear();

                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(
                      builder: (context) => MainHome(emailId: widget.emailId),
                    ),
                    (route) => false,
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
