import 'dart:async';
import 'dart:convert';
import 'package:flutter/src/services/asset_manifest.dart' as flutter_asset;
import 'package:google_fonts/src/asset_manifest.dart' as google_fonts_asset;
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_typeahead/flutter_typeahead.dart';
import 'package:quickcounts/inscri/ripp.dart';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:quickcounts/inscri/enter.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';


class riparatione extends StatefulWidget {
  var testtt;
  riparatione(this.testtt, {Key? key}) : super(key: key);

  @override
  _riparationeState createState() => _riparationeState();
}

class _riparationeState extends State<riparatione> {
  @override
  Future getdata()async{

    var response= await http.get(Uri.parse("http://localhost/jam3iya/repartion.php"));
    var responsebody= jsonDecode(response.body);
    nom_de_produit=nom_de_produit;
    return responsebody;
  }
  Future gedata()async{

    var response= await http.get(Uri.parse("http://localhost/jam3iya/repartion.php"));
    var responsebody= jsonDecode(response.body);
    test=responsebody;



    print(responsebody.toString());
    print("5555555555555555");

    return responsebody;
  }
 /* Future addata(var text1,text2,text3,text4,text5) async {

    var response = await http.post(Uri.parse("http://localhost/jam3iya/advente.php"), body: {
      "id": text5,
      "nomproduit": text1,
      "prixg": text2,
      "prixt":text3,
      "priixbini": text4,
      "time": DateFormat.yMMMEd().format(DateTime.now())
    });
  }*/
  Future addata(var text1, text2, text3, text4, text5, text6, text7, text8,
      text9, text10, text11, text12, text13, text14, text15, text16) async {
    var response = await http
        .post(Uri.parse("http://localhost/jam3iya/advente.php"), body: {
      "id": text5,
      "nomproduit": text1,
      "prixg": text2,
      "prixt": text3,
      "priixbini": text4,
      "priixbini2": text16,
      "codebar": text6,
      "time": DateFormat.yMMMEd().format(DateTime.now()),
      "unm": (int.parse(text7) *
          int.parse('${DateTime.now().minute}') *
          int.parse('${DateTime.now().year}') *
          int.parse('${DateTime.now().day}') *
          int.parse(DateFormat("MM").format(DateTime.now())))
          .toString(),
      "user": text8,
      "taille": text9,
      "numbon": text10,
      "verssement": text11,
      "cridi": text12,
      "retour": text13,
      "qt": text14,
      "nom": nom,
      "telephone": telephone,
      "prixg2": text15,
    }).then((value) {});
  }
  addd(){
    while(i<=test.length-1){
      if(test[i]["date"]==text1.text) {
        print(test[i]);
        print(i);
        print(test.length);
        text1.clear();
      }
      i++;

    }
  }
  Future cri(etat,phone,id) async {
    print(etat);
    var response = await http.post(Uri.parse("http://localhost/jam3iya/modrip.php"), body: {
      "etat":etat,
      "phone":phone,
      "id":id,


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
  late List testtt=[];
  var boutique;
var testttt=0;
  getboutique()async{
    SharedPreferences boutiquee= await SharedPreferences.getInstance() ;
    boutique=boutiquee.getString("boutique");
    print("ssssssss$boutique");
  }
  double alphaa=100;
  var bluee=12;
  var greeen=142;
  var reed=240;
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
    gedataaa();
    getboutique();
    getall();
    ;
    print("------------");
    print(nom_de_produit);



    // TODO: implement initState
    super.initState();

  }
  late List  nom_de_produit=[];
  late List element2=[] ;
  late List test=[];
  var nomrip=0;
  var avecrip=0;
  var i=0;
  int j=0;
  Future data()async{
    element2=nom_de_produit;
    return element2;
  }
  Future gedataaa()async{

    var response= await http.get(Uri.parse("http://localhost/jam3iya/repartion.php"));
    var responsebody= jsonDecode(response.body);
    testtt=responsebody;

    print(responsebody.toString());
    print("5555555555555555");
    for(var ik=0;ik<=testtt.length-1;ik++){
      if(testtt[ik]["etat"]=="Nom"&& int.parse(testtt[ik]["total"])>0){
        nomrip=nomrip+1;

      }
      if(testtt[ik]["etat"]=="oui"){
        avecrip=avecrip+1;

      }
    }

    return responsebody;
  }



  var all=0;
  var alll=0;
  var total=0;
  var nom="";
  var prenom="";
  var telephone="";

  final _formkey=GlobalKey<FormState>();

  TextEditingController text1=TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          backgroundColor:Color.fromRGBO(reed, greeen, bluee,alphaa),
          title: Text(
              'Reparation',
              style: TextStyle(
                color: Colors.white,
                fontSize: 30,
                letterSpacing: 3,
              )

          ),
          centerTitle: true,
          leading: IconButton(
            icon: Icon(Icons.logout),
            onPressed: () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (context) => enter(boutique)));
            },
          )
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              children: [


                Container(
                  color: Colors.black54,

                  height: MediaQuery.of(context).size.height*0.9,
                  margin: EdgeInsets.only(left: MediaQuery.of(context).size.width*0.002),
                  child:  Card(

                      elevation: 10,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.all(Radius.circular(20))
                      ),
                      child:  Column(
                        children: [
                          SizedBox(
                            height: MediaQuery.of(context).size.height*0.03,
                          ),

                          Center(
                            child: Row(
                              children: [
                                SizedBox(
                                  width: MediaQuery.of(context).size.width*0.3,
                                ),
                                Container(
                                  width: MediaQuery.of(context).size.width*0.25 ,
                                  child: Container(
                                    width: MediaQuery.of(context).size.width*0.25 ,
                                    child: Center(
                                      child:Form(
                                        key: _formkey, child:TypeAheadField<user>(


                                        textFieldConfiguration: TextFieldConfiguration(
                                            decoration: InputDecoration(
                                                prefixIcon: Icon(Icons.search),
                                                hintText: "Le Numèro de Telephone"
                                            )
                                        ),

                                        suggestionsCallback:userData.getuser ,
                                        itemBuilder: (context,user? suggestion){
                                          final user=suggestion!;
                                          return ListTile(
                                            title: Row(
                                              children: [
                                                Text("nom:${user.telephone}   "),

                                              ],
                                            ),
                                            subtitle: Text(user.name),

                                          );
                                        },
                                        onSuggestionSelected: (user? suggestion){
                                          final user=suggestion!;

                                          setState(() {

                                            nom_de_produit.clear();
                                            setState(() {
                                              for(var i=0;i<=test.length-1;i++){
                                                print(test[i]["phone"]==text1.text);
                                                if(test[i]["phone"]==user.name && int.parse(test[i]["total"])>0){

                                                  nom_de_produit.add(test[i]);
                                                }
                                              }
                                            });
                                            setState(() {

                                              nom=nom_de_produit[0]["nom"];



                                            });



                                          });

                                        },

                                      ) ,
                                      ),

                                    ),

                                  ),

                                ),
                                SizedBox(
                                  width: MediaQuery.of(context).size.width*0.05,
                                ),
                                CupertinoButton(child: Text("recherche"),color: Colors.green,padding: EdgeInsets.all(10), onPressed: (){
                                  setState(() {
                                    setState(() {
                                      alll=0;
                                      nom_de_produit.clear();

                                      for(var i=0;i<=test.length-1;i++){
                                        print(test[i]["telephone"]==text1.text);
                                        if(test[i]["telephone"]==text1.text){
                                          alll=alll+(int.parse(test[i]["prixt"])-int.parse(test[i]["cridii"]));
                                          nom_de_produit.add(test[i]);
                                        }
                                      }
                                    });
                                    setState(() {
                                      nom=nom_de_produit[0]["nom"];

                                      telephone=nom_de_produit[0]["phone"];
                                    });



                                  });

                                }),

                              ],
                            ),
                          ),



                          SizedBox(
                            height: MediaQuery.of(context).size.height*0.03,
                          ),
                          Card(


                            child: SingleChildScrollView(
                              child: Column(
                                children: [
                                  Row(
                                    children: [
                                      SizedBox(
                                        width: MediaQuery.of(context).size.width*0.07,
                                      ),
                                      Text(
                                        "Nom:$nom" ,
                                        style: TextStyle(fontSize: 35,
                                        ),
                                      ),
                                      SizedBox(
                                        width: MediaQuery.of(context).size.width*0.11,
                                      ),




                                    ],
                                  ),
                                  SizedBox(
                                    height: MediaQuery.of(context).size.height*0.03,
                                  ),

                                  Column(
                                    children: [
                                      Row(
                                        children: [
                                          Expanded(child: Center(
                                            child: Text("Modele:",style: TextStyle(
                                                fontSize: 27
                                            ),),
                                          )),
                                          Expanded(                                            flex: 1,
                                              child: Center(
                                                child: Text("Prix:",style: TextStyle(
                                                    fontSize: 27
                                                ),),
                                              )),



                                          Expanded(
                                              flex: 1,
                                              child: Center(
                                                child: Text("Date:",style: TextStyle(
                                                    fontSize: 30
                                                ),),
                                              )),
                                          Expanded(
                                              flex: 2,
                                              child: Center(
                                                child: Text("date_retour:",style: TextStyle(
                                                    fontSize: 30
                                                ),),
                                              )),
                                          Expanded(
                                              flex: 2,
                                              child: Center(
                                                child: Text("Problem:",style: TextStyle(
                                                    fontSize: 30
                                                ),),
                                              )),


                                          Expanded(child: Center(
                                            child: Text("Opèration:",style: TextStyle(
                                                fontSize: 30
                                            ),),
                                          )),
                                        ],
                                      ),
                                      Divider(
                                        color: Colors.black,
                                      ),
                                      Container(

                                        child: Center(
                                          child: SingleChildScrollView(
                                            child: Container(


                                              height:MediaQuery.of(context).size.height*0.4,
                                              child: FutureBuilder(
                                                future:data() ,
                                                builder:(BuildContext context , AsyncSnapshot snapshot){
                                                  return  StreamBuilder(stream:Stream.fromFuture(Future((){
                                                    return snapshot.data;
                                                  })),
                                                    builder: (context,snapshott){
                                                      if(!snapshott.hasData){
                                                        return Text("actve votre exmp ou wapserveur");
                                                      }return ListView.builder(
                                                        itemCount: snapshot.data.length,
                                                        itemBuilder: (context, i) {
                                                          return Container(
                                                            child:Column(
                                                              children: [
                                                                ListTile(
                                                                  title:Row(
                                                                    children: [
                                                                      Expanded(child:  Center(
                                                                        child: Text("${snapshot.data[i]['nomproduit']}",style: TextStyle(
                                                                            fontSize: 27
                                                                        ),),
                                                                      ),),
                                                                      Expanded(child:Center(
                                                                        child: Text("${snapshot.data[i]['prixt']}",style: TextStyle(
                                                                            fontSize: 27
                                                                        ),),
                                                                      ), ),



                                                                      Expanded(child:  Container(

                                                                        child: Center(
                                                                          child: Text("${snapshot.data[i]['date']}",style: TextStyle(
                                                                              fontSize: 27
                                                                          ),),
                                                                        ),
                                                                        color:snapshot.data[i]['etat']=="oui"?Colors.green:Colors.red ,
                                                                      ),),
                                                                      Expanded(
                                                                        flex: 2,
                                                                        child:Center(
                                                                          child: Text("${snapshot.data[i]['date_retour']}",style: TextStyle(
                                                                              fontSize: 27
                                                                          ),),
                                                                        ), ),
                                                                      Expanded(
                                                                        flex: 2,
                                                                        child:Center(
                                                                          child: Text("${snapshot.data[i]['problem']}",style: TextStyle(
                                                                              fontSize: 27
                                                                          ),),
                                                                        ), ),


                                                                      Expanded(child: Center(
                                                                        child: IconButton(
                                                                          icon: Icon(
                                                                            Icons.money,
                                                                             color:snapshot.data[i]['etat']=="oui"?Colors.green:Colors.red,
                                                                          ), onPressed: () {

                                                                          showDialog(context: context, builder:(_)=>AlertDialog(
                                                                            content: Container(
                                                                              child: Text("vous être sûr que cette appareille est réparé"),
                                                                            ),
                                                                            actions: [
                                                                              CupertinoButton(child: Text("oui"),color: Colors.red ,onPressed: (){
                                                                                setState(() {
                                                                                  cri("oui",snapshot.data[i]['phone'],(snapshot.data[i]['id']).toString()).then((value) {
                                                                                    print(snapshot.data[i]['phone']);
                                                                                    addata("reparation", snapshot.data[i]["nomproduit"], snapshot.data[i]["prixg"], snapshot.data[i]["prixt"], snapshot.data[i]["prixbene"],"0","0","0","0","0","0","0","0","0","0","0").then((value) {
                                                                                      print("sssssss");

                                                                                      // cri2(text33.text);
                                                                                    });

                                                                                    for(var i=0;i<=test.length-1;i++){
                                                                                      setState(() {

                                                                                          });

                                                                                    }
                                                                                    Navigator.pop(context);
                                                                                  });
                                                                                });
                                                                              }),
                                                                              CupertinoButton(child: Text("anuler"),color: Colors.indigo ,onPressed: (){

                                                                                Navigator.pop(context);
                                                                              })
                                                                            ],
                                                                          ));

                                                                        },
                                                                        ),
                                                                      )),
                                                                      Divider(
                                                                        color: Colors.black,
                                                                        height: 6,
                                                                      )
                                                                    ],
                                                                  ),



                                                                ),
                                                                Divider(
                                                                  color: Colors.black54,
                                                                )
                                                              ],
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
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Center(
                            child: Column(
                              children: [

                                Row(
                                  children: [
                                    SizedBox(
                                      width: MediaQuery.of(context).size.width*0.05,
                                    ),
                                    Container(
                                      child: StreamBuilder(
                                        stream: Stream.fromFuture(Future(() {
                                          return total;
                                        })),
                                        builder: (context, snapshot) {
                                          if (!snapshot.hasData) {
                                            return CircularProgressIndicator();
                                          }
                                          return Center(
                                              child: Row(
                                                children: [
                                                  Text(
                                                    "nom reparer:" + (nomrip.toString()) + "",
                                                    style: TextStyle(fontSize: 40,
                                                        color: Colors.red),
                                                  ),
                                                ],
                                              ));
                                        },
                                      ),
                                    ),
                                    SizedBox(
                                      width: MediaQuery.of(context).size.width*0.15,
                                    ),
                                    Container(
                                      child: StreamBuilder(
                                        stream: Stream.fromFuture(Future(() {
                                          return total;
                                        })),
                                        builder: (context, snapshot) {
                                          if (!snapshot.hasData) {
                                            return CircularProgressIndicator();
                                          }
                                          return Center(
                                              child: Row(
                                                children: [
                                                  Text(
                                                    "reparer:" + (avecrip.toString()) + "",
                                                    style: TextStyle(fontSize: 40,
                                                        color: Colors.green),
                                                  ),
                                                ],
                                              ));
                                        },
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      )
                  ),

                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}