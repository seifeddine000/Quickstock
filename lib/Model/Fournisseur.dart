class Fournisseur {
  final int id;
  final String nom;
  final String telephone;
  final String adresse;
  final double totalPurchases;

  Fournisseur({
    required this.id,
    required this.nom,
    required this.telephone,
    required this.adresse,
    required this.totalPurchases,
  });

  factory Fournisseur.fromJson(Map<String, dynamic> json) {
    return Fournisseur(
      id: int.parse(json['id']),
      nom: json['nom'],
      telephone: json['telephone'],
      adresse: json['adresse'],
      totalPurchases: double.tryParse(json['totalPurchases'].toString()) ?? 0.0,
    );
  }
}
