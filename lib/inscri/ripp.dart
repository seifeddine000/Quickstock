import 'dart:convert';
import 'package:flutter/src/services/asset_manifest.dart' as flutter_asset;
import 'package:google_fonts/src/asset_manifest.dart' as google_fonts_asset;
import 'package:faker/faker.dart';

import 'package:http/http.dart' as http;
class user{
  final String name;
  final String telephone;
  final String numbon;


  const user({
    required this.name,
    required this.telephone,
    required this.numbon,

  });
  static user fromjason(Map<String,dynamic>json)=>user(name: json["phone"],telephone:json["nom"],numbon: json["numbon"] );
}
class userData{
  static final faker=Faker();
  static final List<user>users=List.generate(50, (index) =>user(name: faker.phoneNumber.us(), telephone:faker.person.name(), numbon:faker.person.name() ));
  static Future<List<user>> getuser(String query) async {
    var url=Uri.parse("http://localhost/jam3iya/stock.php");
    var response= await http.get(Uri.parse("http://localhost/jam3iya/repartion.php"));
    if(response.statusCode==200){
      final List users= jsonDecode(response.body);

      return users.map((json) => user.fromjason(json)).where((us){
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

  static Future<List<user>> getuser(String query) async {
    var url=Uri.parse("http://localhost/jam3iya/stock.php");
    var response= await http.get(Uri.parse("http://localhost/jam3iya/repartion.php"));
    if(response.statusCode==200){
      final List users= jsonDecode(response.body);

      return users.map((json) => user.fromjason(json)).where((us){
        final nameLower=us.name.toLowerCase();
        final gueryLower=query.toLowerCase();
        return nameLower.contains(gueryLower);

      }).toList();
    }else{
      throw Exception();
    }


  }
}