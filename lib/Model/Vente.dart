// models/vente_model.dart
class Vente {
  final int id;
  final String nomproduit;
  final String codebar;
  final double prixt;
  final double prixg;
  final double prixbene;
  final double prixbene2;
  final double prixg2;
  final String date;
  final String timeid;
  final double verssement;
  final double cridi;
  final double retour;
  final int qt;
  final String user;
  final String yearr;
  final String mois;

  Vente({
    required this.id,
    required this.nomproduit,
    required this.codebar,
    required this.prixt,
    required this.prixg,
    required this.prixbene,
    required this.prixbene2,
    required this.prixg2,
    required this.date,
    required this.timeid,
    required this.verssement,
    required this.cridi,
    required this.retour,
    required this.qt,
    required this.user,
    required this.yearr,
    required this.mois,
  });

  factory Vente.fromJson(Map<String, dynamic> json) {
    return Vente(
      id: int.parse(json['idd']?.toString() ?? '0'),
      nomproduit: json['nomproduit']?.toString() ?? '',
      codebar: json['codebar']?.toString() ?? '',
      prixt: double.parse(json['prixt']?.toString() ?? '0'),
      prixg: double.parse(json['prixg']?.toString() ?? '0'),
      prixbene: double.parse(json['prixbene']?.toString() ?? '0'),
      prixbene2: double.parse(json['prixbene2']?.toString() ?? '0'),
      prixg2: double.parse(json['prixg2']?.toString() ?? '0'),
      date: json['date']?.toString() ?? '',
      timeid: json['timeid']?.toString() ?? '',
      verssement: double.parse(json['verssement']?.toString() ?? '0'),
      cridi: double.parse(json['cridi']?.toString() ?? '0'),
      retour: double.parse(json['retour']?.toString() ?? '0'),
      qt: int.parse(json['qt']?.toString() ?? '0'),
      user: json['user']?.toString() ?? '',
      yearr: json['yearr']?.toString() ?? '',
      mois: json['mois']?.toString() ?? '',
    );
  }
}

class VenteSummary {
  double prixtotal;
  double prixgros;
  double prixbene;
  double prixgros2;
  double prixbene2;
  double all;
  double verssement;
  double retour;
  String topProduct;
  int topProductCount;

  VenteSummary({
    required this.prixtotal,
    required this.prixgros,
    required this.prixbene,
    required this.prixgros2,
    required this.prixbene2,
    required this.all,
    required this.verssement,
    required this.retour,
    required this.topProduct,
    required this.topProductCount,
  });
}