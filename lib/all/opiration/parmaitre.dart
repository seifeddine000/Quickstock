import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:quickcounts/all/opiration/constriore.dart';
import 'package:quickcounts/inscri/enter.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/src/services/asset_manifest.dart' as flutter_asset;
import 'package:google_fonts/src/asset_manifest.dart' as google_fonts_asset;

class paramaitre extends StatefulWidget {
  const paramaitre({Key? key}) : super(key: key);

  @override
  _paramaitreState createState() => _paramaitreState();
}

class _paramaitreState extends State<paramaitre> {
  TextEditingController text1 = TextEditingController();
  TextEditingController text2 = TextEditingController();
  TextEditingController text3 = TextEditingController();
  TextEditingController text4 = TextEditingController();
  TextEditingController text5 = TextEditingController();
  Future adddata(x,y,z,d,c) async {
print("oki");
    var response = await http.post(Uri.parse("http://localhost/jam3iya/utulisateur.php"), body: {

      "nom":x,
      "prenom":y,
      "date":z,
      "card": d,
      "mot_de_pass":c

    });
  }
  var boutique;

  getboutique()async{
    SharedPreferences boutiquee= await SharedPreferences.getInstance() ;
    boutique=boutiquee.getString("boutique");
    print(boutique);
  }
  late double alphaa=0;
  late int bluee=0;
  late int  greeen=0;
  late int  reed=0;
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

  @override
  void initState() {
    // TODO: implement initState
    getboutique();
    getall();
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body:  SingleChildScrollView(
        child: Column(
          children: [
            Stack(

              children: [
                Container(
                  height: MediaQuery.of(context).size.height*1,
                  width:MediaQuery.of(context).size.width*1,
                  color: Colors.white,
                  child: Image.asset("image/work.gif",fit: BoxFit.fill,),

                ),
                Container(
                  margin: EdgeInsets.only(top: MediaQuery.of(context).size.height*0.03,right: MediaQuery.of(context).size.width*0.4),
                  child:  Center(
                    child: Container(
                      child: Card(

                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.all(Radius.circular(15))
                        ),
                        elevation: 20,
                        child: Container(
                          width: MediaQuery.of(context).size.width * 0.4,
                          child: Column(
                            children: [
                              SizedBox(
                                height: MediaQuery.of(context).size.height * 0.02,
                              ),
                              Form(
                                  child: Container(
                                    width: MediaQuery.of(context).size.width * 0.3,
                                    child: Column(
                                      children: [
                                        SizedBox(
                                          height: MediaQuery.of(context).size.height*0.03,
                                        ),
                                        Center(
                                            child: StreamBuilder(stream:Stream.fromFuture(Future((){
                                              return num;
                                            })) ,


                                              builder: (context,snapshott){
                                                if(!snapshott.hasData){
                                                  return Text("actve votre exmp ou wapserveur");
                                                }return Center(
                                                  child: Text("information",style:TextStyle(
                                                    fontSize: 25,
                                                  ),),
                                                );
                                              },

                                            )



                                        ),
                                        SizedBox(
                                          height: MediaQuery.of(context).size.height*0.02,
                                        ),
                                        TextFormField(
                                          decoration: InputDecoration(
                                            focusColor: Colors.red,
                                            fillColor: Colors.red,
                                            icon: Icon(
                                              Icons.person,
                                            ),
                                            border: OutlineInputBorder(
                                              borderRadius: BorderRadius.all(
                                                Radius.circular(7),
                                              ),
                                            ),
                                            hoverColor: Colors.red,
                                            hintText: "le prenom de persone",
                                            helperText: "le prenom de persone",
                                            labelText: "le prenom de persone",
                                          ),
                                          controller: text2,
                                        ),
                                        SizedBox(
                                          height:
                                          MediaQuery.of(context).size.height * 0.02,
                                        ),
                                        TextFormField(
                                          decoration: InputDecoration(
                                            focusColor: Colors.red,
                                            fillColor: Colors.red,
                                            icon: Icon(
                                              Icons.person,
                                            ),
                                            border: OutlineInputBorder(
                                              borderRadius: BorderRadius.all(
                                                Radius.circular(7),
                                              ),
                                            ),
                                            hoverColor: Colors.red,
                                            hintText: "le nom de persone",
                                            helperText: "nom de persone",
                                            labelText: "Nom",
                                          ),
                                          controller: text1,
                                        ),
                                        SizedBox(
                                          height:
                                          MediaQuery.of(context).size.height * 0.02,
                                        ),
                                        TextFormField(
                                          controller: text5,
                                          decoration: InputDecoration(
                                            focusColor: Colors.red,
                                            fillColor: Colors.red,
                                            icon: Icon(
                                              Icons.keyboard_control_sharp,
                                            ),
                                            border: OutlineInputBorder(
                                              borderRadius: BorderRadius.all(
                                                Radius.circular(7),
                                              ),
                                            ),
                                            hoverColor: Colors.red,
                                            hintText: "mot de pass",
                                            helperText: "mot de pass",
                                            labelText: "mot de pass",
                                          ),
                                        ),
                                        SizedBox(
                                          height:
                                          MediaQuery.of(context).size.height * 0.02,
                                        ),
                                        TextFormField(
                                          controller: text3,
                                          decoration: InputDecoration(
                                            focusColor: Colors.red,
                                            fillColor: Colors.red,
                                            icon: Icon(
                                              Icons.date_range,
                                            ),
                                            border: OutlineInputBorder(
                                              borderRadius: BorderRadius.all(
                                                Radius.circular(7),
                                              ),
                                            ),
                                            hoverColor: Colors.red,
                                            hintText: "date de naissance",
                                            helperText: "date de naissance",
                                            labelText: "date de naissance",
                                          ),
                                        ),
                                        SizedBox(
                                          height:
                                          MediaQuery.of(context).size.height * 0.02,
                                        ),
                                        TextFormField(
                                          controller: text4,
                                          decoration: InputDecoration(
                                            focusColor: Colors.red,
                                            fillColor: Colors.red,
                                            icon: Icon(
                                              Icons.phone_android,
                                            ),
                                            border: OutlineInputBorder(
                                              borderRadius: BorderRadius.all(
                                                Radius.circular(7),
                                              ),
                                            ),
                                            hoverColor: Colors.red,
                                            hintText: "telephone",
                                            helperText: "telephonee",
                                            labelText: "telephone",
                                          ),
                                        ),
                                        SizedBox(
                                          height:
                                          MediaQuery.of(context).size.height * 0.02,
                                        ),
                                        CupertinoButton(
                                            child: Text("ajouter"),
                                            color: Colors.deepPurple,
                                            onPressed: () {
                                             setState(() {
                                               adddata(text1.text,text2.text,text3.text,text4.text,text5.text).then((value){
                                                 text1.clear();
                                                 text2.clear();
                                                 text3.clear();
                                                 text4.clear();
                                                 text5.clear();
                                               });
                                             });

                                            }),
                                        SizedBox(
                                          height:
                                          MediaQuery.of(context).size.height * 0.01,
                                        ),

                                      ],
                                    ),
                                  ))
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}
