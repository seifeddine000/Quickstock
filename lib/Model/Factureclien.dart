// models/facture_model.dart
class Facture {
  final int id;
  final String numeroFacture;
  final int clientId;
  final String clientNom;
  final String dateFacture;
  final String timeid;
  final double montantTotal;
  final double montantPaye;
  final double montantRestant;
  final String statut; // 'payee', 'partiellement_payee', 'impayee'
  final String user;
  final String notes;
  final String createdAt;

  // Items in this facture
  final List<FactureItem>? items;

  Facture({
    required this.id,
    required this.numeroFacture,
    required this.clientId,
    this.clientNom = '',
    required this.dateFacture,
    this.timeid = '',
    required this.montantTotal,
    this.montantPaye = 0.0,
    this.montantRestant = 0.0,
    this.statut = 'impayee',
    this.user = '',
    this.notes = '',
    required this.createdAt,
    this.items,
  });

  factory Facture.fromJson(Map<String, dynamic> json) {
    return Facture(
      id: int.parse(json['id']?.toString() ?? '0'),
      numeroFacture: json['numero_facture']?.toString() ?? '',
      clientId: int.parse(json['client_id']?.toString() ?? '0'),
      clientNom: json['client_nom']?.toString() ?? '',
      dateFacture: json['date_facture']?.toString() ?? '',
      timeid: json['timeid']?.toString() ?? '',
      montantTotal: double.parse(json['montant_total']?.toString() ?? '0'),
      montantPaye: double.parse(json['montant_paye']?.toString() ?? '0'),
      montantRestant: double.parse(json['montant_restant']?.toString() ?? '0'),
      statut: json['statut']?.toString() ?? 'impayee',
      user: json['user']?.toString() ?? '',
      notes: json['notes']?.toString() ?? '',
      createdAt: json['created_at']?.toString() ?? '',
      items: json['items'] != null
          ? (json['items'] as List).map((item) => FactureItem.fromJson(item)).toList()
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'numero_facture': numeroFacture,
      'client_id': clientId,
      'date_facture': dateFacture,
      'timeid': timeid,
      'montant_total': montantTotal,
      'montant_paye': montantPaye,
      'montant_restant': montantRestant,
      'statut': statut,
      'user': user,
      'notes': notes,
    };
  }

  bool get isPaid => statut == 'payee';
  bool get isPartiallyPaid => statut == 'partiellement_payee';
  bool get isUnpaid => statut == 'impayee';

  double get percentagePaid => montantTotal > 0
      ? (montantPaye / montantTotal) * 100
      : 0;
}

class FactureItem {
  final int id;
  final int factureId;
  final int? produitId;
  final String nomproduit;
  final String codebar;
  final int quantite;
  final double prixUnitaire;
  final double prixGros;
  final double prixTotal;
  final double benefice;

  FactureItem({
    required this.id,
    required this.factureId,
    this.produitId,
    required this.nomproduit,
    this.codebar = '',
    required this.quantite,
    required this.prixUnitaire,
    required this.prixGros,
    required this.prixTotal,
    this.benefice = 0.0,
  });

  factory FactureItem.fromJson(Map<String, dynamic> json) {
    return FactureItem(
      id: int.parse(json['id']?.toString() ?? '0'),
      factureId: int.parse(json['facture_id']?.toString() ?? '0'),
      produitId: json['produit_id'] != null
          ? int.parse(json['produit_id'].toString())
          : null,
      nomproduit: json['nomproduit']?.toString() ?? '',
      codebar: json['codebar']?.toString() ?? '',
      quantite: int.parse(json['quantite']?.toString() ?? '0'),
      prixUnitaire: double.parse(json['prix_unitaire']?.toString() ?? '0'),
      prixGros: double.parse(json['prix_gros']?.toString() ?? '0'),
      prixTotal: double.parse(json['prix_total']?.toString() ?? '0'),
      benefice: double.parse(json['benefice']?.toString() ?? '0'),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'facture_id': factureId,
      'produit_id': produitId,
      'nomproduit': nomproduit,
      'codebar': codebar,
      'quantite': quantite,
      'prix_unitaire': prixUnitaire,
      'prix_gros': prixGros,
      'prix_total': prixTotal,
      'benefice': benefice,
    };
  }
}