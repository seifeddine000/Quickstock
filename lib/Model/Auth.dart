class UserModel {
  final String nom;
  final String prenom;
  final String card;
  final String role;

  UserModel({
    required this.nom,
    required this.prenom,
    required this.card,
    required this.role,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      nom: json['nom'],
      prenom: json['prenom'],
      card: json['card'],
      role: json['role'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'nom': nom,
      'prenom': prenom,
      'card': card,
      'role': role,
    };
  }
}
