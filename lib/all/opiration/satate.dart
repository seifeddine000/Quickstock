import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';


import 'package:http/http.dart' as http;
import 'package:quickcounts/all/all/opiration/chart.dart';
import 'package:quickcounts/all/satate/DDD.dart';
import 'package:quickcounts/inscri/chartmois.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/src/services/asset_manifest.dart' as flutter_asset;
import 'package:google_fonts/src/asset_manifest.dart' as google_fonts_asset;
import 'package:quickcounts/inscri/enter.dart';
import 'package:percent_indicator/percent_indicator.dart';
class state extends StatefulWidget {
  const state({Key? key}) : super(key: key);

  @override
  _stateState createState() => _stateState();
}

class _stateState extends State<state> {
  late List jour=[];
  late List anne=[];
  late List moisss=[];
  late List jourv=[];
  late List annev=[];
  late List moisssv=[];
  double jou=0 ;
  double jou1=0;
  double mois=0;
  double mois1=0;
  double annee=0;
  double annee1=0;
  double moisv=0;
  double mois1v=0;
  double anneev=0;
  double anneevm=0;
  double annee1v=0;
  late List test=[];
  late List datavente=[];
  var totalevente=0.0;
  var totalevente2=0.0;
  var totalstock=0.0;
  var totalstock2=0.0;
  var grosstock=0.0;
  var grosstock2=0.0;
  var grosvente=0.0;
  var grosvente2=0.0;
  late List testtt =[];
  somme(){
    for(var i=0;i<=testtt.length-1;i++){
      all=all+(int.parse(testtt[i]["prixt"])-int.parse(testtt[i]["cridii"]));
      versement1= versement1+int.parse(testtt[i]["cridii"]);
    }


    print(all);
  }
  Future gedataaa()async{

    var response= await http.get(Uri.parse("http://localhost/jam3iya/crid1.php"));
    var responsebody= jsonDecode(response.body);
    testtt=responsebody;

    print(responsebody.toString());
    print("5555555555555555");
    setState(() {
      somme();
    });
    return responsebody;
  }
  var all=0;
  var versement1=0;
  var totale_modele;
  var nembre_artical=0;
  //Sssssssssss

  int diff=0;
  int difftotal=0;
  Future<void> fetchData() async {
    final response = await http.get(Uri.parse('http://localhost/jam3iya/statistic.php'));

    if (response.statusCode == 200) {
      // Parse the JSON response
      final Map<String, dynamic> data = json.decode(response.body);

      // Access the data
      int totalStock = int.parse(data['total_stock']);
      int totalVente = int.parse( data['total_vente']);
       diff = data['diff'];

      // Now you can use these values in your Flutter app
      print('Total Stock: $totalStock');
      print('Total Vente: $totalVente');
      print('Difference: $diff');
    } else {
      // Handle any errors here
      print('Failed to fetch data');
    }
  }
  Future<void> fetchTotalData() async {
    final response = await http.get(Uri.parse('http://localhost/jam3iya/statisticTotal.php'));

    if (response.statusCode == 200) {
      // Parse the JSON response
      final Map<String, dynamic> data = json.decode(response.body);

      // Access the data
      int totalStock = int.parse(data['total_stock']);
      int totalVente = int.parse( data['total_vente']);
      difftotal = data['diff'];

      // Now you can use these values in your Flutter app
      print('Total Stock: $totalStock');
      print('Total Vente: $totalVente');
      print('Difference: $diff');
    } else {
      // Handle any errors here
      print('Failed to fetch data');
    }
  }

  Future gedata() async {
    var response =
    await http.get(Uri.parse("http://localhost/jam3iya/vessale.php"));
    var responsebody = jsonDecode(response.body);
    test = responsebody;



   setState(() {
    /* getventee().then((value){
       calcule_some_vente_and_stock();
     });*/
     getttdata();

   });

    return responsebody;
  }
  var resultfinal;
/*  Future getventee() async {
    var response =
    await http.get(Uri.parse("http://localhost/jam3iya/get_true_vente.php"));
    var responsebody = jsonDecode(response.body);
    datavente = responsebody;






  }*/
  Future calcule_some_vente_and_stock()async{
    setState((){
      for(var i=0 ; i<= test.length-1;i++){

        nembre_artical=nembre_artical+1;


        totalstock=(double.parse(test[i]["prixt"])*double.parse(test[i]["stock"]))+totalstock;
        grosstock=(double.parse(test[i]["prixg"])*double.parse(test[i]["stock"]))+grosstock;
        totalstock2=(double.parse(test[i]["prixt"])*double.parse(test[i]["stock"]))+totalstock2;
        grosstock2=(double.parse(test[i]["prixg2"])*double.parse(test[i]["stock"]))+grosstock2;
      }



      print("ssss2 ${grosstock-grosvente}");
      print("ssss3  ${grosstock}");
      print("ssss1 ${grosvente}");

        for(var s=0;s<=datavente.length-1;s++){
          totalevente=totalevente+(double.parse(datavente[s]["prixt"])*double.parse(datavente[s]["qt"]));
          grosvente=grosvente+(double.parse(datavente[s]["prixg"])*double.parse(datavente[s]["qt"]));
          totalevente2=totalevente2+(double.parse(datavente[s]["prixt"])*double.parse(datavente[s]["qt"]));
          grosvente2=grosvente2+(double.parse(datavente[s]["prixg2"])*double.parse(datavente[s]["qt"]));
        }

      print("VE3${grosvente}");
      print("VE1 ${totalevente}");
      print("VE1 ${totalevente}");
      print("FINALL${grosstock-grosvente}");
      resultfinal=grosstock-grosvente;
      print(resultfinal);
    });


  }
  //SSSSSSSSSSSS
 /* Future getdata()async{

    var response= await http.get(Uri.parse("http://localhost/jam3iya/year.php"));
    var responsebody= jsonDecode(response.body);
    jour=responsebody;
    setState(() {

     calcule_plus_vente_par_anee();
    });

    return responsebody;
  }*/
  Future gettdata()async{

    var response= await http.get(Uri.parse("http://localhost/jam3iya/vent.php"));
    var responsebody= jsonDecode(response.body);
   anne=responsebody;


    return responsebody;
  }
  Future getttdata()async{

    var response= await http.get(Uri.parse("http://localhost/jam3iya/mois.php"));
    var responsebody= jsonDecode(response.body);
    moisss=responsebody;
    setState(() {
      calcule_plus_vente_par_mois();
      calcule_moin_vente_par_mois();

    });

    return responsebody;
  }
  Future getdatav()async{

    var response= await http.get(Uri.parse("http://localhost/jam3iya/vessaleanne.php"));
    var responsebody= jsonDecode(response.body);
    jourv=responsebody;
    setState(() {
      for(var js=0; js<= jourv.length-1;js++){
        anneev =((double.parse(jourv[js]['priixbini'])*(double.parse(jourv[js]['stock']))))+anneev;
        annee1v =((double.parse(jourv[js]['prixg']))*(double.parse(jourv[js]['stock'])))+annee1v;


      }

    });


    return responsebody;
  }
  late List users=[];
  Future get_user()async{

    var response= await http.get(Uri.parse("http://localhost/jam3iya/user.php"));
    var responsebody= jsonDecode(response.body);
    users=responsebody;
    return responsebody;
  }

  late List totalemois;
  double tmois1=0;
  double tmois2=0;
  Future gettdatav()async{

    var response= await http.get(Uri.parse("http://localhost/jam3iya/vessalemois.php"));
    var responsebody= jsonDecode(response.body);
    totalemois=responsebody;
    setState(() {
      for(var js=0; js<=totalemois.length-1;js++){
        tmois1 =((double.parse( totalemois[js]['priixbini'])*(double.parse( totalemois[js]['stock']))))+tmois1;
        tmois2 =((double.parse( totalemois[js]['prixg']))*(double.parse( totalemois[js]['stock'])))+tmois2;


      }

    });


    return responsebody;
  }


  @override
  void initState() {
    // TODO: implement initState
    gedata();
    fetchData();
    fetchTotalData();
    getboutique();
    //getdata();
    gettdata();
    getttdata();
    gedataaa();
    get_user();

    getall();
    getdatav();

    gettdatav();
    super.initState();
  }
  var boutique;

  getboutique()async{
    SharedPreferences boutiquee= await SharedPreferences.getInstance() ;
    boutique=boutiquee.getString("boutique");

  }
  double alphaa=100;
  var bluee=12;
  var greeen=142;
  var reed=240;
  var langage2;
  getall()async{
    SharedPreferences aplpha= await SharedPreferences.getInstance() ;
    SharedPreferences langage = await SharedPreferences.getInstance();
    setState(() {
      alphaa=aplpha.getDouble("alpha")!;


      bluee=aplpha.getInt("blue")!;

      reed=aplpha.getInt("red")!;

      greeen=aplpha.getInt("green")!;


      langage2=langage.getString("langage");

    });
  }
   int max =0;
  int val1=0;
  int val11=0;
 int min=0 ;
  var nom_produit="NO";
  var nom_pro="No";
  var nom_produit_m="NO";
  var nom_pro_m="No";
  int max_pour =0;
  int val1_pour=0;
  int val11_pour=0;
  int mi_pourn=0 ;
  var nom_produit_pour="ff";
  var nom_pro_pour="fff";
  var nom_produit_m_pour="ff";
  var nom_pro_m_pour="fff";
   Future calcule_plus_vente_par_mois()async{
     max=0;
     //print(test);
     setState(() {
       for(var p=0;p<=test.length-1;p++){
         nom_produit=test[p]["nomproduit"];
         //print(nom_produit);
         val1=0;
         for(var v=0;v<= moisss.length-1;v++){
           if(test[p]["codebar"]==moisss[v]["codebar"]){
             val1=int.parse(moisss[v]["qt"])+val1;
           }
         }
         if(max==0){
           max==val1;
           nom_pro=nom_produit;
         }
         if(max<=val1){
           max=val1;
           nom_pro=nom_produit;
         }

       }
     });


   }
  Future calcule_plus_vente_par_anee()async{
    max_pour=0;
    //print(test);
    setState(() {
      for(var p=0;p<=test.length-1;p++){
        nom_produit_pour=test[p]["nomproduit"];
        val1_pour=0;
        for(var v=0;v<= jour.length-1;v++){
          if(test[p]["codebar"]==jour[v]["codebar"]){
            val1_pour=int.parse(jour[v]["qt"])+val1_pour;
          }
        }
        if(max_pour==0){
          max=val1_pour;
          nom_pro=nom_produit;
        }
        if(max_pour<=val1_pour){
          max_pour=val1_pour;
          nom_pro_pour=nom_produit_pour;
        }

      }
    });


  }
   Future  calcule_moin_vente_par_mois()async{
     min=0;
     //print(test);
    setState(() {
      for(var p=0;p<=test.length-1;p++){
        nom_produit_m=test[p]["nomproduit"];
        val11=0;
        for(var v=0;v<= moisss.length-1;v++){
          if(test[p]["codebar"]==moisss[v]["codebar"]){
            val11=int.parse(moisss[v]["qt"])+val11;
          }
        }
        if(min==0){
          min=val11;
          nom_pro_m=nom_produit_m;
        }
        if(min>=val11){
          min=val11;
          nom_pro_m=nom_produit_m;
        }

      }
    });
   }
  @override
  Widget build(BuildContext context) {
    return Scaffold(


        body:SingleChildScrollView(
          child: Column(
            children: [
              Stack(

                children: [
//langage2=="Francer"?"tableau de bord":"لوحة التحكم"
                  Container(
                    margin: EdgeInsets.only(top: MediaQuery.of(context).size.height*0.03,left: MediaQuery.of(context).size.width*0.01),
                    child:  SingleChildScrollView(
                      child: Column(
                        children: [
                          Row(
                            children: [

                              Text(langage2=="Francer"?"Tableau de bord":"لوحة التحكم",style:  GoogleFonts.oswald(

                                  fontSize: MediaQuery.of(context).size.width*0.021),
                                textAlign: TextAlign.start,

                              ),
                              SizedBox(
                                width: MediaQuery.of(context).size.width*0.3,
                              ),

                            ],
                          ),
                          SizedBox(
                            height: MediaQuery.of(context).size.height*0.01,
                          ),
                          Row(
                            children: [
                              SizedBox(
                                width: MediaQuery.of(context).size.width*0.01,
                              ),
                              Card(
                                elevation: 15,
                                shape: const RoundedRectangleBorder(
                                    borderRadius: BorderRadius.all(Radius.circular(12))
                                ),
                                child: Container(

                                  decoration: const BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.all(Radius.circular(12))
                                  ),
                                  width: MediaQuery.of(context).size.width*0.22,
                                  height:MediaQuery.of(context).size.height*0.15,

                                  child:Center(
                                    child: Column(
                                  children: [
                                    SizedBox(
                                      height: MediaQuery.of(context).size.height*0.02,
                                    ),
                                    Row(
                                      children: [
                                        Text(langage2=="Francer"?"Stock Total actuellement":"المخزون حاليا",style: TextStyle(
                                            fontSize: MediaQuery.of(context).size.width*0.015 ,color: Colors.black
                                        ),),
                                        SizedBox(
                                          width: MediaQuery.of(context).size.width*0.01,
                                        ),
                                        Icon(Icons.attach_money_rounded,color: Colors.green,),
                                        SizedBox(
                                          width: MediaQuery.of(context).size.width*0.005,
                                        ),
                                        Icon(Icons.storage,color: Colors.red,)
                                      ],
                                    ),
                                    SizedBox(
                                      height: MediaQuery.of(context).size.height*0.03,
                                    ),
                                    StreamBuilder(stream:Stream.fromFuture(Future((){
                                      return difftotal;
                                    })) ,

                                      builder: (context,snapshot){
                                        if(!snapshot.hasData){
                                          return const CircularProgressIndicator();
                                        }return Center(
                                            child:  Text(langage2=="Francer"?"${(difftotal).toStringAsFixed(2)}DA":"${(difftotal).toStringAsFixed(2)}دج",style:TextStyle(

                                                fontSize: MediaQuery.of(context).size.width*0.015 ,color: Colors.black
                                            ),)
                                        );
                                      },

                                    ),




                                  ],
                                    ),
                                  ),

                                ),
                              ),
                              SizedBox(
                                width: MediaQuery.of(context).size.width*0.03,
                              ),
                              Card(
                                elevation: 15,
                                shape: const RoundedRectangleBorder(
                                    borderRadius: BorderRadius.all(Radius.circular(12))
                                ),
                                child: Container(

                                  decoration: const BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.all(Radius.circular(12))
                                  ),
                                  width: MediaQuery.of(context).size.width*0.22,
                                  height:MediaQuery.of(context).size.height*0.15,

                                  child:Center(
                                    child: Column(
                                  children: [
                                    SizedBox(
                                      height: MediaQuery.of(context).size.height*0.02,
                                    ),
                                    Row(
                                      children: [
                                        Text(langage2=="Francer"?"Stock Gros actuellement":"المخزون بالجملة حاليا",style: TextStyle(
                                            fontSize: MediaQuery.of(context).size.width*0.015 ,color: Colors.black
                                        ),),
                                        SizedBox(
                                          width: MediaQuery.of(context).size.width*0.01,
                                        ),
                                        Icon(Icons.attach_money_rounded,color: Colors.green,),
                                        SizedBox(
                                          width: MediaQuery.of(context).size.width*0.005,
                                        ),
                                        Icon(Icons.storage,color: Colors.red,)
                                      ],
                                    ),
                                    SizedBox(
                                      height: MediaQuery.of(context).size.height*0.03,
                                    ),
                                    
                                    SizedBox(
                                      width: MediaQuery.of(context).size.width*0.005,
                                    ),
                                    StreamBuilder(stream:Stream.fromFuture(Future((){
                                      return diff;
                                    })) ,

                                      builder: (context,snapshot){
                                        if(!snapshot.hasData){
                                          return const CircularProgressIndicator();
                                        }return Center(
                                            child:  Text(langage2=="Francer"?"${(diff).toStringAsFixed(2)}DA":"${(diff).toStringAsFixed(2)}دج",style:TextStyle(

                                                fontSize: MediaQuery.of(context).size.width*0.015 ,color: Colors.black
                                            ),)
                                        );
                                      },

                                    ),




                                  ],
                                    ),
                                  ),

                                ),
                              ),
                              SizedBox(
                                width: MediaQuery.of(context).size.width*0.03,
                              ),
                              Card(
                                elevation: 15,
                                shape: const RoundedRectangleBorder(
                                    borderRadius: BorderRadius.all(Radius.circular(12))
                                ),
                                child: Container(

                                  decoration: const BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.all(Radius.circular(12))
                                  ),
                                  width: MediaQuery.of(context).size.width*0.25,
                                  height:MediaQuery.of(context).size.height*0.15,

                                  child:Center(
                                    child: Column(
                                  children: [
                                    SizedBox(
                                      height: MediaQuery.of(context).size.height*0.02,
                                    ),
                                    Row(
                                      children: [
                                        Text(langage2=="Francer"?"Stock M.gros actuellement":"المخزون م.الجملة حاليا",style: TextStyle(
                                            fontSize: MediaQuery.of(context).size.width*0.015 ,color: Colors.black
                                        ),),
                                        SizedBox(
                                          width: MediaQuery.of(context).size.width*0.01,
                                        ),
                                        Icon(Icons.attach_money_rounded,color: Colors.green,),
                                        SizedBox(
                                          width: MediaQuery.of(context).size.width*0.005,
                                        ),
                                        Icon(Icons.storage,color: Colors.red,)
                                      ],
                                    ),
                                    SizedBox(
                                      height: MediaQuery.of(context).size.height*0.03,
                                    ),
                                    StreamBuilder(stream:Stream.fromFuture(Future((){
                                      return diff;
                                    })) ,

                                      builder: (context,snapshot){
                                        if(!snapshot.hasData){
                                          return const CircularProgressIndicator();
                                        }return Center(
                                            child:  Text(langage2=="Francer"?"${(diff).toStringAsFixed(2)}DA":"${(diff).toStringAsFixed(2)}دج",style:TextStyle(

                                                fontSize: MediaQuery.of(context).size.width*0.015 ,color: Colors.black
                                            ),)
                                        );
                                      },

                                    ),



                                  ],
                                    ),
                                  ),

                                ),
                              ),

                            ],
                          ),
                          SizedBox(
                            height: MediaQuery.of(context).size.height*0.02,
                          ),
                          Row(
                            children: [
                              SizedBox(
                                width: MediaQuery.of(context).size.width*0.05,
                              ),
                              Card(
                                elevation: 15,
                                shape: const RoundedRectangleBorder(
                                    borderRadius: BorderRadius.all(Radius.circular(12))
                                ),
                                child: Container(

                                  decoration: const BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.all(Radius.circular(12))
                                  ),
                                  width: MediaQuery.of(context).size.width*0.2,
                                  height:MediaQuery.of(context).size.height*0.15,

                                  child:ElevatedButton(
                                      style:ElevatedButton.styleFrom(
                                        backgroundColor: Colors.white,
                                        shape: RoundedRectangleBorder(
                                            borderRadius:
                                            BorderRadius.circular(
                                                12.0)),

                                      ),
                                      onPressed: (){

                                      }, child:Center(
                                    child: Column(
                                      children: [
                                        SizedBox(
                                          height: MediaQuery.of(context).size.height*0.03,
                                        ),
                                        Row(
                                          children: [
                                            Text(langage2=="Francer"?"le moins vendu du mois:":": المنتج الأقل مبيعا في الشهر",style: TextStyle(
                                                fontSize: MediaQuery.of(context).size.width*0.013 ,color: Colors.black
                                            ),),
                                            SizedBox(
                                              width: MediaQuery.of(context).size.width*0.005,
                                            ),
                                            Icon(Icons.arrow_downward,color: Colors.red,)
                                          ],
                                        ),


                                        SizedBox(
                                          height: MediaQuery.of(context).size.height*0.01,
                                        ),
                                        Container(
                                          alignment: Alignment.center,


                                          child: StreamBuilder(stream:Stream.fromFuture(Future((){
                                            return nom_pro_m;
                                          })) ,

                                            builder: (context,snapshot){
                                              if(!snapshot.hasData){
                                                return const CircularProgressIndicator();
                                              }return Center(
                                                  child:  Text(nom_pro_m,style:TextStyle(
                                                    fontSize: MediaQuery.of(context).size.width*0.014 ,color: Colors.black,

                                                  ),)
                                              );
                                            },

                                          ),
                                        ),



                                        SizedBox(
                                          height: MediaQuery.of(context).size.height*0.01,
                                        ),



                                      ],
                                    ),
                                  )),

                                ),
                              ),
                              SizedBox(
                                width: MediaQuery.of(context).size.width*0.03,
                              ),
                              Card(
                                elevation: 15,
                                shape: const RoundedRectangleBorder(
                                    borderRadius: BorderRadius.all(Radius.circular(12))
                                ),
                                child: Container(

                                  decoration: const BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.all(Radius.circular(12))
                                  ),
                                  width: MediaQuery.of(context).size.width*0.2,
                                  height:MediaQuery.of(context).size.height*0.15,

                                  child:ElevatedButton(
                                      style:ElevatedButton.styleFrom(
                                        backgroundColor: Colors.white,
                                        shape: RoundedRectangleBorder(
                                            borderRadius:
                                            BorderRadius.circular(
                                                12.0)),

                                      ),
                                      onPressed: (){

                                      }, child:Center(
                                    child: Column(
                                      children: [
                                        SizedBox(
                                          height: MediaQuery.of(context).size.height*0.03,
                                        ),
                                        Row(
                                          children: [
                                            Text(langage2=="Francer"?"le plus vendu de l'année:":": المنتج الأكثر مبيعا في العام",style: TextStyle(
                                                fontSize: MediaQuery.of(context).size.width*0.013 ,color: Colors.black
                                            ),),
                                            SizedBox(
                                              width: MediaQuery.of(context).size.width*0.005,
                                            ),
                                            Icon(Icons.arrow_upward,color: Colors.green,)
                                          ],
                                        ),


                                        SizedBox(
                                          height: MediaQuery.of(context).size.height*0.01,
                                        ),
                                        Container(
                                          alignment: Alignment.center,


                                          child: StreamBuilder(stream:Stream.fromFuture(Future((){
                                            return nom_pro_pour;
                                          })) ,

                                            builder: (context,snapshot){
                                              if(!snapshot.hasData){
                                                return const CircularProgressIndicator();
                                              }return Center(
                                                  child:  Text(nom_pro_pour,style:TextStyle(
                                                    fontSize: MediaQuery.of(context).size.width*0.014 ,color: Colors.black,

                                                  ),)
                                              );
                                            },

                                          ),
                                        ),



                                        SizedBox(
                                          height: MediaQuery.of(context).size.height*0.01,
                                        ),



                                      ],
                                    ),
                                  )),

                                ),
                              ),
                              SizedBox(
                                width: MediaQuery.of(context).size.width*0.03,
                              ),
                              Card(
                                elevation: 15,
                                shape: const RoundedRectangleBorder(
                                    borderRadius: BorderRadius.all(Radius.circular(12))
                                ),
                                child: Container(

                                  decoration: const BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.all(Radius.circular(12))
                                  ),
                                  width: MediaQuery.of(context).size.width*0.2,
                                  height:MediaQuery.of(context).size.height*0.15,

                                  child:ElevatedButton(
                                      style:ElevatedButton.styleFrom(
                                        backgroundColor: Colors.white,
                                        shape: RoundedRectangleBorder(
                                            borderRadius:
                                            BorderRadius.circular(
                                                12.0)),

                                      ),
                                      onPressed: (){

                                      }, child:Center(
                                    child: Column(
                                      children: [
                                        SizedBox(
                                          height: MediaQuery.of(context).size.height*0.03,
                                        ),
                                        Row(
                                          children: [
                                            Text(langage2=="Francer"?"le plus vendu du mois:":": المنتج الأكثر مبيعا في الشهر",style: TextStyle(
                                                fontSize: MediaQuery.of(context).size.width*0.013 ,color: Colors.black
                                            ),),
                                            SizedBox(
                                              width: MediaQuery.of(context).size.width*0.005,
                                            ),
                                            Icon(Icons.arrow_upward,color: Colors.green,)
                                          ],
                                        ),


                                        SizedBox(
                                          height: MediaQuery.of(context).size.height*0.01,
                                        ),
                                        Container(
                                          alignment: Alignment.center,


                                          child: StreamBuilder(stream:Stream.fromFuture(Future((){
                                            return nom_pro;
                                          })) ,

                                            builder: (context,snapshot){
                                              if(!snapshot.hasData){
                                                return const CircularProgressIndicator();
                                              }return Center(
                                                  child:  Text(nom_pro,style:TextStyle(
                                                    fontSize: MediaQuery.of(context).size.width*0.014 ,color: Colors.black,

                                                  ),)
                                              );
                                            },

                                          ),
                                        ),



                                        SizedBox(
                                          height: MediaQuery.of(context).size.height*0.01,
                                        ),



                                      ],
                                    ),
                                  )),

                                ),
                              ),



                            ],
                          ),
                          SizedBox(
                            height: MediaQuery.of(context).size.height*0.02,
                          ),
                          Row(
                            children: [
                              SizedBox(
                                width: MediaQuery.of(context).size.width*0.05,
                              ),
                              Card(
                                elevation: 15,
                                shape: const RoundedRectangleBorder(
                                    borderRadius: BorderRadius.all(Radius.circular(12))
                                ),
                                child: Container(

                                  decoration: const BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.all(Radius.circular(12))
                                  ),
                                  width: MediaQuery.of(context).size.width*0.2,
                                  height:MediaQuery.of(context).size.height*0.15,

                                  child:ElevatedButton(
                                      style:ElevatedButton.styleFrom(
                                        backgroundColor: Colors.white,
                                        shape: RoundedRectangleBorder(
                                            borderRadius:
                                            BorderRadius.circular(
                                                12.0)),

                                      ),
                                      onPressed: (){

                                      }, child:Center(
                                    child: Column(
                                      children: [
                                        SizedBox(
                                          height: MediaQuery.of(context).size.height*0.03,
                                        ),
                                        Row(
                                          children: [
                                            Text(langage2=="Francer"?"Crédits des clients:":":الديون الزبائن",style: TextStyle(
                                                fontSize: MediaQuery.of(context).size.width*0.014 ,color: Colors.black
                                            ),),
                                            SizedBox(
                                              width: MediaQuery.of(context).size.width*0.005,
                                            ),
                                            Icon(Icons.money,color: Colors.red,)
                                          ],
                                        ),


                                        SizedBox(
                                          height: MediaQuery.of(context).size.height*0.01,
                                        ),
                                        Container(
                                          child: StreamBuilder(
                                            stream: Stream.fromFuture(Future(() {
                                              return all;
                                            })),
                                            builder: (context, snapshot) {
                                              if (!snapshot.hasData) {
                                                return CircularProgressIndicator();
                                              }
                                              return Center(
                                                  child: Row(
                                                    children: [
                                                      Text(langage2=="Francer"?"" + (all.toString()) + "DA":"" + (all.toString()) + "دج",
                                                        style: TextStyle(fontSize: 20,color: Colors.black),
                                                      ),
                                                    ],
                                                  ));
                                            },
                                          ),
                                        ),



                                        SizedBox(
                                          height: MediaQuery.of(context).size.height*0.01,
                                        ),



                                      ],
                                    ),
                                  )),

                                ),
                              ),
                              SizedBox(
                                width: MediaQuery.of(context).size.width*0.03,
                              ),
                              Card(
                                elevation: 15,
                                shape: const RoundedRectangleBorder(
                                    borderRadius: BorderRadius.all(Radius.circular(12))
                                ),
                                child: Container(

                                  decoration: const BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.all(Radius.circular(12))
                                  ),
                                  width: MediaQuery.of(context).size.width*0.2,
                                  height:MediaQuery.of(context).size.height*0.15,

                                  child:ElevatedButton(
                                      style:ElevatedButton.styleFrom(
                                        backgroundColor: Colors.white,
                                        shape: RoundedRectangleBorder(
                                            borderRadius:
                                            BorderRadius.circular(
                                                12.0)),

                                      ),
                                      onPressed: (){

                                      }, child:Center(
                                    child: Column(
                                      children: [
                                        SizedBox(
                                          height: MediaQuery.of(context).size.height*0.03,
                                        ),
                                        Row(
                                          children: [
                                            Text(langage2=="Francer"?"Nombre des employés:":": عدد العمال",style: TextStyle(
                                                fontSize: MediaQuery.of(context).size.width*0.014 ,color: Colors.black
                                            ),),
                                            SizedBox(
                                              width: MediaQuery.of(context).size.width*0.005,
                                            ),
                                            Icon(Icons.people,color: Colors.green,)
                                          ],
                                        ),


                                        SizedBox(
                                          height: MediaQuery.of(context).size.height*0.01,
                                        ),
                                        Container(
                                          alignment: Alignment.center,


                                          child: StreamBuilder(stream:Stream.fromFuture(Future((){
                                            return nom_pro_pour;
                                          })) ,

                                            builder: (context,snapshot){
                                              if(!snapshot.hasData){
                                                return const CircularProgressIndicator();
                                              }return Center(
                                                  child:  Text("${users.length}",style:TextStyle(
                                                    fontSize: MediaQuery.of(context).size.width*0.013 ,color: Colors.black,

                                                  ),)
                                              );
                                            },

                                          ),
                                        ),



                                        SizedBox(
                                          height: MediaQuery.of(context).size.height*0.01,
                                        ),



                                      ],
                                    ),
                                  )),

                                ),
                              ),
                              SizedBox(
                                width: MediaQuery.of(context).size.width*0.03,
                              ),
                              Card(
                                elevation: 15,
                                shape: const RoundedRectangleBorder(
                                    borderRadius: BorderRadius.all(Radius.circular(12))
                                ),
                                child: Container(

                                  decoration: const BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.all(Radius.circular(12))
                                  ),
                                  width: MediaQuery.of(context).size.width*0.2,
                                  height:MediaQuery.of(context).size.height*0.15,

                                  child:ElevatedButton(
                                      style:ElevatedButton.styleFrom(
                                        backgroundColor: Colors.white,
                                        shape: RoundedRectangleBorder(
                                            borderRadius:
                                            BorderRadius.circular(
                                                12.0)),

                                      ),
                                      onPressed: (){

                                      }, child:Center(
                                    child: Column(
                                      children: [
                                        SizedBox(
                                          height: MediaQuery.of(context).size.height*0.03,
                                        ),
                                        Row(
                                          children: [
                                            Text(langage2=="Francer"?"Nombre de produits:":": عدد أنواع المنتجات",style: TextStyle(
                                                fontSize: MediaQuery.of(context).size.width*0.013 ,color: Colors.black
                                            ),),
                                            SizedBox(
                                              width: MediaQuery.of(context).size.width*0.005,
                                            ),
                                            Icon(Icons.production_quantity_limits,color: Colors.amber,)
                                          ],
                                        ),


                                        SizedBox(
                                          height: MediaQuery.of(context).size.height*0.01,
                                        ),
                                        Container(
                                          alignment: Alignment.center,


                                          child: StreamBuilder(stream:Stream.fromFuture(Future((){
                                            return nembre_artical;
                                          })) ,

                                            builder: (context,snapshot){
                                              if(!snapshot.hasData){
                                                return const CircularProgressIndicator();
                                              }return Center(
                                                  child:  Text(nembre_artical.toString(),style:TextStyle(
                                                    fontSize: MediaQuery.of(context).size.width*0.014 ,color: Colors.black,

                                                  ),)
                                              );
                                            },

                                          ),
                                        ),



                                        SizedBox(
                                          height: MediaQuery.of(context).size.height*0.01,
                                        ),



                                      ],
                                    ),
                                  )),

                                ),
                              ),



                            ],
                          ),
                          SizedBox(
                            height: MediaQuery.of(context).size.height*0.02,
                          ),
                          Row(
                            children: [
                              Row(
                                children: [
                                  SizedBox(
                                    width: MediaQuery.of(context).size.width*0.03,
                                  ),
                                  Card(
                                    elevation: 15,
                                    shape: const RoundedRectangleBorder(
                                        borderRadius: BorderRadius.all(Radius.circular(12))
                                    ),
                                    child: Container(

                                      decoration: const BoxDecoration(
                                          color: Colors.white,
                                          borderRadius: BorderRadius.all(Radius.circular(12))
                                      ),
                                      width: MediaQuery.of(context).size.width*0.35,
                                      height:MediaQuery.of(context).size.height*0.35 ,

                                      child:ElevatedButton(
                                          style:ElevatedButton.styleFrom(
                                            backgroundColor: Colors.white,
                                            shape: RoundedRectangleBorder(
                                                borderRadius:
                                                BorderRadius.circular(
                                                    12.0)),

                                          ),

                                          onPressed: (){

                                          }, child:Center(
                                        child: Column(
                                          children: [
                                            SizedBox(
                                              height: MediaQuery.of(context).size.height*0.03,
                                            ),
                                            Text(langage2=="Francer"?" Vente Par  annee":"البيع في السنة",style: TextStyle(
                                                fontSize: MediaQuery.of(context).size.width*0.018 ,color: Colors.black
                                            ),),
                                            SizedBox(
                                              height: MediaQuery.of(context).size.height*0.005,
                                            ),
                                            Container(
                                              decoration: const BoxDecoration(
                                                  color: Colors.white,
                                                  borderRadius: BorderRadius.all(Radius.circular(12))
                                              ),
                                              height: MediaQuery.of(context).size.width*0.135,
                                              child: SizedBox(),
                                            ),







                                          ],
                                        ),
                                      )),

                                    ),
                                  ),

                                  SizedBox(
                                    width: MediaQuery.of(context).size.width*0.03,
                                  ),
                                  Card(
                                    elevation: 15,
                                    shape: const RoundedRectangleBorder(
                                        borderRadius: BorderRadius.all(Radius.circular(12))
                                    ),
                                    child: Container(

                                      decoration: const BoxDecoration(
                                          color: Colors.white,
                                          borderRadius: BorderRadius.all(Radius.circular(12))
                                      ),
                                      width: MediaQuery.of(context).size.width*0.35,
                                      height:MediaQuery.of(context).size.height*0.35 ,

                                      child:ElevatedButton(
                                        style:ElevatedButton.styleFrom(
                                          backgroundColor: Colors.white,
                                          shape: RoundedRectangleBorder(
                                              borderRadius:
                                              BorderRadius.circular(
                                                  12.0)),

                                        ),
                                        onPressed: (){

                                        },
                                        child: Center(
                                          child: SingleChildScrollView(
                                            child: Column(
                                              children: [
                                                SizedBox(
                                                  height: MediaQuery.of(context).size.height*0.02,
                                                ),
                                                Text(langage2=="Francer"?"Vente Par  Mois":"البيع شهريا",style: TextStyle(
                                                    fontSize: MediaQuery.of(context).size.width*0.018 ,color: Colors.black
                                                ),),
                                                SizedBox(
                                                  height: MediaQuery.of(context).size.height*0.005,
                                                ),
                                                Container(
                                                  decoration: const BoxDecoration(
                                                      color: Colors.white,
                                                      borderRadius: BorderRadius.all(Radius.circular(12))
                                                  ),
                                                  height: MediaQuery.of(context).size.width*0.135,
                                                  child:  SizedBox(),
                                                ),




                                              ],
                                            ),
                                          ),
                                        ),
                                      ),

                                    ),
                                  ),

                                  //vente par jour

                                ],
                              ),
                            ],
                          ),
                          SizedBox(
                            height: MediaQuery.of(context).size.height*0.05,
                          ),






                        ],
                      ),
                    ),
                  )
                ],
              )
            ],
          ),
        )




    );
  }
}
