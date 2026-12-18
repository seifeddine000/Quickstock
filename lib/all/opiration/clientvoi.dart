import 'dart:convert';

import 'package:faker/faker.dart';
import 'package:http/http.dart' as http;
class user{
  final String name;
  final String telephone;
  final String NIF;
  final String NIS;
  final String RCN;
  final String adrasse;

  const user({
    required this.name,
    required this.telephone,
    required this.NIF,
    required this.NIS,
    required this.RCN,
    required this.adrasse,

  });
  static user fromjason(Map<String,dynamic>json)=>user(name: json["nom"],telephone:json["numtelephone"],NIF:json["NIF"],NIS:json["NIS"],RCN:json["RCN"],adrasse:json["adrasse"] );
}
class userData{
  static final faker=Faker();
  static final List<user>users=List.generate(50, (index) =>user(name: faker.person.name(), telephone:faker.person.name() , NIF: faker.person.name(),NIS: faker.person.name(), RCN: faker.person.name(),adrasse: faker.person.name(),));
  static Future<List<user>> getuser(String query) async {
    var url=Uri.parse("http://localhost/jam3iya/client.php");
    var response= await http.get(Uri.parse("http://localhost/jam3iya/client.php"));
    if(response.statusCode==200){
      final List users= jsonDecode(response.body);

      return users.map((json) => user.fromjason(json)).where((us){
        final nameLower=us.telephone.toLowerCase();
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
    var url=Uri.parse("http://localhost/jam3iya/client.php");
    var response= await http.get(Uri.parse("http://localhost/jam3iya/client.php"));
    if(response.statusCode==200){
      final List users= jsonDecode(response.body);

      return users.map((json) => user.fromjason(json)).where((us){
        final nameLower=us.telephone.toLowerCase();
        final gueryLower=query.toLowerCase();
        return nameLower.contains(gueryLower);

      }).toList();
    }else{
      throw Exception();
    }


  }
}