import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/services/asset_manifest.dart' as flutter_asset;
import 'package:google_fonts/src/asset_manifest.dart' as google_fonts_asset;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:quickcounts/all/historique/historique.dart';
import 'package:http/http.dart' as http;
import 'package:quickcounts/all/opiration/add.dart';
import 'package:quickcounts/all/opiration/opp.dart';
import 'package:quickcounts/all/opiration/satate.dart';

class sortie extends StatefulWidget {
  const sortie({Key? key}) : super(key: key);

  @override
  _sortieState createState() => _sortieState();
}

class _sortieState extends State<sortie> {
  Future getdata()async{

    var response= await http.get(Uri.parse("http://localhost/jam3iya/show.php"));
    var responsebody= jsonDecode(response.body);
    nom_de_produit=nom_de_produit;
    return responsebody;
  }
  Future gedata()async{

    var response= await http.get(Uri.parse("http://localhost/jam3iya/show.php"));
    var responsebody= jsonDecode(response.body);
    test=responsebody;

    print(responsebody.toString());
    print("5555555555555555");

    return responsebody;
  }
  late List element=[];
  double alphaa=100;
  var bluee=12;
  var greeen=142;
  var reed=240;
  var mott;
  var langage2;
  getboutiquelist() async {

    SharedPreferences mot = await SharedPreferences.getInstance();
    mott = mot.getString("motdepass");
    SharedPreferences langage = await SharedPreferences.getInstance();
    langage2=langage.getString("langage");
    print(langage2);
  }
  getall()async{
    SharedPreferences aplpha= await SharedPreferences.getInstance() ;
    setState(() {
      alphaa=aplpha.getDouble("alpha")!;
      print(alphaa);

      bluee=aplpha.getInt("blue")!;
      print(bluee);
      reed=aplpha.getInt("red")!;
      print(reed);
      greeen=aplpha.getInt("green")!;
      print(greeen);
    });
  }
  void initState() {
    gedata();
    getboutique();
    getall();
    getboutiquelist();


    // TODO: implement initState
    super.initState();
  }
  late List  nom_de_produit=[];
  late List element2=[] ;
  late List test;
  late List liste_of_user=[];
  int j=0;
  Future data()async{
    element2=nom_de_produit;
    return element2;
  }
  TextEditingController text1=TextEditingController();
  var boutique;

  getboutique()async{
    SharedPreferences boutiquee= await SharedPreferences.getInstance() ;
    boutique=boutiquee.getString("boutique");
    print(boutique);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              children: [
                Container(
                  margin: EdgeInsets.only(left: MediaQuery.of(context).size.width*0.4),
                  width: MediaQuery.of(context).size.width*0.42,
                  child: Card(
                    elevation: 10,


                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.all(Radius.circular(20))
                    ),
                    child:Container(
                      width: MediaQuery.of(context).size.width*0.2,
                      height: MediaQuery.of(context).size.height*0.79,




                      child:Column(
                        children: [
                          SizedBox(
                            height: MediaQuery.of(context).size.height*0.02,
                          ),
                          Row(
                            children: [
                              SizedBox(
                                width: MediaQuery.of(context).size.width*0.02,
                              ),
                              Container(
                                width: MediaQuery.of(context).size.width*0.25 ,
                                child: Center(
                                  child: CupertinoSearchTextField(

                                    placeholder: "le num de telephone ",
                                    style: TextStyle(
                                        fontSize: 20
                                    ),
                                    controller: text1,
                                    onTap: (){
                                      setState(() {
                                        nom_de_produit.clear();
                                        text1.clear();
                                      });
                                    },

                                  ),

                                ),

                              ),
                              SizedBox(
                                width: MediaQuery.of(context).size.width*0.05,
                              ),
                              CupertinoButton(child: Text("recherche"),color: Colors.green,padding: EdgeInsets.all(10), onPressed: (){

                                setState(() {
                                  for(var i=0;i<=test.length-1;i++){
                                    print(test[i]["card"]==text1.text);
                                    if(test[i]["card"]==text1.text){
                                      nom_de_produit.add(test[i]);

                                      if(liste_of_user.isEmpty){
                                        liste_of_user.add(test[i]["date"]);
                                      }else if(liste_of_user.contains(test[i]["date"])==false){
                                        liste_of_user.add(test[i]["date"]);
                                      }
                                    }

                                  }



                                });

                              }),

                            ],
                          ),
                          SizedBox(height: MediaQuery.of(context).size.height*0.02,),
                          Card(
                            elevation: 0,


                            child: SingleChildScrollView(
                              child: Container(
                                child: SingleChildScrollView(
                                  child: Container(
                                    height:MediaQuery.of(context).size.height*0.65,
                                    child: FutureBuilder(
                                      future:data() ,
                                      builder:(BuildContext context , AsyncSnapshot snapshot){

                                        return  StreamBuilder(stream:Stream.fromFuture(Future((){
                                          return snapshot.data;
                                        })) ,


                                          builder: (context,snapshott){
                                            if(!snapshott.hasData){
                                              return Text("actve votre exmp ou wapserveur");
                                            }return ListView.builder(
                                              itemCount: snapshot.data.length,
                                              itemBuilder: (context, i) {
                                                return Container(
                                                  child: ListTile(
                                                    title:  Text((snapshot.data[i]['nom']).toString()),
                                                    subtitle: Row(
                                                      children: [
                                                        Text("prenom :${snapshot.data[i]['prenom']} "),
                                                        SizedBox(
                                                          width: MediaQuery.of(context).size.width*0.05,
                                                        ),
                                                        Text("time :${snapshot.data[i]['date']}"),

                                                      ],
                                                    ),
                                                    leading: CircleAvatar(
                                                      backgroundColor: Colors.deepOrange,
                                                      radius: MediaQuery.of(context).size.width * 0.017,
                                                      backgroundImage: AssetImage("image/homme.png"),
                                                    ),
                                                    trailing:IconButton(
                                                      icon: Icon(
                                                          Icons.clear
                                                      ),
                                                      onPressed: (){
                                                        setState(() {
                                                          var r=i;
                                                          print(r);

                                                          print(snapshot.data[i]);


                                                        });


                                                      },
                                                      tooltip: "supprimer",
                                                    ) ,

                                                  ),

                                                );
                                              },

                                            );
                                          },

                                        ) ;


                                      },

                                    ),
                                  ),
                                ),
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  ) ,
                ),
                Container(
                  width: MediaQuery.of(context).size.width*0.35,
                  height: MediaQuery.of(context).size.height*0.8,
                  margin: EdgeInsets.only(left: MediaQuery.of(context).size.width*0.01),
                  child:  Card(
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.all(Radius.circular(20))
                    ),
                    elevation: 18,

                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          SizedBox(
                            height: MediaQuery.of(context).size.height*0.02,
                          ),
                          Text ("votre utulisateur",style: TextStyle(
                            fontSize: 25
                          ),),
                          Container(


                            height:MediaQuery.of(context).size.height*0.85,
                            width: MediaQuery.of(context).size.height*1.5,
                            child: FutureBuilder(
                              future: getdata(),
                              builder:(BuildContext context , AsyncSnapshot snapshot){

                                return  StreamBuilder(stream:Stream.fromFuture(Future((){
                                  return snapshot.data;
                                })) ,


                                  builder: (context,snapshott){
                                    if(!snapshott.hasData){
                                      return Text("actve votre exmp ou wapserveur");
                                    }return ListView.builder(
                                      itemCount: snapshot.data.length,
                                      itemBuilder: (context, i) {
                                        return Container(
                                          child: ListTile(
                                            title:  Row(
                                              children: [
                                                Text("nom: ${snapshot.data[i]['nom']}"),
                                                SizedBox(
                                                  height: MediaQuery.of(context).size.height*0.02,
                                                ),
                                                Text(" prenom: ${snapshot.data[i]['prenom']}")

                                              ],
                                            ),
                                            subtitle: Row(
                                              children: [


                                                Text(" temp de conection : ${snapshot.data[i]['date']}"),
                                                Text("   Telephone: ${snapshot.data[i]['card']}"),
                                              ],
                                            ),
                                            leading:CircleAvatar(
                                              backgroundColor: Colors.deepOrange,
                                              radius: MediaQuery.of(context).size.width * 0.017,
                                              backgroundImage: AssetImage("image/homme.png"),
                                            ),

                                          ),

                                        );
                                      },

                                    );
                                  },

                                ) ;


                              },

                            ),


                          ),
                        ],
                      ),
                    ),
                  ),

                ),
              ],
            ),
            Row(
              children: [
                SizedBox(
                  width: MediaQuery.of(context).size.width*0.2,
                ),
                SizedBox(
                  width: MediaQuery.of(context).size.width*0.18,
                  height: MediaQuery.of(context).size.height*0.12,
                  child: Card(
                    elevation: 10,
                    shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.all(Radius.circular(12))
                    ),
                    child: Container(
                      decoration:  BoxDecoration(
                          color:Color.fromRGBO(reed, greeen, bluee, 200),
                          borderRadius: BorderRadius.all(Radius.circular(12))
                      ),

                      child: SizedBox(

                        child: Column(
                          children: [

                            Container(

                              child: StreamBuilder(stream:Stream.fromFuture(Future((){
                                return liste_of_user;
                              })) ,

                                builder: (context,snapshot){
                                  if(!snapshot.hasData){
                                    return CircularProgressIndicator();
                                  }return Center(
                                      child:  mott=="yes"?  Text(langage2=="Francer"?"nombre de seance de travaille:":"عدد مرات العمل",style:TextStyle(

                                        fontSize: MediaQuery.of(context).size.width*0.015,

                                      ),): Text("benefices:00DA",style:TextStyle(

                                        fontSize: 27,

                                      ),)
                                  );
                                },

                              ),),
                            Container(

                              child: StreamBuilder(stream:Stream.fromFuture(Future((){
                                return liste_of_user;
                              })) ,

                                builder: (context,snapshot){
                                  if(!snapshot.hasData){
                                    return CircularProgressIndicator();
                                  }return Center(
                                      child:  mott=="yes"?  Text(langage2=="Francer"?"${liste_of_user.length}":"${liste_of_user.length}",style:TextStyle(

                                        fontSize: MediaQuery.of(context).size.width*0.015,

                                      ),): Text("benefices:00DA",style:TextStyle(

                                        fontSize: 27,

                                      ),)
                                  );
                                },

                              ),),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),

                SizedBox(
                  width: MediaQuery.of(context).size.width*0.01,
                ),
                SizedBox(
                  width: MediaQuery.of(context).size.width*0.18,
                  height: MediaQuery.of(context).size.height*0.12,
                  child: Card(
                    elevation: 10,
                    shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.all(Radius.circular(12))
                    ),
                    child: Container(
                      decoration:  BoxDecoration(
                          color:Color.fromRGBO(reed, greeen, bluee, 200),
                          borderRadius: BorderRadius.all(Radius.circular(12))
                      ),

                      child: SizedBox(

                        child: Column(
                          children: [

                            Container(

                              child: StreamBuilder(stream:Stream.fromFuture(Future((){
                                return liste_of_user;
                              })) ,

                                builder: (context,snapshot){
                                  if(!snapshot.hasData){
                                    return CircularProgressIndicator();
                                  }return Center(
                                      child:  mott=="yes"?  Text(langage2=="Francer"?"Nombre des moi de  travaille :":"عدد أشهر العمل",style:TextStyle(

                                        fontSize: MediaQuery.of(context).size.width*0.015,

                                      ),): Text("benefices:00DA",style:TextStyle(

                                        fontSize: 27,

                                      ),)
                                  );
                                },

                              ),),
                            Container(

                              child: StreamBuilder(stream:Stream.fromFuture(Future((){
                                return liste_of_user;
                              })) ,

                                builder: (context,snapshot){
                                  if(!snapshot.hasData){
                                    return CircularProgressIndicator();
                                  }return Center(
                                      child:  mott=="yes"?  Text(langage2=="Francer"?((liste_of_user.length)/30).toStringAsFixed(2):((liste_of_user.length)/30).toStringAsFixed(2),style:TextStyle(

                                        fontSize: MediaQuery.of(context).size.width*0.015,

                                      ),): Text("benefices:00DA",style:TextStyle(

                                        fontSize: 27,

                                      ),)
                                  );
                                },

                              ),),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
               /* SizedBox(
                  width: MediaQuery.of(context).size.width*0.01,
                ),
                SizedBox(
                  width: MediaQuery.of(context).size.width*0.18,
                  height: MediaQuery.of(context).size.height*0.12,
                  child: Card(
                    elevation: 10,
                    shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.all(Radius.circular(12))
                    ),
                    child: Container(
                      decoration:  BoxDecoration(
                          color:Color.fromRGBO(reed, greeen, bluee, 200),
                          borderRadius: BorderRadius.all(Radius.circular(12))
                      ),

                      child: SizedBox(

                        child: Column(
                          children: [

                            Container(

                              child: StreamBuilder(stream:Stream.fromFuture(Future((){
                                return liste_of_user;
                              })) ,

                                builder: (context,snapshot){
                                  if(!snapshot.hasData){
                                    return CircularProgressIndicator();
                                  }return Center(
                                      child:  mott=="yes"?  Text(langage2=="Francer"?"revenu du travailleur:":"مدخول العامل",style:TextStyle(

                                        fontSize: MediaQuery.of(context).size.width*0.015,

                                      ),): Text("benefices:00DA",style:TextStyle(

                                        fontSize: 27,

                                      ),)
                                  );
                                },

                              ),),
                            Container(

                              child: StreamBuilder(stream:Stream.fromFuture(Future((){
                                return liste_of_user;
                              })) ,

                                builder: (context,snapshot){
                                  if(!snapshot.hasData){
                                    return CircularProgressIndicator();
                                  }return Center(
                                      child:  mott=="yes"?  Text(langage2=="Francer"?"${liste_of_user.length}":"${liste_of_user.length}",style:TextStyle(

                                        fontSize: MediaQuery.of(context).size.width*0.015,

                                      ),): Text("benefices:00DA",style:TextStyle(

                                        fontSize: 27,

                                      ),)
                                  );
                                },

                              ),),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),*/


              ],
            ),
          ],
        ),
      ),
    );
  }
}
