import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/src/services/asset_manifest.dart' as flutter_asset;
import 'package:google_fonts/src/asset_manifest.dart' as google_fonts_asset;
import 'package:quickcounts/all/opiration/add.dart';
import 'package:quickcounts/inscri/datarecherche.dart';
import 'package:quickcounts/inscri/inscrption.dart';


import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_typeahead/flutter_typeahead.dart';

import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:marquee/marquee.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:quickcounts/all/historique/historique.dart';
import 'package:quickcounts/all/historique/testcridi.dart';
import 'package:quickcounts/all/opiration/codebarrrr.dart';
import 'package:quickcounts/all/opiration/opp.dart';
import 'package:quickcounts/all/opiration/parametres.dart';

import 'package:quickcounts/all/opiration/satate.dart';
import 'package:quickcounts/all/satate/cridi.dart';
import 'package:weather/weather.dart';
import 'package:quickcounts/all/satate/test.dart';

import 'dart:math';



import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
class second extends StatefulWidget {
  late Color color;

  var boutique;

  second (this.boutique);

  @override
  _secondState createState() => _secondState();
}

class _secondState extends State<second > {
  Random random = new Random();
  var responsebody;
  late List test;
  late List testt;
  TextEditingController text31 = TextEditingController();
  TextEditingController text4 = TextEditingController();
  TextEditingController text5 = TextEditingController();
  TextEditingController text6 = TextEditingController();
  TextEditingController text56 = TextEditingController();
  final formkey = GlobalKey<FormState>();
  final formkeyy = GlobalKey<FormState>();
  final formkeyyy = GlobalKey<FormState>();
  final _formkey=GlobalKey<FormState>();
  int j = 0;
  late List nom_de_produit = [];
  var sub = 0;
  List seif = ["ssss", "sssssss"];
  late String dropdownValue;
  var name,prenom,num;


  var valuechose;
  List listitem = [];

  Future getdata() async {
    var response =
    await http.get(Uri.parse("http://localhost/jam3iya/vent.php"));
    var responsebody = jsonDecode(response.body);
    return responsebody;
  }


  Future crididata() async {
    var response =
    await http.get(Uri.parse("http://localhost/jam3iya/vented.php"));
    var responsebody = jsonDecode(response.body);
    testt = responsebody;
    print(testt);
    return responsebody;
  }
  var rest=0.0;
  var crid=0.0;


  Future adddata() async {
    int randomNumber = random.nextInt(1000);
    var response = await http
        .post(Uri.parse("http://localhost/jam3iya/vented.php"), body: {
      "id": text00.text,
    });
  }

  Future data() async {
    element2 = nom_de_produit;
    return element2;
  }

  Future addata(var text1, text2, text3, text4, text5, text6) async {
    int randomNumber = random.nextInt(1000);
    var response = await http
        .post(Uri.parse("http://localhost/jam3iya/advente.php"), body: {
      "id": text5,
      "nomproduit": text1,
      "prixg": text2,
      "prixt": text3,
      "priixbini": text4,
      "codebar": text6,
      "time": DateFormat.yMMMEd().format(DateTime.now())
    });
  }

  Future addataa(var text1, text2, text3, text5, text6) async {
    int randomNumber = random.nextInt(1000);
    var response = await http
        .post(Uri.parse("http://localhost/jam3iya/advente.php"), body: {
      "id": text5,
      "nomproduit": text1,
      "prixg": text2,
      "prixt": text3,
      "priixbini": (int.parse(text4.text) - int.parse(text31.text)).toString(),
      "codebar": text6,
      "time": DateFormat.yMMMEd().format(DateTime.now())
    });
  }

  Future cri2(nom) async {
    var response = await http
        .post(Uri.parse("http://localhost/jam3iya/supvente.php"), body: {
      "nom": nom,
    });
  }





  var prixggg;
  var prixttt;
  var nomproduittt;
  var priixbiniii;
  var codebarrr;

  Future cri(nom, prenom, card, telephone, nomproduit, prixt, prixg, priixbini,
      cridi) async {
    int randomNumber = random.nextInt(1000);
    var response =
    await http.post(Uri.parse("http://localhost/jam3iya/cridi.php"), body: {
      "nom": nom,
      "prenom": prenom,
      "card": card,
      "telephone": telephone,
      "nomproduit": nomproduit,
      "prixt": prixt,
      "prixg": prixg,
      "priixbini": priixbini,
      "cridi": cridi,
    });
  }
  late List choix=[];
  getboutiquelist()async{
    SharedPreferences lit= await SharedPreferences.getInstance() ;
    choix=lit.getStringList("choix")!;
    print("liiiiiiiiiiiiiiiiiiiiiiiiiiiii$choix");
  }

  var all = 0.0;
  var tootal;

  void fin() async {
    setState(() {
      all = 0.0;
      all = all - sub;
    });
    print(element.length);
    for (int i = 0; i <= element.length - 1; i++) {
      all = element[i] + all;
    }
  }
  var testtt;
  Future gedata() async {
    var response =
    await http.get(Uri.parse("http://localhost/jam3iya/vented.php"));
    var responsebody = jsonDecode(response.body);
    test = responsebody;

    print(responsebody.toString());
    print("5555555555555555");

    return responsebody;
  }
  Future gedataaa()async{

    var response= await http.get(Uri.parse("http://localhost/jam3iya/crid1.php"));
    var responsebody= jsonDecode(response.body);
    testtt=responsebody;

    print(responsebody.toString());
    print("5555555555555555");

    return responsebody;
  }

  late Future result;
  late List element2;

  int elev = 10;
  late List element = [];
  TextEditingController text00 = TextEditingController();
  TextEditingController text33 = TextEditingController();
  TextEditingController text44 = TextEditingController();
  TextEditingController text55 = TextEditingController();
  TextEditingController text66 = TextEditingController();
  TextEditingController text77 = TextEditingController();
  TextEditingController text88 = TextEditingController();
  TextEditingController text99 = TextEditingController();
  TextEditingController text40 = TextEditingController();
  TextEditingController text400 = TextEditingController();
  TextEditingController text777 = TextEditingController();
  var boutique;

  getboutique()async{
    SharedPreferences boutiquee= await SharedPreferences.getInstance() ;
    boutique=boutiquee.getString("boutique");
    print(boutique);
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

  @override
  var _timeday=TimeOfDay.now();
  void initState() {

    setState(() {
      getall();
      gedata();
      crididata();
      gedataaa();
      print("ddddddddddd");
      getboutiquelist();
      getboutique();

      print("ddddddddddd");
      tootal = 0.0;
    });

    // TODO: implement initState
    super.initState();
    Timer.periodic(Duration(seconds: 1), (temer){
      if(_timeday.minute!=TimeOfDay.now().minute){
        setState(() {
          _timeday=TimeOfDay.now();
        });
      }

    });
  }






  @override
  Widget build(BuildContext context)=>RawKeyboardListener(focusNode: FocusNode(),
      autofocus: true,
      onKey: (event){
        setState(() {
          if(event.isKeyPressed(LogicalKeyboardKey.f1)){
            print("123456");
            setState(() {
              showDialog(
                  context: context,
                  builder: (_) => AlertDialog(
                    content:code(widget.boutique, all, element2,all-crid,crid,name,prenom,num,"000000000"),
                    actions: [
                      CupertinoButton(
                          child: Text("vente"),
                          color: Colors.amber,
                          onPressed: () {
                            setState(() {
                              element2.clear();
                              element.clear();
                              all = 0;
                              crid=0;
                              print("test");
                              Navigator.of(context).pop();
                            });
                          })
                    ],
                  ));
            });

          };
        });

        setState(() {
          if(event.isKeyPressed(LogicalKeyboardKey.f10)){
            print("vente");
            showDialog(
                context: context,
                builder: (_) => AlertDialog(
                  title: Center(
                    child: Text(
                      "Credit",
                      style: TextStyle(fontSize: 25),
                    ),
                  ),
                  content: Container(
                    width: MediaQuery.of(context)
                        .size
                        .width *
                        0.3,
                    child: SingleChildScrollView(
                      child: Column(
                        children: [

                          TextFormField(
                            decoration: InputDecoration(
                              focusColor: Colors.red,
                              fillColor: Colors.red,
                              icon: Icon(
                                Icons.paste_rounded,
                              ),
                              border:
                              OutlineInputBorder(
                                borderRadius:
                                BorderRadius.all(
                                  Radius.circular(7),
                                ),
                              ),
                              hoverColor: Colors.red,
                              hintText:
                              "Nom de persone",
                              helperText:
                              "Nom de persone ",
                              labelText: "Nom de persone",
                            ),
                            controller: text33,
                            onTap: () {
                              setState(() {
                                text88.text = all.toString();
                              });
                            },
                          ),
                          TextFormField(
                            decoration: InputDecoration(
                              focusColor: Colors.red,
                              fillColor: Colors.red,
                              icon: Icon(
                                Icons.paste_rounded,
                              ),
                              border:
                              OutlineInputBorder(
                                borderRadius:
                                BorderRadius.all(
                                  Radius.circular(7),
                                ),
                              ),
                              hoverColor: Colors.red,
                              hintText: "prenom",
                              helperText: "prenom ",
                              labelText: "prenom",
                            ),
                            controller: text44,
                          ),

                          TextFormField(
                            decoration: InputDecoration(
                              focusColor: Colors.red,
                              fillColor: Colors.red,
                              icon: Icon(
                                Icons.phone,
                              ),
                              border:
                              OutlineInputBorder(
                                borderRadius:
                                BorderRadius.all(
                                  Radius.circular(7),
                                ),
                              ),
                              hoverColor: Colors.red,
                              hintText: "telephone",
                              helperText: "telephone",
                              labelText: "telephone",
                            ),
                            inputFormatters: <
                                TextInputFormatter>[
                              FilteringTextInputFormatter
                                  .digitsOnly
                            ],
                            // Only numbers can be entered
                            controller: text55,
                          ),
                          TextFormField(
                            decoration: InputDecoration(
                              focusColor: Colors.red,
                              fillColor: Colors.red,
                              icon: Icon(
                                Icons.credit_card,
                              ),
                              border:
                              OutlineInputBorder(
                                borderRadius:
                                BorderRadius.all(
                                  Radius.circular(7),
                                ),
                              ),
                              hoverColor: Colors.red,
                              hintText:
                              "la carte nationale",
                              helperText:
                              "la carte nationale",
                              labelText:
                              "la carte nationale",
                            ),
                            controller: text66,
                          ),
                          SizedBox(
                            height:
                            MediaQuery.of(context)
                                .size
                                .height *
                                0.01,
                          ),
                          Row(
                            children: [
                              SizedBox(
                                width: MediaQuery.of(
                                    context)
                                    .size
                                    .width *
                                    0.03,
                              ),
                              Container(
                                child: TextFormField(

                                  decoration:
                                  InputDecoration(
                                    focusColor:
                                    Colors.red,
                                    fillColor:
                                    Colors.red,
                                    icon: Icon(
                                      Icons
                                          .monetization_on_sharp,
                                    ),
                                    border:
                                    OutlineInputBorder(
                                      borderRadius:
                                      BorderRadius
                                          .all(
                                        Radius.circular(
                                            7),
                                      ),
                                    ),
                                    hoverColor:
                                    Colors.red,
                                    hintText:
                                    "prix total",
                                    helperText:
                                    "prix total ",
                                    labelText:
                                    "prix total",
                                  ),
                                  inputFormatters: <
                                      TextInputFormatter>[
                                    FilteringTextInputFormatter
                                        .digitsOnly
                                  ],
                                  // Only numbers can be entered
                                  validator: (text) {
                                    if (text == null ||
                                        text.isEmpty) {
                                      return 'Text is empty';
                                    }
                                    return null;
                                  },
                                  controller: text88,
                                ),
                                width: MediaQuery.of(
                                    context)
                                    .size
                                    .width *
                                    0.1,
                              ),
                              SizedBox(
                                width: MediaQuery.of(
                                    context)
                                    .size
                                    .width *
                                    0.03,
                              ),
                              Container(
                                child: TextFormField(
                                  decoration:
                                  InputDecoration(
                                    focusColor:
                                    Colors.red,
                                    fillColor:
                                    Colors.red,
                                    icon: Icon(
                                      Icons
                                          .monetization_on_sharp,
                                    ),
                                    border:
                                    OutlineInputBorder(
                                      borderRadius:
                                      BorderRadius
                                          .all(
                                        Radius.circular(
                                            7),
                                      ),
                                    ),
                                    hoverColor:
                                    Colors.red,
                                    hintText: "rest de piémont",
                                    helperText:
                                    "rest de piémont",
                                    labelText: "rest de piémont",
                                  ),
                                  controller: text99,
                                  inputFormatters: <
                                      TextInputFormatter>[
                                    FilteringTextInputFormatter
                                        .digitsOnly
                                  ],
                                  // Only numbers can be entered
                                  validator: (text) {
                                    if (text == null ||
                                        text.isEmpty) {
                                      return 'Text is empty';
                                    }
                                    return null;
                                  },
                                ),
                                width: MediaQuery.of(
                                    context)
                                    .size
                                    .width *
                                    0.1,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  actions: [
                    CupertinoButton(
                        child: Text("Credit"),
                        color: Colors.amber,
                        onPressed: () {
                          print(nomproduittt);
                          print(prixggg);
                          print(prixttt);
                          print(priixbiniii);
                          cri(
                              text33.text,
                              text44.text,
                              text55.text,
                              text66.text,
                              "Rest de piémont",
                              all,
                              " 0",
                              " 0",
                              text99.text)
                              .then((value) {
                            text33.clear();
                            text44.clear();
                            text55.clear();
                            text66.clear();
                            text77.clear();
                            text88.clear();
                            text99.clear();
                            Navigator.of(context).pop();
                          });
                        }),
                    CupertinoButton(
                        child: Text("Anuler"),
                        color: Colors.black45,
                        onPressed: () {
                          Navigator.of(context).pop();
                          text33.clear();
                          text44.clear();
                          text55.clear();
                          text66.clear();
                          text77.clear();
                          text88.clear();
                          text99.clear();
                        }),
                  ],
                ));

          };
        });
        setState(() {


          if(event.isKeyPressed(LogicalKeyboardKey.f2)){
            setState(() {
              Navigator.pushReplacement(context,
                  MaterialPageRoute(builder: (context) => add()));
            });
          }
          if(event.isKeyPressed(LogicalKeyboardKey.f3)){
            setState(() {
              Navigator.pushReplacement(context,
                  MaterialPageRoute(builder: (context) => cridi(testtt)));
            });
          }
          if(event.isKeyPressed(LogicalKeyboardKey.f4)){
            setState(() {
              Navigator.pushReplacement(context,
                  MaterialPageRoute(builder: (context) =>state()));
            });
          }
          if(event.isKeyPressed(LogicalKeyboardKey.f5)){
            setState(() {
              Navigator.pushReplacement(context,
                  MaterialPageRoute(builder: (context) => historique()));
            });
          }
          if(event.isKeyPressed(LogicalKeyboardKey.f6)){
            setState(() {
              Navigator.pushReplacement(context,
                  MaterialPageRoute(builder: (context) => opp()));
            });
          }
          if(event.isKeyPressed(LogicalKeyboardKey.f7)){

          }
        });


      },
      child:Scaffold(
        endDrawer: Container(
          width: MediaQuery.of(context).size.width*0.4,
          child: Drawer(


            elevation: 10,
            child: Container(
              width: MediaQuery.of(context).size.width*0.5,
              child: ListView(
                padding: EdgeInsets.zero,

                children: [
                  DrawerHeader(
                      decoration: BoxDecoration(
                        color:Color.fromRGBO(reed, greeen, bluee,alphaa),
                      ),
                      child: Text("Les Achat D'aujourd'hui",style: TextStyle(
                          fontSize: MediaQuery.of(context).size.width*0.03,
                          color: Colors.white
                      ),)),
                  SingleChildScrollView(
                    child: Column(
                      children: [
                        Container(
                          height: MediaQuery.of(context).size.height * 0.6,
                          width: MediaQuery.of(context).size.height * 15,
                          child: FutureBuilder(
                            future: getdata(),
                            builder: (BuildContext context,
                                AsyncSnapshot snapshot) {
                              return StreamBuilder(
                                stream: Stream.fromFuture(Future(() {
                                  return snapshot.data;
                                })),
                                builder: (context, snapshott) {
                                  if (!snapshott.hasData) {
                                    return Text(
                                        "activez votre exmp ou wapserveur");
                                  }
                                  return ListView.builder(
                                    itemCount: snapshot.data.length,
                                    itemBuilder: (context, i) {
                                      return Container(
                                        child: ListTile(
                                          title: Text((snapshot.data[i]
                                          ['nomproduit'])
                                              .toString(),style: TextStyle(
                                              fontSize: MediaQuery.of(context).size.width*0.02
                                          ),),
                                          subtitle: Row(
                                            children: [
                                              Text(
                                                "prix:${snapshot.data[i]['prixt']} DA",style: TextStyle(
                                                  fontSize: MediaQuery.of(context).size.width*0.015
                                              ),),
                                              SizedBox(
                                                width:
                                                MediaQuery.of(context)
                                                    .size
                                                    .width *
                                                    0.01,
                                              ),
                                              Text(
                                                "time:${snapshot.data[i]['date']}",style: TextStyle(
                                                  fontSize: MediaQuery.of(context).size.width*0.015
                                              ),),
                                            ],
                                          ),
                                          trailing: IconButton(
                                            onPressed: () {
                                              setState(() {
                                                cri2((snapshot.data[i]
                                                ['idd'])
                                                    .toString());
                                                print(snapshot.data[i]
                                                ['idd']);
                                              });
                                            },
                                            icon: Icon(
                                              Icons.clear,
                                              color: Colors.red,
                                            ),
                                          ),
                                        ),
                                      );
                                    },
                                  );
                                },
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
        appBar: AppBar(
          backgroundColor: Color.fromRGBO(reed, greeen, bluee,alphaa),
          title: Text(widget.boutique,
              style: TextStyle(
                color: Colors.white,
                fontSize: 30,
                letterSpacing: 3,
              )),
          centerTitle: true,
          leadingWidth:  MediaQuery.of(context).size.width*0.9,
          leading: Row(
            children: [
              IconButton(
                icon: Icon(Icons.logout),
                onPressed: () {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (context) =>  LoginScreen()));
                },
              ),
              SizedBox(
                width: MediaQuery.of(context).size.width*0.02,
              ),
              Container(
                width: MediaQuery.of(context).size.width*0.27,
                child: Marquee(
                  text: '|| 📞 TELEPHONE : 0675141568  FACEBOOK : Se if || BIENVENUE CHEZ NOUS SDB_INFO',
                  style: TextStyle(fontWeight: FontWeight.bold),
                  scrollAxis: Axis.horizontal,
                  blankSpace: 20.0,
                  velocity: 50.0,
                  pauseAfterRound: Duration(seconds: 5),
                  startPadding: 10.0,
                  accelerationDuration: Duration(seconds: 1),
                  accelerationCurve: Curves.linear,
                  decelerationDuration: Duration(milliseconds: 500),
                  decelerationCurve: Curves.easeOut,



                ),
              )


            ],
          ),

        ),
        body: SingleChildScrollView(
            child: Stack(
              children: [
                Card(
                  elevation: 5,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.all(Radius.circular(20))),
                  child: Container(
                    width: MediaQuery.of(context).size.width * 0.22,
                    height: MediaQuery.of(context).size.height * 0.9,
                    child: Column(
                      children: [
                        SizedBox(
                          height: MediaQuery.of(context).size.height * 0.03,
                        ),
                        Container(
                          child: FutureBuilder(
                            future: getdata(),
                            builder: (BuildContext context,
                                AsyncSnapshot snapshot) {
                              return StreamBuilder(
                                stream: Stream.fromFuture(Future(() {
                                  return snapshot.data;
                                })),
                                builder: (context, snapshott) {
                                  if (!snapshott.hasData) {
                                    return Text(
                                        "activez votre exmp ou wapserveur");
                                  }
                                  return Center(
                                    child: Text("${_timeday.hour
                                    }:"+"${_timeday.minute
                                    }",style: TextStyle(

                                      fontSize: 30,
                                      letterSpacing: 3,
                                    )),
                                  );
                                },
                              );
                            },
                          ),
                        ),
                        Container(
                          child: FutureBuilder(
                            future: getdata(),
                            builder: (BuildContext context,
                                AsyncSnapshot snapshot) {
                              return StreamBuilder(
                                stream: Stream.fromFuture(Future(() {
                                  return snapshot.data;
                                })),
                                builder: (context, snapshott) {
                                  if (!snapshott.hasData) {
                                    return Text(
                                        "activez votre exmp ou wapserveur");
                                  }
                                  return Center(
                                    child: Text("${
                                        DateFormat(
                                          "EEE,d MMM y",
                                        ).format(DateTime.now())
                                    }",style: TextStyle(

                                      fontSize: 20,
                                      letterSpacing: 3,
                                    )),
                                  );
                                },
                              );
                            },
                          ),
                        ),
                        SizedBox(
                          height: MediaQuery.of(context).size.height * 0.03,
                        ),
                        RawKeyboardListener(focusNode:FocusNode(), autofocus: true
                          ,onKey: (event){
                            setState(() {

                            });
                          }
                          ,child:  CupertinoButton(
                              child: Text("AJOUTER PRODUITS(F2)"),
                              color: Color(0xffff006e),
                              padding: EdgeInsets.only(
                                  left: MediaQuery.of(context).size.width * 0.033,
                                  right: MediaQuery.of(context).size.width * 0.033),
                              onPressed: () {
                                Navigator.push(context,
                                    MaterialPageRoute(builder: (context) => add()));
                              }),),
                        SizedBox(
                          height: MediaQuery.of(context).size.height * 0.06,
                        ),
                        CupertinoButton(
                            child: Text("CREDITS DES CLIENTS(F3)"),
                            color: Color(0xff0cec83),
                            padding: EdgeInsets.only(
                                left: MediaQuery.of(context).size.width * 0.033,
                                right: MediaQuery.of(context).size.width * 0.033),
                            onPressed: () {
                              Navigator.push(context,
                                  MaterialPageRoute(builder: (context) =>cridi(testtt)));
                            }),
                        SizedBox(
                          height: MediaQuery.of(context).size.height * 0.06,
                        ),
                        CupertinoButton(
                            child: Text("STATISTIQUE(F4)"),
                            color: Color(0xfffb5607),
                            padding: EdgeInsets.only(
                                left: MediaQuery.of(context).size.width * 0.055,
                                right: MediaQuery.of(context).size.width * 0.055),
                            onPressed: () {
                              Navigator.push(context,
                                  MaterialPageRoute(builder: (context) => state()));
                            }),
                        SizedBox(
                          height: MediaQuery.of(context).size.height * 0.06,
                        ),

                        CupertinoButton(
                            child: Text("HISTORIQUE(F5)"),
                            color: Color(0xff3a86ff),
                            padding: EdgeInsets.only(
                                left: MediaQuery.of(context).size.width * 0.055,
                                right: MediaQuery.of(context).size.width * 0.055),
                            onPressed: () {
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => historique()));
                            }),
                        SizedBox(
                          height: MediaQuery.of(context).size.height * 0.06,
                        ),

                        CupertinoButton(
                            child: Text("UTILISATEURS(F6)"),
                            padding: EdgeInsets.only(
                                left: MediaQuery.of(context).size.width * 0.052,
                                right: MediaQuery.of(context).size.width * 0.052),
                            color: Colors.deepPurple,
                            onPressed: () {
                              Navigator.push(context,
                                  MaterialPageRoute(builder: (context) => opp()));
                            }),

                        SizedBox(
                          height: MediaQuery.of(context).size.height * 0.063,
                        ),
                        CupertinoButton(
                            child: Text("PARAMETRES(F7)"),
                            padding: EdgeInsets.only(
                                left: MediaQuery.of(context).size.width * 0.055,
                                right: MediaQuery.of(context).size.width * 0.055),
                            color: Colors.orange,
                            onPressed: () {

                            }),
                      ],
                    ),
                  ),
                ),
                Container(
                  width: MediaQuery.of(context).size.width * 0.77,
                  height: MediaQuery.of(context).size.height * 0.13,
                  margin: EdgeInsets.only(
                      top: MediaQuery.of(context).size.height * 0.787,
                      left: MediaQuery.of(context).size.width * 0.225),
                  child: Card(
                    color:Color.fromRGBO(reed, greeen, bluee,alphaa),
                    elevation: 10,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.all(Radius.circular(20))),
                    child: Container(
                      child: Row(
                        children: [

                          Container(
                            child: StreamBuilder(
                              stream: Stream.fromFuture(Future(() {
                                return tootal;
                              })),
                              builder: (context, snapshot) {
                                if (!snapshot.hasData) {
                                  return CircularProgressIndicator();
                                }
                                return Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.all(Radius.circular(20)),
                                    color: Color.fromRGBO(reed, greeen, bluee,alphaa),
                                  ),

                                  child: Center(
                                      child: Row(
                                        children: [
                                          Text(
                                            " Total:" + (all.toString()) + "DA |",
                                            style: TextStyle(fontSize:45,
                                                color: Colors.white),
                                          ),
                                          Text(
                                            "    Crèdit:" + (crid.toString()) + "DA ",
                                            style: TextStyle(fontSize:45,
                                                color:  Colors.white),
                                          ),


                                        ],
                                      )),
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Container(
                  width: MediaQuery.of(context).size.width * 0.3,
                  margin:
                  EdgeInsets.only(left: MediaQuery.of(context).size.width * 0.7),
                ),
                Container(
                  width: MediaQuery.of(context).size.width * 0.8,
                  margin:
                  EdgeInsets.only(left: MediaQuery.of(context).size.width * 0.23),
                  child: Card(
                      elevation: 5,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.all(Radius.circular(20))),
                      child: Form(
                        key: formkey,

                        child: Column(
                          children: [
                            SizedBox(
                              height: MediaQuery.of(context).size.height * 0.01,
                            ),
                            Row(
                              children: [
                                SizedBox(
                                  width: MediaQuery.of(context).size.width*0.02,
                                ),
                                Text("Scanner Code Bar :",style: TextStyle(
                                    fontSize: 22
                                ),),
                                SizedBox(
                                  width: MediaQuery.of(context).size.width*0.24,
                                ),
                                Text("La Rcherche Manuel :",style: TextStyle(
                                    fontSize: 22
                                ),),
                              ],
                            ),
                            SizedBox(
                              height: MediaQuery.of(context).size.height * 0.005,
                            ),

                            Row(
                              children: [
                                SizedBox(
                                  width: MediaQuery.of(context).size.width*0.02,
                                ),
                                Container(
                                  width: MediaQuery.of(context).size.width * 0.3,
                                  child: Center(
                                    child: TextFormField(
                                      decoration: InputDecoration(
                                        border: OutlineInputBorder(
                                          borderRadius: BorderRadius.all(
                                            Radius.circular(7),
                                          ),
                                        ),
                                        hintText:
                                        "Entez Code Bar Du Produit",
                                        helperText: "expl :25025115272752 ",
                                        labelText: "Entez Code Bar Du Produit",
                                        prefixIcon: Icon(Icons.qr_code_scanner),
                                      ),

                                      autocorrect: false,
                                      autofocus: false,
                                      textInputAction: TextInputAction.none,


                                      validator: (val) {
                                        if (val!.isEmpty) {
                                          return "enter le nom ou code bar de votre produit";
                                        } else {
                                          return null;
                                        }
                                      },
                                      onChanged: (text) {
                                        if (formkey.currentState!.validate()) {
                                          setState(() {
                                            for (var i = 0; i <= test.length - 1; i++) {
                                              if (test[i]["id"] == text ||
                                                  test[i]["nomproduit"] == text ||
                                                  test[i]["codebar"] == text) {
                                                nom_de_produit.add(test[i]);
                                                element.add(int.parse(test[i]["prixt"]));
                                                print("sssssssssssssss$element");
                                                print("ssssssss$nom_de_produit");
                                                fin();
                                                text00.clear();
                                              }
                                            }
                                            ;
                                          });
                                        }
                                      },
                                      maxLength: 250,
                                      controller: text00,
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  width: MediaQuery.of(context).size.width*0.07,
                                ),
                                Container(
                                  width: MediaQuery.of(context).size.width*0.31 ,
                                  child: Center(
                                    child:Form(
                                      key: _formkey, child:TypeAheadField<userr>(
                                      textFieldConfiguration: TextFieldConfiguration(
                                          decoration: InputDecoration(
                                            border: OutlineInputBorder(
                                              borderRadius: BorderRadius.all(
                                                Radius.circular(7),
                                              ),
                                            ),
                                            prefixIcon: Icon(Icons.search),
                                            hintText: "le Nom  du produit",
                                            helperText: "Le Nom du produit ",
                                          )
                                      ),

                                      suggestionsCallback:userrApi.getuser ,
                                      itemBuilder: (context,userr? suggestion){
                                        final user=suggestion!;
                                        return ListTile(
                                          title: Text(user.name),
                                          subtitle: Text(user.codebar),
                                        );
                                      },
                                      onSuggestionSelected: (userr? suggestion){
                                        final user=suggestion!;

                                        for (var i = 0; i <= test.length - 1; i++) {
                                          if (test[i]["codebar"] == user.codebar) {
                                            nom_de_produit.add(test[i]);
                                            element.add(int.parse(test[i]["prixt"]));
                                            print("sssssssssssssss$element");
                                            print("ssssssss$nom_de_produit");
                                            fin();
                                            text00.clear();
                                          }
                                        }

                                      },

                                    ) ,
                                    ),

                                  ),

                                ),
                              ],
                            ),
                            SizedBox(
                              height: MediaQuery.of(context).size.height * 0.02,
                            ),
                            Row(
                              children: [
                                Container(
                                  width: MediaQuery.of(context).size.width*0.17,
                                  child: Center(
                                    child: Text("Nom du Produit:",style: TextStyle(
                                        fontSize: 23
                                    ),),
                                  ),
                                ),

                                Container(
                                  width: MediaQuery.of(context).size.width*0.15,
                                  child: Center(
                                    child: Text("Prix du Produit:",style: TextStyle(
                                        fontSize: 23
                                    ),),
                                  ),
                                ),
                                Container(
                                  width: MediaQuery.of(context).size.width*0.18,
                                  child: Center(
                                    child: Text("Date d'Achat:",style: TextStyle(
                                        fontSize: 23
                                    ),),
                                  ),
                                ),
                                Container(
                                  width: MediaQuery.of(context).size.width*0.10,
                                  child: Center(
                                    child: Text("Index:",style: TextStyle(
                                        fontSize: 23
                                    ),),
                                  ),
                                ),
                                SizedBox(
                                  width: MediaQuery.of(context).size.width*0.05,
                                ),
                                Center(
                                  child: Container(
                                    width: MediaQuery.of(context).size.width*0.10,
                                    child: Center(
                                      child: Text("Operation",style: TextStyle(
                                          fontSize: 23
                                      ),),
                                    ),
                                  ),
                                ),




                              ],
                            ),
                            Divider(
                              height: 10,
                              color: Colors.black,
                            ),
                            Card(
                              elevation: 0,
                              child: SingleChildScrollView(
                                child: Container(
                                  child: SingleChildScrollView(
                                    child: Container(
                                      height:
                                      MediaQuery.of(context).size.height * 0.41,
                                      child: FutureBuilder(
                                        future: data(),
                                        builder: (BuildContext context,
                                            AsyncSnapshot snapshot) {
                                          return StreamBuilder(
                                            stream: Stream.fromFuture(Future(() {
                                              return snapshot.data;
                                            })),
                                            builder: (context, snapshott) {
                                              if (!snapshott.hasData) {
                                                return Text(
                                                    "activez votre exmp ou wapserveur");
                                              }
                                              return ListView.builder(
                                                itemCount: snapshot.data.length,
                                                itemBuilder: (context, i) {
                                                  return Column(
                                                    children: [
                                                      Container(
                                                        child: ListTile(
                                                          title:Row(
                                                            children: [
                                                              Container(
                                                                width: MediaQuery.of(context).size.width*0.15,

                                                                child: InkWell(
                                                                  child:  Center(
                                                                    child: Text((snapshot.data[i]
                                                                    ['nomproduit'])
                                                                        .toString(),style: TextStyle(
                                                                        fontSize: 20
                                                                    ),),
                                                                  ),
                                                                ),
                                                              ),

                                                              Container(
                                                                width: MediaQuery.of(context).size.width*0.15,

                                                                child: InkWell(
                                                                  child: Center(
                                                                    child: Text(
                                                                      "${double.parse(snapshot.data[i]['prixt'])} DA",style: TextStyle(
                                                                        fontSize: 20
                                                                    ),),
                                                                  ),
                                                                ),
                                                              ),

                                                              Container(
                                                                child: InkWell(
                                                                  child: Center(
                                                                    child: Text(
                                                                      "${DateTime.now().year}/${DateTime.now().month}/${DateTime.now().day} /${DateTime.now().hour}:${DateTime.now().minute}",style: TextStyle(
                                                                        fontSize: 20
                                                                    ),),
                                                                  ),
                                                                ),
                                                                width: MediaQuery.of(context).size.width*0.19,

                                                              ),
                                                              Container(


                                                                child: InkWell(
                                                                  child: Center(
                                                                    child: Text("$i",style: TextStyle(
                                                                        fontSize: 20
                                                                    ),),
                                                                  ),
                                                                ),
                                                                width: MediaQuery.of(context).size.width*0.1,

                                                              ),





                                                              SizedBox(
                                                                width: MediaQuery.of(context).size.width*0.05,
                                                              ),
                                                              IconButton(
                                                                icon: Icon(
                                                                  Icons.credit_card,
                                                                  color: Colors.green,
                                                                ),
                                                                onPressed: () {
                                                                  setState(() {
                                                                    text77.text=element2[i][
                                                                    "codebar"];
                                                                  });
                                                                  showDialog(
                                                                      context: context,
                                                                      builder: (_) => AlertDialog(
                                                                        title: Center(
                                                                          child: Text(
                                                                            "Credit",
                                                                            style: TextStyle(fontSize: 25),
                                                                          ),
                                                                        ),
                                                                        content: Container(
                                                                          width: MediaQuery.of(context)
                                                                              .size
                                                                              .width *
                                                                              0.3,
                                                                          child:Form(
                                                                            key: formkeyyy,
                                                                            child:  SingleChildScrollView(
                                                                              child: Column(
                                                                                children: [
                                                                                  TextFormField(
                                                                                    decoration: InputDecoration(
                                                                                      focusColor: Colors.red,
                                                                                      fillColor: Colors.red,
                                                                                      icon: Icon(
                                                                                        Icons.paste_rounded,
                                                                                      ),
                                                                                      border:
                                                                                      OutlineInputBorder(
                                                                                        borderRadius:
                                                                                        BorderRadius.all(
                                                                                          Radius.circular(7),
                                                                                        ),
                                                                                      ),
                                                                                      hoverColor: Colors.red,
                                                                                      hintText:
                                                                                      "le ID de produit",
                                                                                      helperText:
                                                                                      "ID de produit ",
                                                                                      labelText:
                                                                                      "ID de produit",
                                                                                    ),
                                                                                    controller: text77,
                                                                                    onChanged: (val){
                                                                                      setState(() {
                                                                                        for (var i = 0;
                                                                                        i <=
                                                                                            testt.length -
                                                                                                1;
                                                                                        i++) {
                                                                                          print(testt[i]
                                                                                          ["id"] ==
                                                                                              text77.text);
                                                                                          if (testt[i]["id"] ==
                                                                                              text77.text ||
                                                                                              testt[i][
                                                                                              "codebar"] ==
                                                                                                  text77.text) {
                                                                                            nomproduittt = testt[
                                                                                            i]
                                                                                            ["nomproduit"];
                                                                                            prixggg = testt[i]
                                                                                            ["prixg"];
                                                                                            priixbiniii = testt[
                                                                                            i]["priixbini"];
                                                                                            prixttt = testt[i]
                                                                                            ["prixt"];
                                                                                            text88.text =
                                                                                            testt[i]
                                                                                            ["prixt"];
                                                                                          }
                                                                                        }
                                                                                      });
                                                                                    },
                                                                                  ),
                                                                                  TextFormField(
                                                                                    decoration: InputDecoration(
                                                                                      focusColor: Colors.red,
                                                                                      fillColor: Colors.red,
                                                                                      icon: Icon(
                                                                                        Icons.paste_rounded,
                                                                                      ),
                                                                                      border:
                                                                                      OutlineInputBorder(
                                                                                        borderRadius:
                                                                                        BorderRadius.all(
                                                                                          Radius.circular(7),
                                                                                        ),
                                                                                      ),
                                                                                      hoverColor: Colors.red,
                                                                                      hintText:
                                                                                      "le nom de produit",
                                                                                      helperText:
                                                                                      "nom de produit ",
                                                                                      labelText: "Nom",
                                                                                    ),
                                                                                    validator: (val){
                                                                                      if (val!.isEmpty){
                                                                                        return "enter votre num de telephone";
                                                                                      }else{
                                                                                        return null;
                                                                                      }
                                                                                    },
                                                                                    controller: text33,
                                                                                    onTap: () {
                                                                                      setState(() {
                                                                                        for (var i = 0;
                                                                                        i <=
                                                                                            testt.length -
                                                                                                1;
                                                                                        i++) {
                                                                                          print(testt[i]
                                                                                          ["id"] ==
                                                                                              text77.text);
                                                                                          if (testt[i]["id"] ==
                                                                                              text77.text ||
                                                                                              testt[i][
                                                                                              "codebar"] ==
                                                                                                  text77.text) {
                                                                                            nomproduittt = testt[
                                                                                            i]
                                                                                            ["nomproduit"];
                                                                                            prixggg = testt[i]
                                                                                            ["prixg"];
                                                                                            priixbiniii = testt[
                                                                                            i]["priixbini"];
                                                                                            prixttt = testt[i]
                                                                                            ["prixt"];
                                                                                            text88.text =
                                                                                            testt[i]
                                                                                            ["prixt"];
                                                                                          }
                                                                                        }
                                                                                      });
                                                                                    },
                                                                                  ),
                                                                                  TextFormField(
                                                                                    validator: (val){
                                                                                      if (val!.isEmpty){
                                                                                        return "enter votre num de telephone";
                                                                                      }else{
                                                                                        return null;
                                                                                      }
                                                                                    },
                                                                                    decoration: InputDecoration(
                                                                                      focusColor: Colors.red,
                                                                                      fillColor: Colors.red,
                                                                                      icon: Icon(
                                                                                        Icons.paste_rounded,
                                                                                      ),
                                                                                      border:
                                                                                      OutlineInputBorder(
                                                                                        borderRadius:
                                                                                        BorderRadius.all(
                                                                                          Radius.circular(7),
                                                                                        ),
                                                                                      ),
                                                                                      hoverColor: Colors.red,
                                                                                      hintText: "prenom",
                                                                                      helperText: "prenom ",
                                                                                      labelText: "prenom",
                                                                                    ),
                                                                                    controller: text44,
                                                                                  ),
                                                                                  TextFormField(
                                                                                    validator: (val){
                                                                                      if (val!.isEmpty){
                                                                                        return "enter votre num de telephone";
                                                                                      }else{
                                                                                        return null;
                                                                                      }
                                                                                    },
                                                                                    decoration: InputDecoration(
                                                                                      focusColor: Colors.red,
                                                                                      fillColor: Colors.red,
                                                                                      icon: Icon(
                                                                                        Icons.phone,
                                                                                      ),
                                                                                      border:
                                                                                      OutlineInputBorder(
                                                                                        borderRadius:
                                                                                        BorderRadius.all(
                                                                                          Radius.circular(7),
                                                                                        ),
                                                                                      ),
                                                                                      hoverColor: Colors.red,
                                                                                      hintText: "telephone",
                                                                                      helperText: "telephone",
                                                                                      labelText: "telephone",
                                                                                    ),
                                                                                    inputFormatters: <
                                                                                        TextInputFormatter>[
                                                                                      FilteringTextInputFormatter
                                                                                          .digitsOnly
                                                                                    ],
                                                                                    // Only numbers can be entered
                                                                                    controller: text55,
                                                                                  ),
                                                                                  TextFormField(
                                                                                    decoration: InputDecoration(
                                                                                      focusColor: Colors.red,
                                                                                      fillColor: Colors.red,
                                                                                      icon: Icon(
                                                                                        Icons.credit_card,
                                                                                      ),
                                                                                      border:
                                                                                      OutlineInputBorder(
                                                                                        borderRadius:
                                                                                        BorderRadius.all(
                                                                                          Radius.circular(7),
                                                                                        ),
                                                                                      ),
                                                                                      hoverColor: Colors.red,
                                                                                      hintText:
                                                                                      "la carte nationale",
                                                                                      helperText:
                                                                                      "la carte nationale",
                                                                                      labelText:
                                                                                      "la carte nationale",
                                                                                    ),
                                                                                    controller: text66,
                                                                                  ),
                                                                                  SizedBox(
                                                                                    height:
                                                                                    MediaQuery.of(context)
                                                                                        .size
                                                                                        .height *
                                                                                        0.01,
                                                                                  ),
                                                                                  Row(
                                                                                    children: [
                                                                                      SizedBox(
                                                                                        width: MediaQuery.of(
                                                                                            context)
                                                                                            .size
                                                                                            .width *
                                                                                            0.03,
                                                                                      ),
                                                                                      Container(
                                                                                        child: TextFormField(
                                                                                          enabled: false,
                                                                                          decoration:
                                                                                          InputDecoration(
                                                                                            focusColor:
                                                                                            Colors.red,
                                                                                            fillColor:
                                                                                            Colors.red,
                                                                                            icon: Icon(
                                                                                              Icons
                                                                                                  .monetization_on_sharp,
                                                                                            ),
                                                                                            border:
                                                                                            OutlineInputBorder(
                                                                                              borderRadius:
                                                                                              BorderRadius
                                                                                                  .all(
                                                                                                Radius.circular(
                                                                                                    7),
                                                                                              ),
                                                                                            ),
                                                                                            hoverColor:
                                                                                            Colors.red,
                                                                                            hintText:
                                                                                            "prix total",
                                                                                            helperText:
                                                                                            "prix total ",
                                                                                            labelText:
                                                                                            "prix total",
                                                                                          ),
                                                                                          inputFormatters: <
                                                                                              TextInputFormatter>[
                                                                                            FilteringTextInputFormatter
                                                                                                .digitsOnly
                                                                                          ],
                                                                                          // Only numbers can be entered
                                                                                          validator: (text) {
                                                                                            if (text == null ||
                                                                                                text.isEmpty) {
                                                                                              return 'Text is empty';
                                                                                            }
                                                                                            return null;
                                                                                          },
                                                                                          controller: text88,
                                                                                        ),
                                                                                        width: MediaQuery.of(
                                                                                            context)
                                                                                            .size
                                                                                            .width *
                                                                                            0.1,
                                                                                      ),
                                                                                      SizedBox(
                                                                                        width: MediaQuery.of(
                                                                                            context)
                                                                                            .size
                                                                                            .width *
                                                                                            0.03,
                                                                                      ),
                                                                                      Container(
                                                                                        child: TextFormField(
                                                                                          decoration:
                                                                                          InputDecoration(
                                                                                            focusColor:
                                                                                            Colors.red,
                                                                                            fillColor:
                                                                                            Colors.red,
                                                                                            icon: Icon(
                                                                                              Icons
                                                                                                  .monetization_on_sharp,
                                                                                            ),
                                                                                            border:
                                                                                            OutlineInputBorder(
                                                                                              borderRadius:
                                                                                              BorderRadius
                                                                                                  .all(
                                                                                                Radius.circular(
                                                                                                    7),
                                                                                              ),
                                                                                            ),
                                                                                            hoverColor:
                                                                                            Colors.red,
                                                                                            hintText: "verssement",
                                                                                            helperText:
                                                                                            "verssement",
                                                                                            labelText: "verssement",
                                                                                          ),
                                                                                          controller: text99,
                                                                                          inputFormatters: <
                                                                                              TextInputFormatter>[
                                                                                            FilteringTextInputFormatter
                                                                                                .digitsOnly
                                                                                          ],
                                                                                          // Only numbers can be entered
                                                                                          validator: (text) {
                                                                                            if (text == null ||
                                                                                                text.isEmpty) {
                                                                                              return 'Text is empty';
                                                                                            }
                                                                                            return null;
                                                                                          },
                                                                                        ),
                                                                                        width: MediaQuery.of(
                                                                                            context)
                                                                                            .size
                                                                                            .width *
                                                                                            0.1,
                                                                                      ),
                                                                                    ],
                                                                                  ),
                                                                                ],
                                                                              ),
                                                                            ),
                                                                          ),
                                                                        ),
                                                                        actions: [
                                                                          CupertinoButton(
                                                                              child: Text("Credit"),
                                                                              color: Colors.amber,
                                                                              onPressed: () {
                                                                                if (formkeyyy.currentState!.validate()){
                                                                                  print(nomproduittt);
                                                                                  print(prixggg);
                                                                                  print(prixttt);
                                                                                  print(priixbiniii);
                                                                                  cri(
                                                                                      text33.text,
                                                                                      text44.text,
                                                                                      text66.text,
                                                                                      text55.text,
                                                                                      nomproduittt,
                                                                                      prixttt,
                                                                                      prixggg,
                                                                                      priixbiniii,
                                                                                      text99.text)
                                                                                      .then((value) {
                                                                                    setState(() {
                                                                                      crid=crid+(int.parse(text88.text)-int.parse(text99.text));
                                                                                      print(crid);
                                                                                      rest= rest+(int.parse(text99.text));
                                                                                      name=text33.text;
                                                                                      prenom=text44.text;
                                                                                      num=text55.text;
                                                                                    });
                                                                                    text33.clear();
                                                                                    text44.clear();
                                                                                    text55.clear();
                                                                                    text66.clear();
                                                                                    text77.clear();
                                                                                    text88.clear();
                                                                                    text99.clear();


                                                                                    Navigator.of(context).pop();
                                                                                  });

                                                                                }

                                                                              }),
                                                                          CupertinoButton(
                                                                              child: Text("Anuler"),
                                                                              color: Colors.black45,
                                                                              onPressed: () {
                                                                                Navigator.of(context).pop();
                                                                                text33.clear();
                                                                                text44.clear();
                                                                                text55.clear();
                                                                                text66.clear();
                                                                                text77.clear();
                                                                                text88.clear();
                                                                                text99.clear();
                                                                              }),
                                                                        ],
                                                                      ));

                                                                },
                                                                tooltip: "crèdit",
                                                              )

                                                            ],
                                                          ),

                                                          trailing: IconButton(
                                                            icon: Icon(
                                                              Icons.clear,
                                                              color: Colors.red,
                                                            ),
                                                            onPressed: () {
                                                              setState(() {
                                                                var r = i;
                                                                sub = sub +
                                                                    int.parse(
                                                                        snapshot.data[i]
                                                                        ['prixt']);
                                                                all = all -
                                                                    int.parse(
                                                                        snapshot.data[i]
                                                                        ['prixt']);
                                                                element2.removeAt(i);

                                                                print(element);
                                                                if (all <= 0) {
                                                                  all = 0;
                                                                }
                                                              });
                                                            },
                                                            tooltip: "supprimer",
                                                          ),
                                                          onTap: () {
                                                            setState(() {
                                                              var x;
                                                              x = i;
                                                              print("sssssss$x");
                                                              showDialog(
                                                                  context: context,
                                                                  builder:
                                                                      (_) => AlertDialog(
                                                                    content:
                                                                    Container(
                                                                      height: MediaQuery.of(context)
                                                                          .size
                                                                          .height *
                                                                          0.4,
                                                                      child:
                                                                      Column(
                                                                        children: [
                                                                          Form(
                                                                            child:
                                                                            TextFormField(
                                                                              controller:
                                                                              text40,
                                                                              decoration:
                                                                              InputDecoration(
                                                                                focusColor: Colors.red,
                                                                                fillColor: Colors.red,
                                                                                icon: Icon(
                                                                                  Icons.monetization_on_sharp,
                                                                                ),
                                                                                border: OutlineInputBorder(
                                                                                  borderRadius: BorderRadius.all(
                                                                                    Radius.circular(7),
                                                                                  ),
                                                                                ),
                                                                                hoverColor: Colors.red,
                                                                                hintText: "le prix avec benefice",
                                                                                helperText: "le prix avec benefice",
                                                                                labelText: "le prix avec benefice",
                                                                              ),
                                                                              inputFormatters: <TextInputFormatter>[
                                                                                FilteringTextInputFormatter.digitsOnly
                                                                              ],
                                                                              // Only numbers can be entered
                                                                              validator:
                                                                                  (text) {
                                                                                if (text == null || text.isEmpty || int.parse(text) < int.parse(snapshot.data[i]['priixbini'])) {
                                                                                  return 'Text is empty';
                                                                                }
                                                                                return null;
                                                                              },
                                                                            ),
                                                                            key:
                                                                            formkeyy,
                                                                          ),
                                                                          CupertinoButton(
                                                                              child:
                                                                              Text("modifier"),
                                                                              color: Colors.indigo,
                                                                              onPressed: () {
                                                                                if (formkeyy.currentState!.validate()) {
                                                                                  setState(() {
                                                                                    var rest;
                                                                                    rest = nom_de_produit[i]['prixt'];
                                                                                    nom_de_produit[i]['prixt'] = text40.text;
                                                                                    print(element2[i]['prixt']);
                                                                                    nom_de_produit[i]['priixbini'] = (int.parse(text40.text) - int.parse(element2[i]['prixg'])).toString();
                                                                                    print(nom_de_produit);
                                                                                    gedata();
                                                                                    element[i] = int.parse(text40.text);
                                                                                    all = all - (int.parse(rest) - int.parse(text40.text));
                                                                                    text40.clear();

                                                                                    Navigator.pop(context);
                                                                                  });
                                                                                }
                                                                              })
                                                                        ],
                                                                      ),
                                                                    ),
                                                                  ));
                                                            });
                                                          },
                                                        ),
                                                      ),
                                                      Divider(
                                                        height: 5,
                                                        color: Colors.black54,
                                                      )
                                                    ],
                                                  );
                                                },
                                              );
                                            },
                                          );
                                        },
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(
                              height: MediaQuery.of(context).size.height * 0.02,
                            ),
                            Row(
                              children: [
                                SizedBox(
                                  width: MediaQuery.of(context).size.width * 0.01,
                                ),
                                CupertinoButton(
                                    child: Text("Ajouter",style: TextStyle(
                                        fontSize: 23
                                    ),),
                                    color: Colors.green,
                                    padding: EdgeInsets.only(
                                        left:
                                        MediaQuery.of(context).size.width * 0.05,
                                        right:
                                        MediaQuery.of(context).size.width * 0.05),
                                    onPressed: () {
                                      showDialog(
                                          context: context,
                                          builder: (_) => AlertDialog(
                                            content: Container(
                                              height: MediaQuery.of(context)
                                                  .size
                                                  .height *
                                                  0.4,
                                              child: Column(
                                                children: [
                                                  Container(
                                                    child: TextFormField(
                                                      decoration: InputDecoration(
                                                        focusColor: Colors.red,
                                                        fillColor: Colors.red,
                                                        icon: Icon(
                                                          Icons.paste_rounded,
                                                        ),
                                                        border:
                                                        OutlineInputBorder(
                                                          borderRadius:
                                                          BorderRadius.all(
                                                            Radius.circular(7),
                                                          ),
                                                        ),
                                                        hoverColor: Colors.red,
                                                        hintText:
                                                        "le ID de produit",
                                                        helperText:
                                                        "ID de produit ",
                                                        labelText:
                                                        "ID de produit",
                                                      ),
                                                      controller: text777,
                                                    ),
                                                  ),
                                                  Container(
                                                    child: TextFormField(
                                                      decoration: InputDecoration(
                                                        focusColor: Colors.red,
                                                        fillColor: Colors.red,
                                                        icon: Icon(
                                                          Icons.paste_rounded,
                                                        ),
                                                        border:
                                                        OutlineInputBorder(
                                                          borderRadius:
                                                          BorderRadius.all(
                                                            Radius.circular(7),
                                                          ),
                                                        ),
                                                        hoverColor: Colors.red,
                                                        hintText:
                                                        "quantitè",
                                                        helperText:
                                                        "quantitè ",
                                                        labelText:
                                                        "quantitè",
                                                      ),
                                                      controller:text56,
                                                    ),
                                                  ),
                                                  SizedBox(
                                                    height: MediaQuery.of(context)
                                                        .size
                                                        .height *
                                                        0.02,
                                                  ),
                                                  CupertinoButton(
                                                      child: Text("ajouter"),
                                                      color: Colors.green,
                                                      padding: EdgeInsets.only(
                                                          left: MediaQuery.of(
                                                              context)
                                                              .size
                                                              .width *
                                                              0.03,
                                                          right: MediaQuery.of(
                                                              context)
                                                              .size
                                                              .width *
                                                              0.03),
                                                      onPressed: () {
                                                        setState(() {
                                                          for(var j=1;j<=int.parse(text56.text);j++){
                                                            for (var i = 0;
                                                            i <=
                                                                test.length - 1;
                                                            i++) {
                                                              if (test[i]["id"] ==
                                                                  text777
                                                                      .text ||
                                                                  test[i]["nomproduit"] ==
                                                                      text777
                                                                          .text ||
                                                                  test[i]["codebar"] ==
                                                                      text777
                                                                          .text) {
                                                                nom_de_produit
                                                                    .add(test[i]);
                                                                element.add(int
                                                                    .parse(test[i]
                                                                ["prixt"]));
                                                                print(
                                                                    "sssssssssssssss$element");
                                                                print(
                                                                    "ssssssss$nom_de_produit");
                                                                fin();
                                                                text00.clear();
                                                              }
                                                            }
                                                          }
                                                          Navigator.of(context)
                                                              .pop();
                                                        });
                                                      }),
                                                ],
                                              ),
                                            ),
                                          ));
                                    }),
                                SizedBox(
                                  width: MediaQuery.of(context).size.width * 0.02,
                                ),
                                CupertinoButton(
                                    child: Text("Vente(F1)",style: TextStyle(
                                        fontSize: 23
                                    ),),
                                    color: Colors.orange,
                                    padding: EdgeInsets.only(
                                        left:
                                        MediaQuery.of(context).size.width * 0.05,
                                        right:
                                        MediaQuery.of(context).size.width * 0.05),
                                    onPressed: () async {
                                      setState(() {
                                        if (element2.isNotEmpty) {
                                          setState(() {
                                            for (var i = 0;
                                            i <= element2.length - 1;
                                            i++) {
                                              addata(
                                                  element2[i]['nomproduit'],
                                                  element2[i]['prixg'],
                                                  element2[i]['prixt'],
                                                  element2[i]['priixbini'],
                                                  element2[i]['id'],
                                                  element2[i]['codebar']);
                                            }


                                          });
                                        } else {
                                          setState(() {
                                            all = 0;
                                            sub = 0;
                                            element2.clear();
                                            element.clear();
                                            crid=0;
                                            rest=0;
                                            print(sub);
                                            print(all);
                                          });
                                          print("goddd");
                                        }


                                      });
                                      showDialog(
                                          context: context,
                                          builder: (_) => AlertDialog(
                                            content:code(widget.boutique, all, element2,all-crid,crid,name,prenom,num,"00000"),
                                            actions: [
                                              CupertinoButton(
                                                  child: Text("vente"),
                                                  color: Colors.amber,
                                                  onPressed: () {
                                                    setState(() {
                                                      element2.clear();
                                                      element.clear();
                                                      all = 0;
                                                      crid=0;
                                                      print("test");
                                                      Navigator.of(context).pop();
                                                    });
                                                  })
                                            ],
                                          ));
                                    }),
                                SizedBox(
                                  width: MediaQuery.of(context).size.width * 0.02,
                                ),

                                CupertinoButton(
                                    child: Text("Credit(F10)",style: TextStyle(
                                        fontSize: 23
                                    ),),
                                    color: CupertinoColors.systemRed,
                                    padding: EdgeInsets.only(
                                        left:
                                        MediaQuery.of(context).size.width * 0.05,
                                        right:
                                        MediaQuery.of(context).size.width * 0.05),
                                    onPressed: () {
                                      showDialog(
                                          context: context,
                                          builder: (_) => AlertDialog(
                                            title: Center(
                                              child: Text(
                                                "Credit",
                                                style: TextStyle(fontSize: 25),
                                              ),
                                            ),
                                            content: Container(
                                              width: MediaQuery.of(context)
                                                  .size
                                                  .width *
                                                  0.3,
                                              child: SingleChildScrollView(
                                                child: Column(
                                                  children: [

                                                    TextFormField(
                                                      decoration: InputDecoration(
                                                        focusColor: Colors.red,
                                                        fillColor: Colors.red,
                                                        icon: Icon(
                                                          Icons.paste_rounded,
                                                        ),
                                                        border:
                                                        OutlineInputBorder(
                                                          borderRadius:
                                                          BorderRadius.all(
                                                            Radius.circular(7),
                                                          ),
                                                        ),
                                                        hoverColor: Colors.red,
                                                        hintText:
                                                        "Nom de persone",
                                                        helperText:
                                                        "Nom de persone ",
                                                        labelText: "Nom de persone",
                                                      ),
                                                      controller: text33,
                                                      onTap: () {
                                                        setState(() {
                                                          text88.text = all.toString();
                                                        });
                                                      },
                                                    ),
                                                    TextFormField(
                                                      decoration: InputDecoration(
                                                        focusColor: Colors.red,
                                                        fillColor: Colors.red,
                                                        icon: Icon(
                                                          Icons.paste_rounded,
                                                        ),
                                                        border:
                                                        OutlineInputBorder(
                                                          borderRadius:
                                                          BorderRadius.all(
                                                            Radius.circular(7),
                                                          ),
                                                        ),
                                                        hoverColor: Colors.red,
                                                        hintText: "prenom",
                                                        helperText: "prenom ",
                                                        labelText: "prenom",
                                                      ),
                                                      controller: text44,
                                                    ),

                                                    TextFormField(
                                                      decoration: InputDecoration(
                                                        focusColor: Colors.red,
                                                        fillColor: Colors.red,
                                                        icon: Icon(
                                                          Icons.phone,
                                                        ),
                                                        border:
                                                        OutlineInputBorder(
                                                          borderRadius:
                                                          BorderRadius.all(
                                                            Radius.circular(7),
                                                          ),
                                                        ),
                                                        hoverColor: Colors.red,
                                                        hintText: "telephone",
                                                        helperText: "telephone",
                                                        labelText: "telephone",
                                                      ),
                                                      inputFormatters: <
                                                          TextInputFormatter>[
                                                        FilteringTextInputFormatter
                                                            .digitsOnly
                                                      ],
                                                      // Only numbers can be entered
                                                      controller: text55,
                                                    ),
                                                    TextFormField(
                                                      decoration: InputDecoration(
                                                        focusColor: Colors.red,
                                                        fillColor: Colors.red,
                                                        icon: Icon(
                                                          Icons.credit_card,
                                                        ),
                                                        border:
                                                        OutlineInputBorder(
                                                          borderRadius:
                                                          BorderRadius.all(
                                                            Radius.circular(7),
                                                          ),
                                                        ),
                                                        hoverColor: Colors.red,
                                                        hintText:
                                                        "la carte nationale",
                                                        helperText:
                                                        "la carte nationale",
                                                        labelText:
                                                        "la carte nationale",
                                                      ),
                                                      controller: text66,
                                                    ),
                                                    SizedBox(
                                                      height:
                                                      MediaQuery.of(context)
                                                          .size
                                                          .height *
                                                          0.01,
                                                    ),
                                                    Row(
                                                      children: [
                                                        SizedBox(
                                                          width: MediaQuery.of(
                                                              context)
                                                              .size
                                                              .width *
                                                              0.03,
                                                        ),
                                                        Container(
                                                          child: TextFormField(

                                                            decoration:
                                                            InputDecoration(
                                                              focusColor:
                                                              Colors.red,
                                                              fillColor:
                                                              Colors.red,
                                                              icon: Icon(
                                                                Icons
                                                                    .monetization_on_sharp,
                                                              ),
                                                              border:
                                                              OutlineInputBorder(
                                                                borderRadius:
                                                                BorderRadius
                                                                    .all(
                                                                  Radius.circular(
                                                                      7),
                                                                ),
                                                              ),
                                                              hoverColor:
                                                              Colors.red,
                                                              hintText:
                                                              "prix total",
                                                              helperText:
                                                              "prix total ",
                                                              labelText:
                                                              "prix total",
                                                            ),
                                                            inputFormatters: <
                                                                TextInputFormatter>[
                                                              FilteringTextInputFormatter
                                                                  .digitsOnly
                                                            ],
                                                            // Only numbers can be entered
                                                            validator: (text) {
                                                              if (text == null ||
                                                                  text.isEmpty) {
                                                                return 'Text is empty';
                                                              }
                                                              return null;
                                                            },
                                                            controller: text88,
                                                          ),
                                                          width: MediaQuery.of(
                                                              context)
                                                              .size
                                                              .width *
                                                              0.1,
                                                        ),
                                                        SizedBox(
                                                          width: MediaQuery.of(
                                                              context)
                                                              .size
                                                              .width *
                                                              0.03,
                                                        ),
                                                        Container(
                                                          child: TextFormField(
                                                            decoration:
                                                            InputDecoration(
                                                              focusColor:
                                                              Colors.red,
                                                              fillColor:
                                                              Colors.red,
                                                              icon: Icon(
                                                                Icons
                                                                    .monetization_on_sharp,
                                                              ),
                                                              border:
                                                              OutlineInputBorder(
                                                                borderRadius:
                                                                BorderRadius
                                                                    .all(
                                                                  Radius.circular(
                                                                      7),
                                                                ),
                                                              ),
                                                              hoverColor:
                                                              Colors.red,
                                                              hintText: "rest de piémont",
                                                              helperText:
                                                              "rest de piémont",
                                                              labelText: "rest de piémont",
                                                            ),
                                                            controller: text99,
                                                            inputFormatters: <
                                                                TextInputFormatter>[
                                                              FilteringTextInputFormatter
                                                                  .digitsOnly
                                                            ],
                                                            // Only numbers can be entered
                                                            validator: (text) {
                                                              if (text == null ||
                                                                  text.isEmpty) {
                                                                return 'Text is empty';
                                                              }
                                                              return null;
                                                            },
                                                          ),
                                                          width: MediaQuery.of(
                                                              context)
                                                              .size
                                                              .width *
                                                              0.1,
                                                        ),
                                                      ],
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                            actions: [
                                              CupertinoButton(
                                                  child: Text("Credit"),
                                                  color: Colors.amber,
                                                  onPressed: () {
                                                    print(nomproduittt);
                                                    print(prixggg);
                                                    print(prixttt);
                                                    print(priixbiniii);
                                                    cri(
                                                        text33.text,
                                                        text44.text,
                                                        text55.text,
                                                        text66.text,
                                                        "Rest de piémont",
                                                        all,
                                                        " 0",
                                                        " 0",
                                                        text99.text)
                                                        .then((value) {
                                                      text33.clear();
                                                      text44.clear();
                                                      text55.clear();
                                                      text66.clear();
                                                      text77.clear();
                                                      text88.clear();
                                                      text99.clear();
                                                      Navigator.of(context).pop();
                                                    });
                                                  }),
                                              CupertinoButton(
                                                  child: Text("Anuler"),
                                                  color: Colors.black45,
                                                  onPressed: () {
                                                    Navigator.of(context).pop();
                                                    text33.clear();
                                                    text44.clear();
                                                    text55.clear();
                                                    text66.clear();
                                                    text77.clear();
                                                    text88.clear();
                                                    text99.clear();
                                                  }),
                                            ],
                                          ));
                                    }),
                                SizedBox(
                                  width: MediaQuery.of(context).size.width * 0.02,
                                ),
                                CupertinoButton(
                                  padding: EdgeInsets.only(
                                      left:
                                      MediaQuery.of(context).size.width * 0.05,
                                      right:
                                      MediaQuery.of(context).size.width * 0.05),
                                  onPressed: () {
                                    setState(() {
                                      getboutiquelist();
                                      listitem=choix;
                                      showDialog(context: context, builder:(_)=>AlertDialog(
                                        content: Column(
                                          children: [
                                            Container(
                                              child: Row(
                                                children: [
                                                  DropdownButton(
                                                    hint: Text("choix"),
                                                    icon: const Icon(Icons.arrow_downward),
                                                    iconSize: 20,
                                                    elevation: 16,
                                                    style:
                                                    const TextStyle(color: Colors.black, fontSize: 20),
                                                    underline: Container(
                                                      height: 4,
                                                      color: Colors.deepOrange,
                                                    ),
                                                    value: valuechose,
                                                    onChanged: (newValue) {
                                                      setState(() {
                                                        valuechose = newValue!;
                                                        print(valuechose);
                                                      });
                                                    },
                                                    items: listitem.map((vla) {
                                                      return DropdownMenuItem(
                                                        value: vla,
                                                        child: Text(vla),
                                                      );
                                                    }).toList(),
                                                  ),
                                                  SizedBox(
                                                    width: 10,
                                                  ),
                                                  Container(
                                                    child: StreamBuilder(
                                                      stream: Stream.fromFuture(Future(() {
                                                        return tootal;
                                                      })),
                                                      builder: (context, snapshot) {
                                                        if (!snapshot.hasData) {
                                                          return CircularProgressIndicator();
                                                        }
                                                        return Container(
                                                          decoration: BoxDecoration(
                                                            borderRadius: BorderRadius.all(Radius.circular(20)),

                                                          ),

                                                          child: Center(
                                                              child: Row(
                                                                children: [
                                                                  Text(
                                                                    " :" + (valuechose.toString()) ,
                                                                    style: TextStyle(fontSize:20,
                                                                    ),
                                                                  ),



                                                                ],
                                                              )),
                                                        );
                                                      },
                                                    ),
                                                  )
                                                ],
                                              ),
                                            ),
                                            Container(
                                              width: MediaQuery.of(context).size.width * 0.15,
                                              child: TextFormField(
                                                onTap: (){
                                                  setState(() {
                                                    valuechose= valuechose;
                                                  });
                                                },
                                                controller: text31,
                                                decoration: InputDecoration(
                                                  focusColor: Colors.red,
                                                  fillColor: Colors.red,
                                                  icon: Icon(
                                                    Icons.monetization_on_sharp,
                                                  ),
                                                  border: OutlineInputBorder(
                                                    borderRadius: BorderRadius.all(
                                                      Radius.circular(7),
                                                    ),
                                                  ),
                                                  hoverColor: Colors.red,
                                                  hintText: "sans bénéfice",
                                                  helperText: "sans bénéfice",
                                                  labelText: "sans bénéfice",
                                                ),
                                                inputFormatters: <TextInputFormatter>[
                                                  FilteringTextInputFormatter.digitsOnly
                                                ], // Only numbers can be entered
                                              ),
                                            ),
                                            SizedBox(
                                              height: MediaQuery.of(context).size.height * 0.01,
                                            ),
                                            Container(
                                              width: MediaQuery.of(context).size.width * 0.15,
                                              child: TextFormField(
                                                controller: text4,
                                                decoration: InputDecoration(
                                                  focusColor: Colors.red,
                                                  fillColor: Colors.red,
                                                  icon: Icon(
                                                    Icons.monetization_on_sharp,
                                                  ),
                                                  border: OutlineInputBorder(
                                                    borderRadius: BorderRadius.all(
                                                      Radius.circular(7),
                                                    ),
                                                  ),
                                                  hoverColor: Colors.red,
                                                  hintText: "avec bénéfice",
                                                  helperText: "avec bénéfice",
                                                  labelText: "avec bénéfice",
                                                ),
                                                inputFormatters: <TextInputFormatter>[
                                                  FilteringTextInputFormatter.digitsOnly
                                                ], // Only numbers can be entered
                                              ),
                                            ),
                                            SizedBox(
                                              height: MediaQuery.of(context).size.height * 0.01,
                                            ),
                                          ],

                                        ),
                                        actions: [
                                          CupertinoButton(
                                            onPressed: () {
                                              setState(() {
                                                addataa(valuechose, text31.text, text4.text, "0", "0")
                                                    .then((value) {
                                                  text5.clear();
                                                  text31.clear();
                                                  text4.clear();
                                                });
                                              });
                                            },
                                            color: Colors.red,
                                            child: Text("Manuelle"),
                                          )
                                        ],
                                      ));
                                    });

                                  },
                                  color: Colors.deepPurple,
                                  child: Text("Manuelle",style: TextStyle(
                                      fontSize: 23
                                  ),),
                                ),
                              ],
                            ),
                            SizedBox(
                              height: MediaQuery.of(context).size.height * 0.01,
                            ),
                          ],
                        ),
                      )),
                )
              ],
            )),
      ));

}