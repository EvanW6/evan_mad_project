class Order {
  final String orderId;
  final String dateTime;
  final List<Map<String, dynamic>> items;
  final double totalAmount;
  final int totalPrepTime;
  final String paymentMethod;

  Order({
    required this.orderId,
    required this.dateTime,
    required this.items,
    required this.totalAmount,
    required this.totalPrepTime,
    required this.paymentMethod,
  });

  Map<String, dynamic> toJson() => {
        'orderId': orderId,
        'dateTime': dateTime,
        'items': items,
        'totalAmount': totalAmount,
        'totalPrepTime': totalPrepTime,
        'paymentMethod': paymentMethod,
      };

  factory Order.fromJson(Map<String, dynamic> json) => Order(
        orderId: json['orderId'],
        dateTime: json['dateTime'],
        items: List<Map<String, dynamic>>.from(json['items']),
        totalAmount: json['totalAmount'],
        totalPrepTime: json['totalPrepTime'],
        paymentMethod: json['paymentMethod'],
      );
}