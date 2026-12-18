import 'dart:convert';
import 'package:flutter/src/services/asset_manifest.dart' as flutter_asset;
import 'package:google_fonts/src/asset_manifest.dart' as google_fonts_asset;
import 'package:faker/faker.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
class userr{
  final String name;
  final String codebar;
  final String datee;
  final String nomfornuseur;
  final String numfornuseur;
  final String Reference;
  const userr({
    required this.name,
    required this.codebar,
    required this.datee,
    required this.nomfornuseur,
    required this.numfornuseur,
    required this.Reference
});
  static userr fromjason(Map<String,dynamic>json)=>userr(name: json["nomproduit"],codebar:json["codebar"] ,datee: json["time"],nomfornuseur:json["prixt"],numfornuseur:json["numfornuseur"],Reference:json["Reference"]);
}
class userrData{
  static final faker=Faker();
  static final List<userr>users=List.generate(50, (index) =>userr(name: faker.person.name(), codebar:faker.person.name() ,datee: faker.person.name(),nomfornuseur: faker.person.name(),numfornuseur: faker.person.name(),Reference: faker.person.name() ));
  static Future<List<userr>> getuser(String query) async {
    var url=Uri.parse("http://localhost/jam3iya/stock.php");
    var response= await http.get(Uri.parse("http://localhost/jam3iya/crid1.php"));
    if(response.statusCode==200){
      final List users= jsonDecode(response.body);

      return users.map((json) => userr.fromjason(json)).where((us){
        final nameLower=us.nomfornuseur.toLowerCase();
        final gueryLower=query.toLowerCase();
        return nameLower.contains(gueryLower);

      }).toList();
    }else{
      throw Exception();
    }


  }
}
class userrApi{
 
  static Future<List<userr>> getuser(String query) async {


    var url=Uri.parse("http://localhost/jam3iya/stock.php");
   var response= await http.get(Uri.parse("http://localhost/jam3iya/vessale.php"));
   if(response.statusCode==200){
     final SharedPreferences prefs = await SharedPreferences.getInstance();
     final String? action = prefs.getString('type_de_recherche');
     final List users= jsonDecode(response.body);
     var nameLower;
     return users.map((json) => userr.fromjason(json)).where((us){
      if(action=="prix"){

        nameLower =us.nomfornuseur.toLowerCase();
      }else if(action=="nom"){
        nameLower =us.name.toLowerCase();
      }else if(action=="Ref"){
        nameLower = us.Reference.toLowerCase();
      }else{
        nameLower = us.datee.toLowerCase();
      }
       final gueryLower=query.toLowerCase();

       return nameLower.contains(gueryLower);

     }).toList();
   }else{
     throw Exception();
   }


  }
}