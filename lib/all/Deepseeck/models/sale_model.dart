// lib/models/sale_model.dart
class Sale {
  final String productName;
  final String codebar;
  final DateTime date;
  final int quantity;
  final double price;

  Sale({
    required this.productName,
    required this.codebar,
    required this.date,
    required this.quantity,
    required this.price,
  });

  factory Sale.fromJson(Map<String, dynamic> json) {
    return Sale(
      productName: json['nomproduit'] ?? '',
      codebar: json['codebar'] ?? '',
      date: DateTime.parse(json['date']),
      quantity: int.tryParse(json['qt'] ?? '1') ?? 1,
      price: double.tryParse(json['prixt'] ?? '0') ?? 0,
    );
  }
}