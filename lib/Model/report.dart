class ReportModel {
  final int totalProducts;
  final double totalProfit;
  final double totalPrixGros;
  final double zakat;
  final int inStock;
  final int outOfStock;
  final List<TopProduct> topProducts;
  final List<ProfitByMonth> profitByMonth;

  ReportModel({
    required this.totalProducts,
    required this.totalProfit,
    required this.totalPrixGros,
    required this.zakat,
    required this.inStock,
    required this.outOfStock,
    required this.topProducts,
    required this.profitByMonth,
  });

  factory ReportModel.fromJson(Map<String, dynamic> json) {
    return ReportModel(
      totalProducts: json['totalProducts'] ?? 0,
      totalProfit: (json['totalProfit'] ?? 0).toDouble(),
      totalPrixGros: (json['totalPrixGros'] ?? 0).toDouble(),
      zakat: (json['zakat'] ?? 0).toDouble(),
      inStock: json['inStock'] ?? 0,
      outOfStock: json['outOfStock'] ?? 0,
      topProducts: (json['topProducts'] as List)
          .map((item) => TopProduct.fromJson(item))
          .toList(),
      profitByMonth: (json['profitByMonth'] as List)
          .map((item) => ProfitByMonth.fromJson(item))
          .toList(),
    );
  }
}

class TopProduct {
  final String nomproduit;
  final String codebar;
  final int qt;

  TopProduct({
    required this.nomproduit,
    required this.codebar,
    required this.qt,
  });

  factory TopProduct.fromJson(Map<String, dynamic> json) {
    return TopProduct(
      nomproduit: json['nomproduit'] ?? '',
      codebar: json['codebar'] ?? '',
      qt: int.parse(json['qt'].toString()),
    );
  }
}

class ProfitByMonth {
  final String month; // Example: '2025-04'
  final double profit;

  ProfitByMonth({
    required this.month,
    required this.profit,
  });

  factory ProfitByMonth.fromJson(Map<String, dynamic> json) {
    return ProfitByMonth(
      month: json['month'],
      profit: (json['profit'] ?? 0).toDouble(),
    );
  }
}
