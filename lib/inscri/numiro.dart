import 'dart:convert';

import 'package:faker/faker.dart';
import 'package:flutter/src/services/asset_manifest.dart' as flutter_asset;
import 'package:google_fonts/src/asset_manifest.dart' as google_fonts_asset;
import 'package:http/http.dart' as http;
class users{
  final String name;


  const users({
    required this.name,

  });
  static users fromjason(Map<String,dynamic>json)=>users(name: json["nom"]);
}
class userDatasa{
  static final faker=Faker();
  static final List<users>userss=List.generate(50, (index) =>users(name:faker.person.name()));
  static Future<List<users>> getuser(String query) async {
    var url=Uri.parse("http://localhost/jam3iya/stock.php");
    var response= await http.get(Uri.parse("http://localhost/jam3iya/crid1.php"));
    if(response.statusCode==200){
      final List userss= jsonDecode(response.body);

      return userss.map((json) => users.fromjason(json)).where((us){
        final nameLower=us.name.toLowerCase();
        final gueryLower=query.toLowerCase();
        return nameLower.contains(gueryLower);

      }).toList();
    }else{
      throw Exception();
    }


  }
}
class userApi{

  static Future<List<users>> getuser(String query) async {
    var url=Uri.parse("http://localhost/jam3iya/stock.php");
    var response= await http.get(Uri.parse("http://localhost/jam3iya/crid1.php"));
    if(response.statusCode==200){
      final List userss= jsonDecode(response.body);

      return userss.map((json) => users.fromjason(json)).where((us){
        final nameLower=us.name.toLowerCase();
        final gueryLower=query.toLowerCase();
        return nameLower.contains(gueryLower);

      }).toList();
    }else{
      throw Exception();
    }


  }
}