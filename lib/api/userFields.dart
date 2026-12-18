import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/src/services/asset_manifest.dart' as flutter_asset;
import 'package:google_fonts/src/asset_manifest.dart' as google_fonts_asset;
class UserFields{
  static  List prixg=[];
  static  List prix_total=[];
  static  List benefices =[];
  static  List  nom_produit=[];
  static  List  quantite=[];
  static  List  resrte1=[];
  static  List  resrte=[];
  static  List stock=[];
  static  List sell_day=[];
  static  List sell_day_prix_total=[];
  static  List sell_day_nomdeproduit=[];
  static  List sell_day_verssement=[];
  static  List sell_day_credit=[];
  static  List sell_day_user=[];
  static  List sell_day_quantite=[];

  static  List stock1=[];
  static  List vente=[];
  static  List la_quantite_reste=[];
  static  List nb_quantite_reste=[];
  static int nb=0;




  static getDAta_nomproduit()async{
    var response= await http.get(Uri.parse("http://localhost/jam3iya/vessale.php"));
    stock=jsonDecode(response.body);
    for(var i=0;i<=stock.length-1;i++){
      if(stock[i]["etat"]=="treu"){
        nom_produit.add(stock[i]["nomproduit"]);
      }
    }


    return nom_produit;
  }
  static getDAta_stock()async{
    var response= await http.get(Uri.parse("http://localhost/jam3iya/vessale.php"));
    stock=jsonDecode(response.body);
    for(var i=0;i<=stock.length-1;i++){
      if(stock[i]["etat"]=="treu"){
       stock1.add(stock[i]["stock"]);
      }
    }


    return stock1;
  }
  static getDAta_benefice()async{
    var response= await http.get(Uri.parse("http://localhost/jam3iya/vessale.php"));
    stock=jsonDecode(response.body);
    for(var i=0;i<=stock.length-1;i++){
      if(stock[i]["etat"]=="treu"){
        benefices.add(stock[i]["priixbini"]);
      }
    }


    return  benefices;
  }
  static getDAta_prixt()async{
    var response= await http.get(Uri.parse("http://localhost/jam3iya/vessale.php"));
    stock=jsonDecode(response.body);
    for(var i=0;i<=stock.length-1;i++){
      if(stock[i]["etat"]=="treu"){
       prix_total.add(stock[i]["prixt"]);
      }
    }


    return prix_total;
  }
  static getDAta_prixg()async{
    var response= await http.get(Uri.parse("http://localhost/jam3iya/vessale.php"));
    stock=jsonDecode(response.body);
    for(var i=0;i<=stock.length-1;i++){
      if(stock[i]["etat"]=="treu"){
       prixg.add(stock[i]["prixg"]);
      }
    }


    return prixg;
  }
  static getDAta_rest()async{
    var response= await http.get(Uri.parse("http://localhost/jam3iya/vessale.php"));
    var response2= await http.get(Uri.parse("http://localhost/jam3iya/venteh.php"));
    stock=jsonDecode(response.body);
    resrte1=jsonDecode(response2.body);
    for(var i=0;i<=stock.length-1;i++){
      if(stock[i]["etat"]=="treu"){
        la_quantite_reste.add(stock[i]["idd"]);
      }
    }
    for(var i=0;i<=la_quantite_reste.length-1;i++){
      nb=0;
      for(var j=0;j<=resrte1.length-1;j++){
        if(resrte1[j]["id"]==(la_quantite_reste[i]).toString()){
          nb=nb+1;
        }



      }
      nb_quantite_reste.add(nb.toString());
      print(nb);
    }



    return nb_quantite_reste;
  }
  calcule_rest()async{
    var response= await http.get(Uri.parse("http://localhost/jam3iya/vessale.php"));
    var response2= await http.get(Uri.parse("http://localhost/jam3iya/venteh.php"));
    stock=jsonDecode(response.body);
    resrte1=jsonDecode(response2.body);
    for(var i=0;i<=stock.length-1;i++){
      if(stock[i]["etat"]=="treu"){
        la_quantite_reste.add(stock[i]["idd"]);
      }
    }
    for(var i=0;i<=la_quantite_reste.length-1;i++){
      for(var j=0;j<=resrte1.length-1;j++){
        if(resrte1[j]["id"]==la_quantite_reste[i]){
          nb=nb+1;
        }
        nb_quantite_reste.add(nb);
        nb=0;
      }
    }
  }
  static getDAta_nomproduit_sell()async{
    var response= await http.get(Uri.parse("http://localhost/jam3iya/vent.php"));
    sell_day=jsonDecode(response.body);



        sell_day_nomdeproduit.add(sell_day[sell_day.length-1]["nomproduit"]);




    return sell_day_nomdeproduit;
  }
  static getDAta_quantite_sell()async{
    var response= await http.get(Uri.parse("http://localhost/jam3iya/vent.php"));
    sell_day=jsonDecode(response.body);


      sell_day_quantite.add(sell_day[sell_day.length-1]["qt"]);




    return sell_day_quantite;
  }
  static getDAta_versemment_sell()async{
    var response= await http.get(Uri.parse("http://localhost/jam3iya/vent.php"));
    sell_day=jsonDecode(response.body);


      sell_day_verssement.add(sell_day[sell_day.length-1]["verssement"]);




    return sell_day_verssement;
  }
  static getDAta_prixt_sell()async{
    var response= await http.get(Uri.parse("http://localhost/jam3iya/vent.php"));
    sell_day=jsonDecode(response.body);


      sell_day_prix_total.add(sell_day[sell_day.length-1]["prixt"]);




    return sell_day_prix_total;
  }
  static getDAta_Credit_sell()async{
    var response= await http.get(Uri.parse("http://localhost/jam3iya/vent.php"));
    sell_day=jsonDecode(response.body);


      sell_day_credit.add(sell_day[sell_day.length-1]["cridi"]);




    return  sell_day_credit;
  }
  static getDAta_user_sell()async{
    var response= await http.get(Uri.parse("http://localhost/jam3iya/vent.php"));
    sell_day=jsonDecode(response.body);


      sell_day_user.add(sell_day[sell_day.length-1]["user"]);




    return sell_day_user;
  }
  static Future<List> getFields_nomproduit() async =>await getDAta_nomproduit();
  static Future<List> getFields_stock() async =>await getDAta_stock();
  static Future<List> getFields_benefice() async =>await getDAta_benefice();
  static Future<List> getFields_prixt() async =>await getDAta_prixt();
  static Future<List> getFields_prixg() async =>await getDAta_prixg();
  static Future<List> getFields_rest() async =>await getDAta_rest();
  static Future<List> getFields_nomproduit_sell() async =>await  getDAta_nomproduit_sell();
  static Future<List> getFields_quantite_sell() async =>await  getDAta_quantite_sell();
  static Future<List> getFields_versemment_sell() async =>await  getDAta_versemment_sell();
  static Future<List> getFields_prixt_sell() async =>await getDAta_prixt_sell();
  static Future<List> getFields_Credit_sell() async =>await  getDAta_Credit_sell();
  static Future<List> getFields_user_sell() async =>await  getDAta_user_sell();




}