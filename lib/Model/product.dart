class ProductModel {
  int id;
  double prixg;
  double priixbini;
  double prixt;
  String nomproduit;
  String time;
  String codebar;
  int idd;
  int stock;
  int anne;
  int mois;
  String etat;
  String exp;
  double prixt2;
  double verssement;
  double cridi;
  String nomfornuseur;
  String numfornuseur;
  int qt;
  double prixg2;
  double prixbini2;
  int qtac;
  String reference;

  // ===== BOX =====
  double? boxQuantity; // units per box
  double? boxPrice;    // price per box

  // ===== RUNTIME =====
  bool isBoxMode;

  ProductModel({
    required this.id,
    required this.prixg,
    required this.priixbini,
    required this.prixt,
    required this.nomproduit,
    required this.time,
    required this.codebar,
    required this.idd,
    required this.stock,
    required this.anne,
    required this.mois,
    required this.etat,
    required this.exp,
    required this.prixt2,
    required this.verssement,
    required this.cridi,
    required this.nomfornuseur,
    required this.numfornuseur,
    required this.qt,
    required this.prixg2,
    required this.prixbini2,
    required this.qtac,
    required this.reference,
    this.boxQuantity,
    this.boxPrice,
    this.isBoxMode = false,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: int.tryParse(json['id'].toString()) ?? 0,
      prixg: double.tryParse(json['prixg'].toString()) ?? 0,
      priixbini: double.tryParse(json['priixbini'].toString()) ?? 0,
      prixt: double.tryParse(json['prixt'].toString()) ?? 0,
      nomproduit: json['nomproduit'] ?? '',
      time: json['time'] ?? '',
      codebar: json['codebar'] ?? '',
      idd: int.tryParse(json['idd']?.toString() ?? '0') ?? 0,
      stock: int.tryParse(json['stock'].toString()) ?? 0,
      anne: int.tryParse(json['anne'].toString()) ?? 0,
      mois: int.tryParse(json['mois'].toString()) ?? 0,
      etat: json['etat'] ?? '',
      exp: json['exp'] ?? '',
      prixt2: double.tryParse(json['prixt2'].toString()) ?? 0,
      verssement: double.tryParse(json['verssement'].toString()) ?? 0,
      cridi: double.tryParse(json['cridi'].toString()) ?? 0,
      nomfornuseur: json['nomfornuseur'] ?? '',
      numfornuseur: json['numfornuseur'] ?? '',
      qt: 1,
      prixg2: double.tryParse(json['prixg2'].toString()) ?? 0,
      prixbini2: double.tryParse(json['prixbini2'].toString()) ?? 0,
      qtac: int.tryParse(json['stock'].toString()) ?? 0,
      reference: json['Reference'] ?? '',
      boxQuantity: json['boxQuantity'] != null
          ? double.tryParse(json['boxQuantity'].toString())
          : null,
      boxPrice: json['boxPrice'] != null
          ? double.tryParse(json['boxPrice'].toString())
          : null,
      isBoxMode: false,
    );
  }

  bool get hasBox =>
      boxQuantity != null &&
          boxQuantity! > 0 &&
          boxPrice != null &&
          boxPrice! > 0;

  double get unitPriceFromBox =>
      hasBox ? boxPrice! / boxQuantity! : prixt;
}
