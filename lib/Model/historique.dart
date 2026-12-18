class HistoriqueModel {
  final String nom;
  final String prenom;
  final String card;
  final int daysWorked;
  final Map<String, int> monthlyBreakdown;

  HistoriqueModel({
    required this.nom,
    required this.prenom,
    required this.card,
    required this.daysWorked,
    required this.monthlyBreakdown,
  });

  factory HistoriqueModel.fromJson(Map<String, dynamic> json) {
    return HistoriqueModel(
      nom: json['nom'],
      prenom: json['prenom'],
      card: json['card'],
      daysWorked: json['days_worked'],
      monthlyBreakdown: Map<String, int>.from(json['monthly_breakdown']),
    );
  }
}
