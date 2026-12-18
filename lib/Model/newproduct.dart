class Productnew {
  final String id;
  final String ProductName;
  final double unitPrice;
  final double totalPrice;
  final double quantity;
  final String exp;
  final String codebar;

  Productnew({
    required this.id,
    required this.ProductName,
    required this.unitPrice,
    required this.totalPrice,
    required this.quantity,
    required this.exp,
    required this.codebar,
  });

  factory Productnew.fromJson(Map<String, dynamic> json) {
    return Productnew(
      id: json['idd']?.toString() ?? '',
      ProductName: json['product_name']?.toString() ?? '',
      unitPrice: double.tryParse(json['unit_price']?.toString() ?? '') ?? 0,
      totalPrice: double.tryParse(json['total_price']?.toString() ?? '') ?? 0,
      quantity: double.tryParse(json['quantity']?.toString() ?? '') ?? 0,
      exp: json['exp']?.toString() ?? '',
      codebar: json['codebar']?.toString() ?? '',
    );
  }
}