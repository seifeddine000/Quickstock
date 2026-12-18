class Credit {
  final String nom;
  final String prenom;
  final String date;
  final double prixt;
  final int id;
  double cridii;
  final String datecridi;
  final String mois;
  final String year;
  final String numbon;
  final String idd;
  final String etat;
  double amountPaid;

  Credit({
    required this.nom,
    required this.prenom,
    required this.date,
    required this.prixt,
    required this.id,
    required this.cridii,
    required this.datecridi,
    required this.mois,
    required this.year,
    required this.numbon,
    required this.idd,
    required this.etat,
    required this.amountPaid,
  });

  factory Credit.fromJson(Map<String, dynamic> json) {
    return Credit(
      nom: json['nom'],
      prenom: json['prenom'],
      date: json['date'],
      prixt: double.tryParse(json['prixt'].toString()) ?? 0,
      id: int.tryParse(json['id'].toString()) ?? 0,
      cridii: double.tryParse(json['cridii'].toString()) ?? 0,
      datecridi: json['datecridi'],
      mois: json['mois'],
      year: json['year'],
      numbon: json['numbon'],
      idd: json['idd'],
      etat: json['etat'],
      amountPaid: double.tryParse(json['amountPaid'].toString()) ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "nom": nom,
      "prenom": prenom,
      "date": date,
      "prixt": prixt,
      "id": id,
      "cridii": cridii,
      "datecridi": datecridi,
      "mois": mois,
      "year": year,
      "numbon": numbon,
      "idd": idd,
      "etat": etat,
      "amountPaid": amountPaid,
    };
  }
}
