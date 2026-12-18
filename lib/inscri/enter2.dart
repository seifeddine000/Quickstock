import 'dart:convert';
import 'package:flutter/src/services/asset_manifest.dart' as flutter_asset;
import 'package:google_fonts/src/asset_manifest.dart' as google_fonts_asset;
import 'package:flutter/material.dart';
import 'package:quickcounts/all/all/opiration/clientachat.dart';
import 'package:quickcounts/all/historique/historique.dart';
import 'package:quickcounts/all/opiration/add.dart';
import 'package:quickcounts/all/opiration/opp.dart';
import 'package:quickcounts/all/opiration/satate.dart';
import 'package:quickcounts/all/satate/cridi.dart';
import 'package:quickcounts/inscri/enter.dart';
import 'package:particles_flutter/particles_flutter.dart';
import 'package:lottie/lottie.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;



class enter2 extends StatefulWidget {
  const enter2({Key? key}) : super(key: key);

  @override
  State<enter2> createState() => _enter2State();
}

class _enter2State extends State<enter2> {
  var mott;
  var telephonee;
  var userb;
  var boutique;
  var logd;
  List testtt =[];

  getmotdepass() async {
    SharedPreferences mot = await SharedPreferences.getInstance();
    mott = mot.getString("motdepass");
    SharedPreferences mottt = await SharedPreferences.getInstance();
    telephonee = mottt.getString("ppp");
    print("liiiiiiiiiiiiiiiiiiiiiiiiiiiii$mott");
    SharedPreferences use = await SharedPreferences.getInstance();
    userb = use.getString("user");

  }
  getboutique() async {

      SharedPreferences boutiquee = await SharedPreferences.getInstance();
      boutique = boutiquee.getString("boutique");
      print(boutique);
      SharedPreferences logo = await SharedPreferences.getInstance();
      logd = logo.getString("logo");
      print("liiiiiiiiiiiiiiiiiiiiiiiiiiiii$logd");

  }
  Future gedataaa() async {
    var response =
    await http.get(Uri.parse("http://localhost/jam3iya/crid1.php"));
    var responsebody = jsonDecode(response.body);
    testtt = responsebody;

    print(responsebody.toString());
    print("5555555555555555");

    return responsebody;
  }
  void initState() {
      getboutique();
      getmotdepass();
      gedataaa();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Stack(
          children: [
            Container(
              width: MediaQuery.of(context).size.width*1,
              height:MediaQuery.of(context).size.height*1 ,
              color: Colors.black,

              child:Center(
                child: Image.asset("image/SDB_GETION.gif",fit: BoxFit.cover,width: MediaQuery.of(context).size.width*0.999,height:MediaQuery.of(context).size.height*0.999 ),
              ),
            ),
            Container(
              padding: EdgeInsets.only(top: MediaQuery.of(context).size.height*0.3,left: MediaQuery.of(context).size.width*0.22),
              child: Column(
                children: [
                  Row(
                    children: [
                      Column(
                        children: [
                          ElevatedButton(onPressed: (){
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => mott == "yes"
                                        ? historique()
                                        : enter(boutique)));
                          }, child: Image.asset("image/history.png",width: MediaQuery.of(context).size.width*0.09,),
                              style:ElevatedButton.styleFrom(
                                backgroundColor: Colors.white24,
                              )

                          ),
                          Text("historique",style: TextStyle(
                            fontSize: 30,
                            color: Colors.white,
                          ),)
                        ],
                      ),
                      SizedBox(
                        width: MediaQuery.of(context).size. width*0.05,
                      ),
                      Column(
                        children: [
                          ElevatedButton(

                              onPressed: (){
                                Navigator.push(context,
                                    MaterialPageRoute(builder: (context) => add()));
                          },

                              child: Image.asset("image/addpackage.png",width: MediaQuery.of(context).size.width*0.09,),

                              style:ElevatedButton.styleFrom(
                                backgroundColor: Colors.white24,
                              )
                          ),
                          Text("Ajouter produit",style: TextStyle(
                              fontSize: 30,
                            color: Colors.white,

                          ),)
                        ],
                      ),
                      SizedBox(
                        width: MediaQuery.of(context).size. width*0.05,
                      ),
                      Column(
                        children: [
                          ElevatedButton(onPressed: (){
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => enter(boutique)));
                          }, child: Image.asset("image/sale.png",width: MediaQuery.of(context).size.width*0.09,),
                              style:ElevatedButton.styleFrom(
                                backgroundColor: Colors.white24,
                              )
                          ),
                          Text("La caisse",style: TextStyle(
                              fontSize: 30,
                            color: Colors.white,
                          ),)
                        ],
                      ),
                      SizedBox(
                        width: MediaQuery.of(context).size. width*0.025,
                      ),
                      Column(
                        children: [
                          ElevatedButton(onPressed: (){
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => cridi(testtt)));
                          }, child: Image.asset("image/loan.png",width: MediaQuery.of(context).size.width*0.09,),
                              style:ElevatedButton.styleFrom(
                                backgroundColor: Colors.white24,
                              )
                          ),
                          Text("Dettes de clients",style: TextStyle(
                              fontSize: 30,
                            color: Colors.white,
                          ),)
                        ],
                      ),
                    ],
                  ),
                  SizedBox(
                    height: MediaQuery.of(context).size.height*0.07,
                  ),
                  Row(
                    children: [
                      Column(
                        children: [
                          ElevatedButton(onPressed: (){

                          }, child: Image.asset("image/client.png",width: MediaQuery.of(context).size.width*0.09,),

                              style:ElevatedButton.styleFrom(
                                backgroundColor: Colors.white24,
                              )
                          ),
                          Text("List de clients",style: TextStyle(
                              fontSize: 30,
                            color: Colors.white,
                          ),)
                        ],
                      ),
                      SizedBox(
                        width: MediaQuery.of(context).size. width*0.05,
                      ),
                      Column(
                        children: [
                          ElevatedButton(onPressed: (){

                          }, child: Image.asset("image/monitoring.png",width: MediaQuery.of(context).size.width*0.09,),
                              style:ElevatedButton.styleFrom(
                                backgroundColor: Colors.white24,
                              )
                          ),
                          Text("Statistique",style: TextStyle(
                              fontSize: 30,
                            color: Colors.white,
                          ),)
                        ],
                      ),
                      SizedBox(
                        width: MediaQuery.of(context).size. width*0.05,
                      ),
                      Column(
                        children: [
                          ElevatedButton(onPressed: (){
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) =>
                                    mott == "yes" ? opp() : enter(boutique)));
                          }, child: Image.asset("image/programmer.png",width: MediaQuery.of(context).size.width*0.09,),
                              style:ElevatedButton.styleFrom(
                                backgroundColor: Colors.white24,
                              )


                          ),
                          Text("Utilisateur",style: TextStyle(
                              fontSize: 30,
                            color: Colors.white,
                          ),)
                        ],
                      ),
                      SizedBox(
                        width: MediaQuery.of(context).size. width*0.05,
                      ),
                      Column(
                        children: [
                          ElevatedButton(onPressed: (){

                          }, child: Image.asset("image/truck.png",width: MediaQuery.of(context).size.width*0.09,),
                            style:ElevatedButton.styleFrom(
                              backgroundColor: Colors.white24,
                            )




                          ),
                          Text("Fournisseur",style: TextStyle(
                              fontSize: 30,

                            color: Colors.white,
                          ),)
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            )

          ],
        )
      ),
    );
  }
}
