// models/credit_model.dart
class Credit {
  final int id;
  final int clientId;
  final int? factureId;
  final String typeOperation; // 'credit', 'paiement', 'ajustement'
  final double montant;
  final double soldeAvant;
  final double soldeApres;
  final String dateOperation;
  final String modePaiement;
  final String reference;
  final String notes;
  final String user;
  final String createdAt;

  // Additional info from joins
  final String? clientNom;
  final String? numeroFacture;

  Credit({
    required this.id,
    required this.clientId,
    this.factureId,
    required this.typeOperation,
    required this.montant,
    this.soldeAvant = 0.0,
    this.soldeApres = 0.0,
    required this.dateOperation,
    this.modePaiement = '',
    this.reference = '',
    this.notes = '',
    this.user = '',
    required this.createdAt,
    this.clientNom,
    this.numeroFacture,
  });

  factory Credit.fromJson(Map<String, dynamic> json) {
    return Credit(
      id: int.parse(json['id']?.toString() ?? '0'),
      clientId: int.parse(json['client_id']?.toString() ?? '0'),
      factureId: json['facture_id'] != null
          ? int.parse(json['facture_id'].toString())
          : null,
      typeOperation: json['type_operation']?.toString() ?? 'credit',
      montant: double.parse(json['montant']?.toString() ?? '0'),
      soldeAvant: double.parse(json['solde_avant']?.toString() ?? '0'),
      soldeApres: double.parse(json['solde_apres']?.toString() ?? '0'),
      dateOperation: json['date_operation']?.toString() ?? '',
      modePaiement: json['mode_paiement']?.toString() ?? '',
      reference: json['reference']?.toString() ?? '',
      notes: json['notes']?.toString() ?? '',
      user: json['user']?.toString() ?? '',
      createdAt: json['created_at']?.toString() ?? '',
      clientNom: json['client_nom']?.toString(),
      numeroFacture: json['numero_facture']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'client_id': clientId,
      'facture_id': factureId,
      'type_operation': typeOperation,
      'montant': montant,
      'solde_avant': soldeAvant,
      'solde_apres': soldeApres,
      'date_operation': dateOperation,
      'mode_paiement': modePaiement,
      'reference': reference,
      'notes': notes,
      'user': user,
    };
  }

  bool get isCredit => typeOperation == 'credit';
  bool get isPaiement => typeOperation == 'paiement';
  bool get isAjustement => typeOperation == 'ajustement';
}

class CreditSummary {
  final double totalCredit;
  final double totalPaiements;
  final double soldeActuel;
  final int nombreOperations;

  CreditSummary({
    required this.totalCredit,
    required this.totalPaiements,
    required this.soldeActuel,
    required this.nombreOperations,
  });
}