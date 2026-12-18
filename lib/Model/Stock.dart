class StockItem {
  final int id;
  final String nomproduit;
  final String codebar;
  final double prixg;
  final double prixt;
  final double priixbini;
  final int qt;
  final int stock;
  final int qtac;
  final int etat;
  final String reference;
  final String time;
  final String mois;
  final String anne;
  final String Category;

  StockItem({
    required this.id,
    required this.nomproduit,
    required this.codebar,
    required this.prixg,
    required this.prixt,
    required this.priixbini,
    required this.qt,
    required this.stock,
    required this.qtac,
    required this.etat,
    required this.reference,
    required this.time,
    required this.mois,
    required this.anne,
    required this.Category
  });

  factory StockItem.fromJson(Map<String, dynamic> json) {
    return StockItem(
      id: int.tryParse(json['id']?.toString() ?? '0') ?? 0,
      nomproduit: json['nomproduit']?.toString() ?? '',
      codebar: json['codebar']?.toString() ?? '',
      prixg: double.tryParse(json['prixg']?.toString() ?? '0') ?? 0.0,
      prixt: double.tryParse(json['prixt']?.toString() ?? '0') ?? 0.0,
      priixbini: double.tryParse(json['priixbini']?.toString() ?? '0') ?? 0.0,
      qt: int.tryParse(json['qt']?.toString() ?? '0') ?? 0,
      stock: int.tryParse(json['stock']?.toString() ?? '0') ?? 0,
      qtac: int.tryParse(json['qtac']?.toString() ?? '0') ?? 0,
      etat: int.tryParse(json['etat']?.toString() ?? '0') ?? 0,
      reference: json['Reference']?.toString() ?? '',
      time: json['time']?.toString() ?? '',
      mois: json['mois']?.toString() ?? '',
      anne: json['anne']?.toString() ?? '',
      Category: json['Category']?.toString() ?? '',

    );
  }
}
class StockSummaryResponse {
  final List<StockItem> productsEtatFalse;
  final int uniqueCodebars;
  final double totalProfit;
  final int outOfStock;
  final double totalWholesale;

  StockSummaryResponse({
    required this.productsEtatFalse,
    required this.uniqueCodebars,
    required this.totalProfit,
    required this.outOfStock,
    required this.totalWholesale,
  });

  factory StockSummaryResponse.fromJson(Map<String, dynamic> json) {
    var productList = (json['products_etat_false'] as List<dynamic>?)
        ?.map((e) => StockItem.fromJson(e))
        .toList() ??
        [];

    return StockSummaryResponse(
      productsEtatFalse: productList,
      uniqueCodebars: int.tryParse(json['unique_codebars']?.toString() ?? '0') ?? 0,
      totalProfit: double.tryParse(json['total_profit']?.toString() ?? '0') ?? 0.0,
      outOfStock: int.tryParse(json['out_of_stock']?.toString() ?? '0') ?? 0,
      totalWholesale: double.tryParse(json['total_wholesale']?.toString() ?? '0') ?? 0.0,
    );
  }
}
