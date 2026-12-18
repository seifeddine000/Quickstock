import 'dart:convert';

import 'package:flutter/widgets.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/services/asset_manifest.dart' as flutter_asset;
import 'package:google_fonts/src/asset_manifest.dart' as google_fonts_asset;
import 'package:quickcounts/inscri/enter.dart';
import 'package:quickcounts/all/historique/historique.dart';
import 'package:quickcounts/all/opiration/add.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';


class MyHomePageProvider extends ChangeNotifier {
  Future getdata(BuildContext context)async{

    var response= await http.get(Uri.parse("http://localhost/jam3iya/crid1.php"));
    var responsebody= jsonDecode(response.body);
    nom_de_produit=nom_de_produit;
    return responsebody;
  }
  Future gedata()async{

    var response= await http.get(Uri.parse("http://localhost/jam3iya/crid1.php"));
    var responsebody= jsonDecode(response.body);
    print(responsebody.toString());
    print("5555555555555555");
    return responsebody;
  }
  Future addata(var text1,text2,text3,text4,text5) async {

    var response = await http.post(Uri.parse("http://localhost/jam3iya/advente.php"), body: {
      "id": text5,
      "nomproduit": text1,
      "prixg": text2,
      "prixt":text3,
      "priixbini": text4,
      "time": DateFormat.yMMMEd().format(DateTime.now())
    });
  }

  Future cri(nom,cridi) async {
    var response = await http.post(Uri.parse("http://localhost/jam3iya/cridi2.php"), body: {
      "nom": nom,
      "cridi":cridi,

    });
  }
  Future cri2(nom) async {
    var response = await http.post(Uri.parse("http://localhost/jam3iya/cridi3.php"), body: {
      "nom": nom,


    });
  }
  TextEditingController text33 = TextEditingController();
  TextEditingController text44 = TextEditingController();
  late List element=[];
  late List testt;
  late List  nom_de_produit=[];
  late List element2=[] ;
  late List test;
  var i=0;
  int j=0;
  Future data()async{
    element2=nom_de_produit;
    return element2;
  }


}