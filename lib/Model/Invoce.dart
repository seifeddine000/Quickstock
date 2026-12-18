class Invoice {
  final int fournisseurId;
  final String dateFacture;
  final String fournisseurname;
  final double totalAmount;
  final String note;
  final List<ProductInInvoice> products;

  Invoice({
    required this.fournisseurId,
    required this.dateFacture,
    required this.totalAmount,
    required this.note,
    required this.products,
    required this.fournisseurname,
  });
  factory Invoice.fromJson(Map<String, dynamic> json) {
    final productsJson = json['products'];

    return Invoice(
      fournisseurId: int.parse(json['fournisseur_id'].toString()),
      fournisseurname: json['fournisseurname'] ?? '',
      dateFacture: json['date_facture'],
      totalAmount: double.parse(json['total_amount'].toString()),
      note: json['note'] ?? '',
      products: (productsJson != null && productsJson is List)
          ? productsJson.map<ProductInInvoice>((item) => ProductInInvoice.fromJson(item)).toList()
          : [],
    );
  }


  Map<String, dynamic> toJson() => {
    'fournisseur_id': fournisseurId.toString(),
    'fournisseurname': fournisseurname,
    'date_facture': dateFacture,
    'total_amount': totalAmount.toString(),
    'note': note,
    'products': products.map((p) => p.toJson()).toList(),
  };
}
class ProductInInvoice {
  final String productName;
  final String codebar;
  final double quantity;
  final double unitPrice;
  final double totalPrice;
  final String exp;

  ProductInInvoice({
    required this.productName,
    required this.codebar,
    required this.quantity,
    required this.unitPrice,
    required this.totalPrice,
    required this.exp,
  });

  factory ProductInInvoice.fromJson(Map<String, dynamic> json) {
    return ProductInInvoice(
      productName: json['product_name'],
      codebar: json['codebar'],
      quantity: double.parse(json['quantity'].toString()),
      unitPrice: double.parse(json['unit_price'].toString()),
      totalPrice: double.parse(json['total_price'].toString()),
      exp: json['exp'],
    );
  }

  Map<String, dynamic> toJson() => {
    'product_name': productName,
    'codebar': codebar,
    'quantity': quantity,
    'unit_price': unitPrice,
    'total_price': totalPrice,
    'exp': exp,
  };
}
