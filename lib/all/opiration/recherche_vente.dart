import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:quickcounts/all/historique/historique.dart';
import 'package:quickcounts/all/opiration/add.dart';
import 'package:quickcounts/all/opiration/opp.dart';
import 'package:quickcounts/all/opiration/satate.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/src/services/asset_manifest.dart' as flutter_asset;
import 'package:google_fonts/src/asset_manifest.dart' as google_fonts_asset;
class recherche_vente extends StatefulWidget {
  var text1;
  recherche_vente(this.text1 ) ;

  @override
  _recherche_venteState createState() => _recherche_venteState();
}

class _recherche_venteState extends State<recherche_vente> {
 late List vente;
  late List vente2;
  late List vente3;
 Future getdata()async{

   var response= await http.get(Uri.parse("http://localhost/jam3iya/venteh.php"));
   var responsebody= jsonDecode(response.body);
   vente=responsebody;
   print(vente);
   print("ssssssssssss");

   return responsebody;
 }
 Future dataa()async{
    for(var i=0;i<=vente.length-1;i++){
      if(vente[i]["date"]=="2021-10-20"){
        vente2.add(vente[i]);
      }


    }
    print(vente2);
    return vente2;
  }
 Future data()async{
   vente3=vente2;
   return vente3;
 }


  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getdata();
    dataa();
    data();


  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              children: [
                Card(
                  elevation: 5,


                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.all(Radius.circular(20))
                  ),
                  child:Container(
                    width: MediaQuery.of(context).size.width*0.22,
                    height: MediaQuery.of(context).size.height*0.9,



                    child: Column(
                      children: [
                        SizedBox(
                          height: MediaQuery.of(context).size.height*0.02,
                        ),



                        SizedBox(
                          height: MediaQuery.of(context).size.height*0.05,
                        ),
                        CupertinoButton(child:Text("statistique"),color: Color(
                            0xfffb5607),padding: EdgeInsets.only(left: MediaQuery.of(context).size.width*0.055,right: MediaQuery.of(context).size.width*0.055), onPressed: (){
                          Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) =>state()));

                        }),
                        SizedBox(
                          height: MediaQuery.of(context).size.height*0.05,
                        ),
                        CupertinoButton(child:Text("      ajouter       "),color: Color(
                            0xffff006e), padding: EdgeInsets.only(left: MediaQuery.of(context).size.width*0.045,right: MediaQuery.of(context).size.width*0.045),onPressed: (){
                          Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) =>add()));
                        }),
                        SizedBox(
                          height: MediaQuery.of(context).size.height*0.05,
                        ),
                        CupertinoButton(child:Text("historique"),color: Color(
                            0xff3a86ff),padding: EdgeInsets.only(left: MediaQuery.of(context).size.width*0.055,right: MediaQuery.of(context).size.width*0.055), onPressed: (){
                          Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) =>historique()));

                        }),
                        SizedBox(
                          height: MediaQuery.of(context).size.height*0.05,
                        ),
                        CupertinoButton(child:Text("persone"),padding: EdgeInsets.only(left: MediaQuery.of(context).size.width*0.055,right: MediaQuery.of(context).size.width*0.055),color: Colors.deepPurple, onPressed: (){
                          Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) =>opp()));
                        }),



                      ],
                    ),
                  ),
                ) ,
                Container(
                  width: MediaQuery.of(context).size.width*0.7,
                  margin: EdgeInsets.only(left: MediaQuery.of(context).size.width*0.23),
                  child:  Card(

                      elevation: 5,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.all(Radius.circular(20))
                      ),
                      child:  Column(
                        children: [
                          SizedBox(
                            height: MediaQuery.of(context).size.height*0.03,
                          ),

                          Row(
                            children: [
                              SizedBox(
                                width: MediaQuery.of(context).size.width*0.2,
                              ),
                              Container(
                                width: MediaQuery.of(context).size.width*0.25 ,
                                child: Center(
                                  child: CupertinoSearchTextField(

                                    placeholder: "la date de vente expl (2020-09-21)",
                                    style: TextStyle(
                                        fontSize: 20
                                    ),

                                  ),

                                ),

                              ),
                              SizedBox(
                                width: MediaQuery.of(context).size.width*0.05,
                              ),
                              CupertinoButton(child:Text("recherch"), color: Colors.green,padding: EdgeInsets.only(top:MediaQuery.of(context).size.height*0.01,bottom: MediaQuery.of(context).size.height*0.01,left: MediaQuery.of(context).size.height*0.03,right: MediaQuery.of(context).size.height*0.03),onPressed:(){

                              })
                            ],
                          ),
                          Card(
                            elevation: 0,

                            child: SingleChildScrollView(
                              child: Container(
                                margin: EdgeInsets.only(left: MediaQuery.of(context).size.width*0.02),

                                height:MediaQuery.of(context).size.height*0.83,
                                width: MediaQuery.of(context).size.height*12,
                                child:  FutureBuilder(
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
                                                title:  Text((snapshot.data[i]['nomproduit']).toString()),
                                                subtitle: Row(
                                                  children: [
                                                    Text("prix :${snapshot.data[i]['prixt']} DA"),
                                                    SizedBox(
                                                      width: MediaQuery.of(context).size.width*0.05,
                                                    ),
                                                    Text("time :${snapshot.data[i]['time']}"),
                                                    Text("time :$i"),
                                                  ],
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
                            ),
                          )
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
