class VenteModel {
  final int id;
  final String nomProduit;
  final double prixt;
  final int qt;
  final String numbon;
  final double verssement;
  final double cridi;

  VenteModel({
    required this.id,
    required this.nomProduit,
    required this.prixt,
    required this.qt,
    required this.numbon,
    required this.verssement,
    required this.cridi,
  });

  factory VenteModel.fromJson(Map<String, dynamic> json) {
    return VenteModel(
      id: int.parse(json['idd'].toString()),
      nomProduit: json['nomproduit'],
      prixt: double.parse(json['prixt'].toString()),
      qt: int.parse(json['qt'].toString()),
      numbon: json['numbon'],
      verssement: double.parse(json['verssement'].toString()),
      cridi: double.parse(json['cridi'].toString()),
    );
  }
}