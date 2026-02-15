import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'Order.dart';

class OrderHistoryPage extends StatefulWidget {
  final String emailId;

  const OrderHistoryPage({super.key, required this.emailId});

  @override
  State<OrderHistoryPage> createState() => _OrderHistoryPageState();
}

class _OrderHistoryPageState extends State<OrderHistoryPage> {
  List<Order> orders = [];

  @override
  void initState() {
    super.initState();
    _loadOrders();
  }

  Future<void> _loadOrders() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> orderList = prefs.getStringList('order_history_${widget.emailId}') ?? [];

    setState(() {
      orders = orderList
          .map((orderJson) =>
              Order.fromJson(jsonDecode(orderJson)))
          .toList()
          .reversed
          .toList();
    });
  }

   @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Order History'),
        backgroundColor: Colors.redAccent,
      ),
      body: orders.isEmpty
          ? const Center(
              child: Text(
                'No orders yet 🍜',
                style: TextStyle(fontSize: 18),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: orders.length,
              itemBuilder: (context, index) {
                final order = orders[index];
                return Card(
                  elevation: 3,
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ExpansionTile(
                    title: Text(
                      'Order #${order.orderId.substring(order.orderId.length - 5)}',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(order.dateTime),
                    children: [
                      ...order.items.map((item) => ListTile(
                            title: Text(item['ramenName']),
                            subtitle: Text(
                              'Firmness: ${item['noodleFirmness']}, '
                              'Richness: ${item['soupRichness']}, '
                              'Spice: ${item['spiceLevel']} 🌶️\n'
                              'Toppings: ${item['toppings'].isEmpty ? 'None' : item['toppings'].join(', ')}',
                            ),
                            trailing: Text(
                              '\$${item['price'].toStringAsFixed(2)}',
                            ),
                          )),
                      const Divider(),
                      Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Total: \$${order.totalAmount.toStringAsFixed(2)}',
                              style:
                                  const TextStyle(fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(height: 4),
                            Text(
                                'Preparation Time: ${order.totalPrepTime} minutes'),
                            const SizedBox(height: 4),
                            Text('Payment: ${order.paymentMethod}'),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}