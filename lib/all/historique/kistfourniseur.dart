import 'dart:convert';

import 'package:faker/faker.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/src/services/asset_manifest.dart' as flutter_asset;
import 'package:google_fonts/src/asset_manifest.dart' as google_fonts_asset;
class Fournisseur{

  final String nomfornuseur;
  final String numfornuseur;
  const Fournisseur({

    required this.nomfornuseur,
    required this.numfornuseur
  });
  static Fournisseur fromjason(Map<String,dynamic>json)=>Fournisseur(nomfornuseur:json["nom"],numfornuseur:json["id"]);
}
class FournisseurData{
  static final faker=Faker();
  static final List<Fournisseur>users=List.generate(50, (index) =>Fournisseur(nomfornuseur: faker.person.name(),numfornuseur: faker.person.name() ));
  static Future<List<Fournisseur>> getuser(String query) async {
    var response= await http.get(Uri.parse("http://localhost/jam3iya/get_fournisseurs.php"));
    if(response.statusCode==200){
      final List users= jsonDecode(response.body);

      return users.map((json) => Fournisseur.fromjason(json)).where((us){
        final nameLower=us.nomfornuseur.toLowerCase();
        final gueryLower=query.toLowerCase();
        return nameLower.contains(gueryLower);

      }).toList();
    }else{
      throw Exception();
    }


  }
}
class FournisseurApi{

  static Future<List<Fournisseur>> getuser(String query) async {
    var response= await http.get(Uri.parse("http://localhost/jam3iya/get_fournisseurs.php"));
    if(response.statusCode==200){
      final List users= jsonDecode(response.body);

      return users.map((json) => Fournisseur.fromjason(json)).where((us){
        final nameLower=us.nomfornuseur.toLowerCase();
        final gueryLower=query.toLowerCase();
        return nameLower.contains(gueryLower);

      }).toList();
    }else{
      throw Exception();
    }


  }
}