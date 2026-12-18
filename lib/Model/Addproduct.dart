class AddProductModel {
  final String? id;
  final String? nomproduit;
  final String? codebar;
  final String? reference;
  final double? prixg;
  final double? prixt;
  final double? prixt2;
  final double? priixbini;
  final int? stock;
  final String? time;
  final String? exp;
  final String? fornuseur;
  final String? numfornuseur;
  final String? category;
  final String? qtac;

  AddProductModel({
    this.id,
    this.nomproduit,
    this.codebar,
    this.reference,
    this.prixg,
    this.prixt,
    this.prixt2,
    this.priixbini,
    this.stock,
    this.time,
    this.exp,
    this.fornuseur,
    this.numfornuseur,
    this.category,
    this.qtac,
  });

  factory AddProductModel.fromJson(Map<String, dynamic> json) {
    return AddProductModel(
      id: json['id']?.toString(),
      nomproduit: json['nomproduit']?.toString(),
      codebar: json['codebar']?.toString(),
      reference: json['Reference']?.toString(),
      prixg: json['prixg'] != null ? double.tryParse(json['prixg'].toString()) : null,
      prixt: json['prixt'] != null ? double.tryParse(json['prixt'].toString()) : null,
      prixt2: json['prixt2'] != null ? double.tryParse(json['prixt2'].toString()) : null,
      priixbini: json['priixbini'] != null ? double.tryParse(json['priixbini'].toString()) : null,
      stock: json['stock'] != null ? int.tryParse(json['stock'].toString()) : null,
      time: json['time']?.toString(),
      exp: json['exp']?.toString(),
      fornuseur: json['fornuseur']?.toString(),
      numfornuseur: json['numfornuseur']?.toString(),
      category: json['Category']?.toString(),
      qtac: json['qtac']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nomproduit': nomproduit,
      'codebar': codebar,
      'Reference': reference,
      'prixg': prixg?.toString(),
      'prixt': prixt?.toString(),
      'prixt2': prixt2?.toString(),
      'priixbini': priixbini?.toString(),
      'stock': stock?.toString(),
      'time': time,
      'exp': exp,
      'fornuseur': fornuseur,
      'numfornuseur': numfornuseur,
      'Category': category,
      'qtac': qtac,
    };
  }

  AddProductModel copyWith({
    String? id,
    String? nomproduit,
    String? codebar,
    String? reference,
    double? prixg,
    double? prixt,
    double? prixt2,
    double? priixbini,
    int? stock,
    String? time,
    String? exp,
    String? fornuseur,
    String? numfornuseur,
    String? category,
    String? qtac,
  }) {
    return AddProductModel(
      id: id ?? this.id,
      nomproduit: nomproduit ?? this.nomproduit,
      codebar: codebar ?? this.codebar,
      reference: reference ?? this.reference,
      prixg: prixg ?? this.prixg,
      prixt: prixt ?? this.prixt,
      prixt2: prixt2 ?? this.prixt2,
      priixbini: priixbini ?? this.priixbini,
      stock: stock ?? this.stock,
      time: time ?? this.time,
      exp: exp ?? this.exp,
      fornuseur: fornuseur ?? this.fornuseur,
      numfornuseur: numfornuseur ?? this.numfornuseur,
      category: category ?? this.category,
      qtac: qtac ?? this.qtac,
    );
  }
}

class Fournisseur {
  final String nomfornuseur;
  final String numfornuseur;
  final String? email;
  final String? address;

  Fournisseur({
    required this.nomfornuseur,
    required this.numfornuseur,
    this.email,
    this.address,
  });

  factory Fournisseur.fromJson(Map<String, dynamic> json) {
    return Fournisseur(
      nomfornuseur: json['nomfornuseur']?.toString() ?? '',
      numfornuseur: json['numfornuseur']?.toString() ?? '',
      email: json['email']?.toString(),
      address: json['address']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'nomfornuseur': nomfornuseur,
      'numfornuseur': numfornuseur,
      'email': email,
      'address': address,
    };
  }
}

class ProductInInvoice {
  final String productName;
  final String codebar;
  final int quantity;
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
      productName: json['productName']?.toString() ?? '',
      codebar: json['codebar']?.toString() ?? '',
      quantity: json['quantity'] != null ? int.tryParse(json['quantity'].toString()) ?? 0 : 0,
      unitPrice: json['unitPrice'] != null ? double.tryParse(json['unitPrice'].toString()) ?? 0.0 : 0.0,
      totalPrice: json['totalPrice'] != null ? double.tryParse(json['totalPrice'].toString()) ?? 0.0 : 0.0,
      exp: json['exp']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'productName': productName,
      'codebar': codebar,
      'quantity': quantity,
      'unitPrice': unitPrice,
      'totalPrice': totalPrice,
      'exp': exp,
    };
  }
}