// models/client_model.dart
class Client {
  final int id;
  final String nom;
  final String prenom;
  final String telephone;
  final String adresse;
  final String email;
  final String typeClient; // 'detail' or 'grossiste'
  final double creditLimit;
  final String createdAt;

  // Additional fields from summary
  final int? totalFactures;
  final double? totalAchats;
  final double? totalPaye;
  final double? creditActuel;
  final int? facturesImpayees;

  Client({
    required this.id,
    required this.nom,
    this.prenom = '',
    this.telephone = '',
    this.adresse = '',
    this.email = '',
    this.typeClient = 'detail',
    this.creditLimit = 0.0,
    required this.createdAt,
    this.totalFactures,
    this.totalAchats,
    this.totalPaye,
    this.creditActuel,
    this.facturesImpayees,
  });

  factory Client.fromJson(Map<String, dynamic> json) {
    return Client(
      id: int.parse(json['id']?.toString() ?? '0'),
      nom: json['nom']?.toString() ?? '',
      prenom: json['prenom']?.toString() ?? '',
      telephone: json['telephone']?.toString() ?? '',
      adresse: json['adresse']?.toString() ?? '',
      email: json['email']?.toString() ?? '',
      typeClient: json['type_client']?.toString() ?? 'detail',
      creditLimit: double.parse(json['credit_limit']?.toString() ?? '0'),
      createdAt: json['created_at']?.toString() ?? '',
      totalFactures: json['total_factures'] != null
          ? int.parse(json['total_factures'].toString())
          : null,
      totalAchats: json['total_achats'] != null
          ? double.parse(json['total_achats'].toString())
          : null,
      totalPaye: json['total_paye'] != null
          ? double.parse(json['total_paye'].toString())
          : null,
      creditActuel: json['credit_actuel'] != null
          ? double.parse(json['credit_actuel'].toString())
          : null,
      facturesImpayees: json['factures_impayees'] != null
          ? int.parse(json['factures_impayees'].toString())
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nom': nom,
      'prenom': prenom,
      'telephone': telephone,
      'adresse': adresse,
      'email': email,
      'type_client': typeClient,
      'credit_limit': creditLimit,
    };
  }

  String get fullName => prenom.isNotEmpty ? '$nom $prenom' : nom;

  bool get hasCreditLimit => creditLimit > 0;

  bool get isOverCreditLimit =>
      creditActuel != null && creditActuel! > creditLimit;
}