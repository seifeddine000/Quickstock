import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'package:badges/badges.dart' as badges;
import 'package:flutter/src/services/asset_manifest.dart' as flutter_asset;
import 'package:google_fonts/src/asset_manifest.dart' as google_fonts_asset;

import 'package:firedart/firedart.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_typeahead/flutter_typeahead.dart';
import 'package:quickcounts/all/all/opiration/addclient.dart';
import 'package:quickcounts/all/all/opiration/clientachat.dart';
import 'package:quickcounts/all/all/opiration/fiche.dart';
import 'package:quickcounts/all/all/opiration/notification.dart';
import 'package:quickcounts/all/all/opiration/profil.dart';
import 'package:quickcounts/all/all/opiration/venteprint.dart';

import 'package:quickcounts/all/historique/forniseur.dart';
import 'package:quickcounts/all/opiration/clientvoi.dart';
import 'package:quickcounts/all/opiration/clientvoi.dart';
import 'package:quickcounts/inscri/TICKETBOUTIQUE.dart';
import 'package:quickcounts/inscri/datarecherche.dart';
import 'package:quickcounts/inscri/datte.dart';
import 'package:quickcounts/inscri/enter2.dart';
import 'package:quickcounts/inscri/reparation.dart';
import 'package:quickcounts/all/historique/testcridi.dart';
import 'package:barcode_widget/barcode_widget.dart';

import 'package:flutter/material.dart ';

import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';


import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:marquee/marquee.dart';
import 'package:pdf/pdf.dart';
import 'package:printing/printing.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:quickcounts/all/historique/historique.dart';
import 'package:quickcounts/all/opiration/codebarrrr.dart';
import 'package:quickcounts/all/opiration/opp.dart';
import 'package:quickcounts/all/opiration/parametres.dart';
import 'package:quickcounts/all/opiration/satate.dart';
import 'package:quickcounts/all/satate/cridi.dart';

import 'dart:math';

import '../all/all/opiration/garantie.dart';

import '../all/opiration/add.dart';
import 'package:quickcounts/inscri/numiro.dart';

void main() {
  if (Platform.isWindows) {
    throw UnsupportedError('Cette application ne fonctionne que sous Windows.');
  }
  runApp(enter3());
}
class enter3 extends StatefulWidget {
  late Color color;

  var boutique;



  @override
  _enter3State createState() => _enter3State();
}

class _enter3State extends State<enter3> {
  Random random = new Random();
  var responsebody;
  late List test;
  late List testt;
  late Future result;
  late List element2;
  late List element = [];
  var boutique;
  var somme;
  var nom="client";
  var telephone;

  int elev = 10;

  Future adddataa(text1, text2, text3, text4, text5, text6) async {
    http.post(
        Uri.parse(
            "https://calculate-8e7b0-default-rtdb.firebaseio.com/vente.json"),
        body: json.encode({
          "id": text5,
          "nomproduit": text1,
          "prixg": text2,
          "prixt": text3,
          "priixbini": text4,
          "codebar": text6,
          "date": DateFormat("yyyy-MM-dd").format(DateTime.now()),
          'yearr': '${DateTime.now().year}',
          "mois": DateFormat("yyyy-MM").format(DateTime.now()),
          "telephone": telephonee,
          "user": boutique
        }));
  }

  static const apikey = "AIzaSyDLUmXHG_SaRsuaPZpjOqB1kzOaa1TRtGQ";
  static const projectID = "calculate-8e7b0";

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
  TextEditingController text31 = TextEditingController();
  TextEditingController text001 = TextEditingController();
  TextEditingController text002 = TextEditingController();
  TextEditingController text003 = TextEditingController();
  TextEditingController text004 = TextEditingController();
  TextEditingController text005 = TextEditingController();
  TextEditingController text006 = TextEditingController();
  TextEditingController text007 = TextEditingController();
  TextEditingController text008 = TextEditingController();
  TextEditingController text56 = TextEditingController();
  TextEditingController text5 = TextEditingController();
  TextEditingController text4 = TextEditingController();
  TextEditingController taille = TextEditingController();
  TextEditingController taille1 = TextEditingController();
  TextEditingController textqt = TextEditingController();
  TextEditingController nom_client = TextEditingController();
  TextEditingController adrasse_client = TextEditingController();
  TextEditingController telephone_client = TextEditingController();
  final formkey = GlobalKey<FormState>();
  final formkeyy = GlobalKey<FormState>();
  final formkeyyy = GlobalKey<FormState>();
  final formkeyyyy = GlobalKey<FormState>();
  final _formkey = GlobalKey<FormState>();
  late List choix = [];

  var typeboytique;
  var uservende;



  getboutiquelist() async {
    SharedPreferences lit = await SharedPreferences.getInstance();
    typeboytique = lit.getString("typedeboutique")!;

  }

  getboutiquetype() async {
    SharedPreferences lit = await SharedPreferences.getInstance();
    choix = lit.getStringList("choix")!;


    SharedPreferences use = await SharedPreferences.getInstance();

    uservende = use.getString("user");

  }

  var num1 = 0;

  var u=0;
  var index;
  Future cri2(nom) async {
    var response = await http
        .post(Uri.parse("http://localhost/jam3iya/retour.php"), body: {
      "nom": nom,
    });
  }

  var mott;
  int j = 0;
  late List nom_de_produit = [];
  var sub = 0;
  late List seif = [
    "S",
    "L",
    "M",
    "XL",
    "XXL",
    "XXXL",
    "T",
    "36",
    "37",
    "38",
    "39",
    "40",
    "41",
    "42",
    "43",
    "44",
    "45",
    "46",
    "47",
    "48",
    "49",
    "50",
    "51",
    "52",
    " S M",
    " S L",
    " S XL",
    " S XXL",
    " S XXL",
    " S T",
    " M S",
    " M L",
    " M XL",
    " M XXL",
    " M XXXL",
    " M T",
    " L S",
    " L M",
    " L XL",
    " L XXL",
    " L XXXL",
    " L T",
    " XL S",
    " XL L",
    " XL M",
    " XL XXL",
    " XL XXXL",
    " XL T",
    " XXL S",
    " XXL L",
    " XXL M",
    " XXL XL",
    " XXL XXXL",
    " XXXL S",
    " XXXL L",
    " XXXL M",
    " XXXL XL",
    " XXXL XXL",
    " 37 36",
    " 38 37",
    " 39 38",
    " 40 39",
    " 41 40",
    " 42 41",
    " 43 42",
    " 44 43",
    " 45 44",
    " 46 45",
    " 47 46",
    " 48 47",
    " 49 48",
    " 50 49",
    " 51 50",
    " 52 51",
    " 53 52",
    " 37 36",
    " 37 37",
    " 37 38",
    " 37 39",
    " 37 40",
    " 37 41",
    " 37 42",
    " 37 43",
    " 37 44",
    " 37 45",
    " 37 46",
    " 37 47",
    " 37 48",
    " 37 49",
    " 37 50",
    " 37 51",
    " 37 52",
    " 38 36",
    " 38 37",
    " 38 38",
    " 38 39",
    " 38 40",
    " 38 41",
    " 38 42",
    " 38 43",
    " 38 44",
    " 38 45",
    " 38 46",
    " 38 47",
    " 38 48",
    " 38 49",
    " 38 50",
    " 38 51",
    " 38 52",
    " 39 36",
    " 39 37",
    " 39 38",
    " 39 39",
    " 39 40",
    " 39 41",
    " 39 42",
    " 39 43",
    " 39 44",
    " 39 45",
    " 39 46",
    " 39 47",
    " 39 48",
    " 39 49",
    " 39 50",
    " 39 51",
    " 39 52",
    " 40 36",
    " 40 37",
    " 40 38",
    " 40 39",
    " 40 40",
    " 40 41",
    " 40 42",
    " 40 43",
    " 40 44",
    " 40 45",
    " 40 46",
    " 40 47",
    " 40 48",
    " 40 49",
    " 40 50",
    " 40 51",
    " 40 52",
    " 41 36",
    " 41 37",
    " 41 38",
    " 41 39",
    " 41 40",
    " 41 41",
    " 41 42",
    " 41 43",
    " 41 44",
    " 41 45",
    " 41 46",
    " 41 47",
    " 41 48",
    " 41 49",
    " 41 50",
    " 41 51",
    " 41 52",
    " 42 36",
    " 42 37",
    " 42 38",
    " 42 39",
    " 42 40",
    " 42 41",
    " 42 42",
    " 42 43",
    " 42 44",
    " 42 45",
    " 42 46",
    " 42 47",
    " 42 48",
    " 42 49",
    " 42 50",
    " 42 51",
    " 42 52",
    " 43 36",
    " 43 37",
    " 43 38",
    " 43 39",
    " 43 40",
    " 43 41",
    " 43 42",
    " 43 43",
    " 43 44",
    " 43 45",
    " 43 46",
    " 43 47",
    " 43 48",
    " 43 49",
    " 43 50",
    " 43 51",
    " 43 52",
    " 44 36",
    " 44 37",
    " 44 38",
    " 44 39",
    " 44 40",
    " 44 41",
    " 44 42",
    " 44 43",
    " 44 44",
    " 44 45",
    " 44 46",
    " 44 47",
    " 44 48",
    " 44 49",
    " 44 50",
    " 44 51",
    " 44 52",
    " 45 36",
    " 45 37",
    " 45 38",
    " 45 39",
    " 45 40",
    " 45 41",
    " 45 42",
    " 45 43",
    " 45 44",
    " 45 45",
    " 45 46",
    " 45 47",
    " 45 48",
    " 45 49",
    " 45 50",
    " 45 51",
    " 45 52",
    " 46 36",
    " 46 37",
    " 46 38",
    " 46 39",
    " 46 40",
    " 46 41",
    " 46 42",
    " 46 43",
    " 46 44",
    " 46 45",
    " 46 46",
    " 46 47",
    " 46 48",
    " 46 49",
    " 46 50",
    " 46 51",
    " 46 52",
    " 47 36",
    " 47 37",
    " 47 38",
    " 47 39",
    " 47 40",
    " 47 41",
    " 47 42",
    " 47 43",
    " 47 44",
    " 47 45",
    " 47 46",
    " 47 47",
    " 47 48",
    " 47 49",
    " 47 50",
    " 47 51",
    " 47 52",
    " 48 36",
    " 48 37",
    " 48 38",
    " 48 39",
    " 48 40",
    " 48 41",
    " 48 42",
    " 48 43",
    " 48 44",
    " 48 45",
    " 48 46",
    " 48 47",
    " 48 48",
    " 48 49",
    " 48 50",
    " 48 51",
    " 48 52",
    " 49 36",
    " 49 37",
    " 49 38",
    " 49 39",
    " 49 40",
    " 49 41",
    " 49 42",
    " 49 43",
    " 49 44",
    " 49 45",
    " 49 46",
    " 49 47",
    " 49 48",
    " 49 49",
    " 49 50",
    " 49 51",
    " 49 52",
    " 50 36",
    " 50 37",
    " 50 38",
    " 50 39",
    " 50 40",
    " 50 41",
    " 50 42",
    " 50 43",
    " 50 44",
    " 50 45",
    " 50 46",
    " 50 47",
    " 50 48",
    " 50 49",
    " 50 50",
    " 50 51",
    " 50 52",
    " 51 36",
    " 51 37",
    " 51 38",
    " 51 39",
    " 51 40",
    " 51 41",
    " 51 42",
    " 51 43",
    " 51 44",
    " 51 45",
    " 51 46",
    " 51 47",
    " 51 48",
    " 51 49",
    " 51 50",
    " 51 51",
    " 51 52",
    " 52 36",
    " 52 37",
    " 52 38",
    " 52 39",
    " 52 40",
    " 52 41",
    " 52 42",
    " 52 43",
    " 52 44",
    " 52 45",
    " 52 46",
    " 52 47",
    " 52 48",
    " 52 49",
    " 52 50",
    " 52 51",
    " 52 52"
  ];
  late String dropdownValue;
  var name, prenom;
  var num;
  late List riparation = [];
  late List Clinet = [];
  late List qtprod = [];
  late List qtprod2 = [];

  var valuechose;
  List listitem = [];
  String? selectedid;
  late List cridilist = [];
  Future getlistcridi() async {
    var response =
    await http.get(Uri.parse("http://localhost/jam3iya/crid1.php"));
    var responsebody = jsonDecode(response.body);
    cridilist = responsebody;



    return responsebody;
  }

  Future getdataclient() async {
    var response =
    await http.get(Uri.parse("http://localhost/jam3iya/getclient.php"));
    var responsebody = jsonDecode(response.body);
    Clinet = responsebody;
    return responsebody;
  }

  late List venteau = [];
  late List list_att=[];

  Future getdata() async {
    var response =
    await http.get(Uri.parse("http://localhost/jam3iya/vent.php"));

    var responsebody = jsonDecode(response.body);
    venteau = responsebody;
    return responsebody;
  }

  deleteitems() async {
    CollectionReference grocerycollextion =
    Firestore.instance.collection("vente");
    grocerycollextion.document(selectedid!).delete();
  }

  late List<Document> groceries = [];

  Future<List<Document>> getGroceriess() async {
    CollectionReference grocerycollextion =
    Firestore.instance.collection("vente");
    groceries = await grocerycollextion
        .where("telephone", isEqualTo: telephonee)
        .where("date",
        isEqualTo: DateFormat("yyyy-MM-dd").format(DateTime.now()))
        .get();
    //print( "elemen de list ${groceries}");

    return groceries;
  }

  Future<List<Document>> getGroceries() async {
    List<Document> groceries = await Firestore.instance
        .collection('vente')
        .where("telephone", isEqualTo: telephonee)
        .where("date",
        isEqualTo: DateFormat("yyyy-MM-dd").format(DateTime.now()))
        .get();

    return groceries;
  }

  Future crididata() async {
    var response =
    await http.get(Uri.parse("http://localhost/jam3iya/vessale.php"));
    var responsebody = jsonDecode(response.body);
    testt = responsebody;

    return responsebody;
  }

  var sommestockkk = 0;
  var rest = 0.0;
  var crid = 0.0;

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

  Future addata(var text1, text2, text3, text4, text5, text6, text7, text8,
      text9, text10, text11, text12, text13,text14,text15,text16) async {




    var response = await http.post(Uri.parse("http://localhost/jam3iya/advente.php"), body: {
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
      "prixg2":text15,
    }).then((value) {

    });
  }

  Future addretour(var text1, text2, text3, text4) async {
    var response = await http
        .post(Uri.parse("http://localhost/jam3iya/retourstock.php"), body: {
      "nomproduit": text1,
      "codebar": text2,
      "prixg": text3,
      "nomfornuseur": text4,
    });
  }

  var verssement = 0;
  var cridit = 0;

  Future addataclient(
      var text1, text2, text3, text4, text5, text6, text7, text8) async {
    int randomNumber = random.nextInt(1000);

    var response = await http
        .post(Uri.parse("http://localhost/jam3iya/addventeclient.php"), body: {
      "id": text5,
      "nomproduit": text1,
      "prixg": text2,
      "prixt": text3,
      "priixbini": text4,
      "codebar": text6,
      "time": DateFormat.yMMMEd().format(DateTime.now()),
      "user": text7,
      "phone": text8,
    });
  }

  Future addataaa(var text1, text2, text3, text5, text6) async {

    int randomNumber = random.nextInt(1000);
    var response = await http
        .post(Uri.parse("http://localhost/jam3iya/advente.php"), body: {
      "id": text5,
      "nomproduit": text1,
      "prixg": text2,
      "prixt": text3,
      "priixbini": (int.parse(text4.text) - int.parse(text31.text)).toString(),
      "codebar": text6,
      "time": DateFormat.yMMMEd().format(DateTime.now()),
    });
  }

  var r = 0;
  var r1 = 0;
  var r2 = 0;
  var existe ="yes";

  Future addataa(var text1, text2, text3, text4, text5, text6, text7) async {
    int randomNumber = random.nextInt(1000);
    var response =
    await http.post(Uri.parse("http://localhost/jam3iya/rip.php"), body: {
      "nom": text1,
      "nomproduit": text3,
      "prixg": text5,
      "prixt": text4,
      "priixbini": (int.parse(text4) - int.parse(text5)).toString(),
      "probleme": text6,
      "element": text7,
      "telephone": text2,
    });
  }
  Future verification_de_produit_vente(i)async{
    for(var ti =0;ti<=nom_de_produit.length-1;ti++){
      if(nom_de_produit[ti]["codebar"] ==test[i]["codebar"]){
        setState((){

          existe ="no";
        });

      }else{
        existe ="yes";

      }
    }

  }

  late List datavente = [];
  late List listbone = [];
  Future list_ricupe_date(text1) async {
    for (var i = 0; i <= datavente.length - 1; i++) {
      try {
        if (datavente[i]["numbon"] == text1) {
          listbone.add(datavente[i]);
        }
      } on Exception catch (e) {

      }

      //;

    }

  }

  var prixggg;
  var prixttt;
  var nomproduittt;
  var priixbiniii;
  var codebarrr;
  var telephonee;
  var userb;
  late List ventelist2 = [];

  Future cri(nom, prenom, card, telephone, nomproduit, prixt, prixg, priixbini,
      cridi, numbon, qut) async {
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
      "numbon": numbon,
      "qut": qut,
    });
  }

  Future gedata2() async {
    var response = await http.get(Uri.parse("http://localhost/jam3iya/venteh.php"));
    var responsebody = jsonDecode(response.body);
    ventelist2 = responsebody;


    return responsebody;
  }
  var fb;
  getmotdepass() async {
    SharedPreferences mot = await SharedPreferences.getInstance();
    mott = mot.getString("motdepass");
    telephone = mot.getString("telephone");

    SharedPreferences fbb = await SharedPreferences.getInstance();
    fb = fbb.getString("facebook");

    SharedPreferences mottt = await SharedPreferences.getInstance();
    telephonee = mottt.getString("ppp");

    SharedPreferences use = await SharedPreferences.getInstance();
    userb = use.getString("user");

  }

  var ventetest = 0;

  var all = 0.0;
  var tootal;

  void fin() async {
    setState(() {
      all = 0.0;
      //all = all - sub;
    });

    for (int i = 0; i <= element.length - 1; i++) {
      all = element[i] + all;
    }

  }

  var testtt;

  Future gedata() async {
    var response =
    await http.get(Uri.parse("http://localhost/jam3iya/vessale.php"));
    var responsebody = jsonDecode(response.body);
    test = responsebody;


    getventee();

    return responsebody;
  }

  Future gedataaa() async {
    var response =
    await http.get(Uri.parse("http://localhost/jam3iya/crid1.php"));
    var responsebody = jsonDecode(response.body);
    testtt = responsebody;



    return responsebody;
  }

  var logd;
  var langage2;
  var date;

  getboutique() async {
    SharedPreferences boutiquee = await SharedPreferences.getInstance();
    boutique = boutiquee.getString("boutique");

    SharedPreferences logo = await SharedPreferences.getInstance();
    logd = logo.getString("logo");

    SharedPreferences langage = await SharedPreferences.getInstance();
    langage2=langage.getString("langage");

    SharedPreferences datee = await SharedPreferences.getInstance();
    date=datee.getInt("date");
  }

  double alphaa = 100;
  var bluee = 12;
  var greeen = 142;
  var reed = 240;

  Future getventee() async {
    var response =
    await http.get(Uri.parse("http://localhost/jam3iya/venteh.php"));
    var responsebody = jsonDecode(response.body);
    datavente = responsebody;


    setState(() {

      cal2();
      calcule();
    });
  }

  late List reste = [];
  late List reste2 = [];
  var ress = 0;
  var tour = 0;
  var sommestockk = 0;

  Future cal2() async {
    for (int j = 0; j <= test.length - 1; j++) {
      if (test[j]["exp"] =='${DateFormat("yyyy").format(DateTime.now())}-${int.parse(DateFormat("MM").format(DateTime.now()))-date}-${DateFormat("dd").format(DateTime.now())}') {
        setState(() {
          reste2.add(test[j]);
        });
        if(reste2.isNotEmpty){
          showDialog(context: context, builder: (_)=>AlertDialog(
            actions: [
              ElevatedButton(onPressed: (){
                Navigator.of(context).pop();
              }, child:Text(langage2=="Francer"?"ok":"نعم") )
            ],
            content: Text(langage2=="Francer"?"Certains produits ont expiré":"هناك بعض المنتجات إنتهت صلاحياتها"),

          ));
        }
      }
    }
  }

  Future calcule() async {
    for (int j = 0; j <= test.length - 1; j++) {
      // print("je suis test"+(test[j]).toString());
      for (int i = 0; i <= datavente.length - 1; i++) {
        //print("je suis vente"+(datavente[i]).toString());
        if (datavente[i]["codebar"] == test[j]["codebar"]) {
          sommestockk = sommestockk + 1;
        }
      }
      if (sommestockk == (int.parse(test[j]["stock"]) - 1)) {
        setState(() {
          reste.add(test[j]);
        });
      }
      sommestockk = 0;

    }


  }

  getall() async {
    SharedPreferences aplpha = await SharedPreferences.getInstance();
    setState(() {
      alphaa = aplpha.getDouble("alpha")!;


      bluee = aplpha.getInt("blue")!;

      reed = aplpha.getInt("red")!;

      greeen = aplpha.getInt("green")!;

    });
  }

  var _timeday = TimeOfDay.now();
  var testcnx = "ok";


  FocusNode focusNode1 = FocusNode();
  FocusNode focusNode2 = FocusNode();



  @override
  void initState() {
    setState(() {
      focusNode1.requestFocus();
      focusNode2.requestFocus();


    });
    setState(() {
      getall();
      gedata();
      crididata();
      getdataclient();
      gedataaa();
      getlistcridi();
      gedata2();
      getventee();


      getboutiquelist();
      getboutique();
      getmotdepass();
      getboutiquetype();

      tootal = 0.0;
    });

    setState(() {
      getmotdepass();
    });
    // TODO: implement initState
    super.initState();
    Timer.periodic(const Duration(seconds: 1), (temer) {
      if (_timeday.minute != TimeOfDay.now().minute) {
        setState(() {
          _timeday = TimeOfDay.now();
        });
      }
    });
  }

  late List listnomenvoi = [];

  @override
  dispose() {
    super.dispose();

    _connectivitySubscription.cancel();
  }

  Future numbre() async {
    num1 = (int.parse("${DateTime.now().year}")*int.parse("${DateTime.now().month}")*int.parse("${DateTime.now().day}")*int.parse("${DateTime.now().minute}")*int.parse('${DateTime.now().second}')*int.parse('${DateTime.now().hour}'));

  }

  vente() {
    setState(() {
      setState(() {
        if (element2.isNotEmpty) {
          setState(() {
            for (var i = 0; i <=nom_de_produit.length - 1; i++) {
              addata(
                  nom_de_produit[i]['nomproduit'],
                  nom_de_produit[i]['prixg'],
                  nom_de_produit[i]['prixt'],
                  nom_de_produit[i]['priixbini'],
                  nom_de_produit[i]['id'],
                  nom_de_produit[i]['codebar'],
                  (i + 1).toString(),
                  userb,
                  typeboytique == "vetement" ?nom_de_produit[i]['taille'] : "null",
                  (num1 * 99 * 98 * 09 * 07).toString(),
                  nom_de_produit[i]['verssement'],
                  nom_de_produit[i]['cridi'],
                  "0",nom_de_produit[i]['qt'], nom_de_produit[i]['prixg2'], nom_de_produit[i]['prixbini2']);
              if (testcnx == "oki") {
                setState(() {
                  cloud(
                      element2[i]['nomproduit'],
                      element2[i]['prixg'],
                      element2[i]['prixt'],
                      element2[i]['priixbini'],
                      element2[i]['id'],
                      element2[i]['codebar'],
                      (i + 1).toString(),
                      userb,
                      typeboytique == "vetement"
                          ? element2[i]['taille']
                          : "null");
                });
                if (listnomenvoi.isNotEmpty) {
                  for (var s = 0; s <= listnomenvoi.length - 1; s++) {
                    cloud(
                        listnomenvoi[i]['nomproduit'],
                        listnomenvoi[i]['prixg'],
                        listnomenvoi[i]['prixt'],
                        listnomenvoi[i]['priixbini'],
                        listnomenvoi[i]['id'],
                        listnomenvoi[i]['codebar'],
                        (listnomenvoi[i]['unm']).toString(),
                        userb,
                        typeboytique == "vetement" ? element2[i]['taille'] : "null");
                  }
                  listnomenvoi.clear();
                }
                datavente.clear();
              }
              if (testcnx == "notoki") {
                listnomenvoi.add(element2[i]);
              }


              datavente.clear();
            }
          });
        } else {
          setState(() {
            all = 0;
            sub = 0;
            element2.clear();
            element.clear();
            nom_de_produit.clear();
            crid = 0;
            rest = 0;

          });

        }
      });
      element2.clear();
      element.clear();
      all = 0;
      crid = 0;

    });
  }

  late StreamSubscription _connectivitySubscription;

  TextEditingController text0000 = TextEditingController();
  TextEditingController text3300 = TextEditingController();
  TextEditingController text4400 = TextEditingController();
  TextEditingController ventedetale = TextEditingController();
  final formkey00 = GlobalKey<FormState>();

  Future adddataaclient() async {
    var response = await http
        .post(Uri.parse("http://localhost/jam3iya/addclient.php"), body: {
      "nom": text0000.text,
      "telephone": text3300.text,
    });
  }

  late List recupiration = [];
  var all2 = 0.0;
  var cridi2 = 0.0;

  Future recupe(text1) async {
    gedata2();

    for (var i = 0; i <= ventelist2.length - 1; i++) {
      try {
        if (ventelist2[i]["numbon"] == text1) {
          all2 = (double.parse(ventelist2[i]["prixt"])*double.parse(ventelist2[i]["qt"])) + all2;
          recupiration.add(ventelist2[i]);
        }
      } on Exception catch (e) {
      }

      //;

    }
  }



  var name2;
  var versemment3 = 0.0;
  Future recupecridi(text1) async {
    for (var z = 0; z <= cridilist.length - 1; z++) {
      try {
        if (cridilist[z]["numbon"] == text1) {
          //MACHE YOUDKHALE
          name2 = cridilist[z]["nom"];


          cridi2 = (double.parse(cridilist[z]["prixt"]) -
              double.parse(cridilist[z]["cridii"])) +
              cridi2;

          versemment3 = double.parse(cridilist[z]["cridii"]) + versemment3;
        }
      } on Exception catch (e) {
      }

      //;

    }

  }

  var ent = false;

  dnx() async {
    SharedPreferences mot = await SharedPreferences.getInstance();
    mot.setString("motdepass", "no");
  }
  double somme_fact=0.0;
  double credit_somme=0.0;
  double verssment_somme=0.0;
  var num_bon;
  Future print_facture(num_facture)async{
    somme_fact=0.0;
    credit_somme=0.0;
    verssment_somme=0.0;
    list_att.clear();
    for(var i=0;i<= venteau.length-1;i++){
      num_bon=num_facture;
      if(venteau[i]["numbon"]==num_facture){
        list_att.add(venteau[i]);
        somme_fact=somme_fact+double.parse(venteau[i]["prixt"]);
        credit_somme=credit_somme+double.parse(venteau[i]["cridi"]);
        verssment_somme=verssment_somme+double.parse(venteau[i]["verssement"]);

      }
    }

  }

  validetaile() {
    if (typeboytique == "vetement") {
      setState(() {
        element2[element2.length - 1]["taille"] = taille.text;
        taille.clear();
        Navigator.of(context).pop();
      });
    }
  }

  //CollectionReference grocerycollextion = Firestore.instance.collection("vente");
  cloud(text1, text2, text3, text4, text5, text6, text7, text8, text9) async {
    CollectionReference grocerycollextion =
    Firestore.instance.collection("vente");
    await grocerycollextion.add({
      "id": text5,
      "nomproduit": text1,
      "prixg": text2,
      "prixt": text3,
      "priixbini": text4,
      "codebar": text6,
      "date": DateFormat("yyyy-MM-dd").format(DateTime.now()),
      'yearr': '${DateTime.now().year}',
      "mois": DateFormat("yyyy-MM").format(DateTime.now()),
      "telephone": telephonee,
      "user": boutique,
      "unm": (int.parse(text7) *
          int.parse('${DateTime.now().minute}') *
          int.parse('${DateTime.now().year}') *
          int.parse('${DateTime.now().day}') *
          int.parse(DateFormat("MM").format(DateTime.now())))
          .toString(),
      "user": text8,
      "taille": text9
    }).then((value) => () {
      setState(() {

      });
    });
  }

  cloud2(text1, text2, text3, text4, text5, text6, text7) async {
    CollectionReference grocerycollextion =
    Firestore.instance.collection("vente");
    await grocerycollextion.add({
      "id": text5,
      "nomproduit": text1,
      "prixg": text2,
      "prixt": text3,
      "priixbini": text4,
      "codebar": text6,
      "date": DateFormat("yyyy-MM-dd").format(DateTime.now()),
      'yearr': '${DateTime.now().year}',
      "mois": DateFormat("yyyy-MM").format(DateTime.now()),
      "telephone": telephonee,
      "user": boutique,
      "unm": (text7).toString()
    }).then((value) => () {
      setState(() {

      });
    });
  }
  Future<Uint8List> _generatePdf(PdfPageFormat format, String title, double prix, String nom, List fiche,var date,vers,crid,name,prenom,num,fb,telephone,log,use,numbon) async {
    final pdf = pw.Document(version: PdfVersion.pdf_1_5, compress: true);


    pdf.addPage(
      pw.Page(

        pageFormat:PdfPageFormat.undefined.copyWith(marginBottom: 0,marginLeft: 0,marginRight: 0,width: 210,marginTop: 0),

        margin: const pw.EdgeInsets.all(0),
        build: (pw.Context context) {
          var customIcon=Icons.facebook;
          return pw.Column(

            children: [
              pw.Container(
                height: 60,
                child:  pw.ClipRRect(
                  child: pw.Image(pw.MemoryImage(
                    File('$log').readAsBytesSync(),
                  )),
                  verticalRadius:20,
                  horizontalRadius: 20,
                ),
              ),

              pw.Text("---$title---", style: const pw.TextStyle(fontSize: 13)),
              pw.Row(
                  children: [
                    pw.Container(
                      height:40,
                      width: 40,
                      child:pw.BarcodeWidget(
                        color: PdfColor.fromHex("#000000"),
                        barcode: pw.Barcode.qrCode(),
                        data: "$fb",

                      ),
                    ),
                    pw.Column(
                      children: [
                        pw.Row(
                            children: [
                              pw.Text("  telephone:  "),
                              pw.Text("$telephone")
                            ]
                        ),
                        pw.Row(
                            children: [
                              pw.Text(" boutique:  "),
                              pw.Text(title)
                            ]
                        ),
                        pw.Row(
                            children: [
                              pw.Text(" Vendeur:  "),
                              pw.Text("$use")
                            ]
                        )
                      ],
                    )
                  ]
              ),





              pw.SizedBox(height: 5),
              pw.Text("--votre achats--", style: const pw.TextStyle(fontSize: 11)),
              pw.SizedBox(height: 5),
              pw.Center(
                  child: pw.Row(
                      children: [
                        pw.Expanded(

                            child:   pw.Center(
                                child: pw.Text(" Le Nom Produit:" , style: const pw.TextStyle(fontSize: 11))
                            ),
                            flex: 4
                        ),

                        pw.Expanded(
                            child:  pw.Center(
                                child: pw.Text("Prix: ", style: const pw.TextStyle(fontSize: 11))
                            ),
                            flex: 1
                        ),
                        pw.Expanded(
                          flex: 1,
                          child:  pw.Center(
                              child: pw.Text("QT: ", style: const pw.TextStyle(fontSize: 11))
                          ),
                        ),
                        pw.Expanded(
                          flex: 1,
                          child: pw.Center(
                            child:  pw.Text("Total: ", style: const pw.TextStyle(fontSize: 11)),
                          ),
                        )
                      ]
                  )
              ),
              pw.Divider(),

              pw.Center(
                  child: pw.Container(
                      margin: const pw.EdgeInsets.all(0),



                      // Change as per your requirement


                      child: pw.Center(
                          child: pw.ListView.builder(
                              itemCount: fiche.length,
                              itemBuilder: (context, i) {
                                var r=1;
                                return pw.Container(

                                    child: pw.Row(children: [



                                      pw.Expanded(
                                          child: pw.Center(child:  pw.Text("${(fiche[i]['nomproduit'])}",style: const pw.TextStyle(fontSize: 9))),
                                          flex: 4
                                      ) ,

                                      pw.Expanded(

                                          child:   pw.Center(child: pw.Text("${fiche[i]['prixt']} ",style: const pw.TextStyle(fontSize: 9))),
                                          flex: 1
                                      ),
                                      pw.Expanded(
                                          child:  pw.Center(child:  pw.Text("${fiche[i]['qt']} ",style: const pw.TextStyle(fontSize: 9))),
                                          flex: 1
                                      ),
                                      pw.Expanded(

                                          child:  pw.Center(child:  pw.Text("${int.parse((fiche[i]['prixt']))*int.parse(fiche[i]['qt'])} ",style: const pw.TextStyle(fontSize: 9))),
                                          flex: 1
                                      )



                                    ]));
                              })
                      ))),
              pw.SizedBox(height: 5),
              pw.Divider(),
              pw.Text("**total:$prix DA**", style: const pw.TextStyle(fontSize: 12)),
              pw.SizedBox(height: 1),
              pw.Text("**Crédit:$crid DA**", style: const pw.TextStyle(fontSize: 12)),
              pw.SizedBox(height: 1),
              pw.Text("**verrsement:$vers DA**", style: const pw.TextStyle(fontSize: 12)),
              pw.SizedBox(height: 1),
              pw.Text( "date:${DateTime.now().year}-${DateTime.now().month}-${DateTime.now().day}( ${DateTime.now().hour}:${DateTime.now().minute})"),
              pw.Text(
                  "----------------------",
                  style: const pw.TextStyle(fontSize: 20)),


              pw.SizedBox(height: 1),
              pw.SizedBox(height: 5),
              pw.Row(
                  children: [
                    pw.SizedBox(width: 1),

                    pw.Column(
                        children: [
                          pw.Text('Echange et retour valable 24h avec facture', style: const pw.TextStyle(fontSize: 10)),
                          pw.Text("Nom et prenom: $name ", style: const pw.TextStyle(fontSize: 11)),pw.SizedBox(width: 10),
                          pw.SizedBox(height: 8),
                          pw.Container(
                              padding: const pw.EdgeInsets.only(left: 10),
                              child:  pw.BarcodeWidget(
                                padding: const pw.EdgeInsets.all(0),
                                barcode: Barcode.code128(
                                ),
                                data: "${numbon}",
                                width: 90,
                                height: 35,
                              )
                          ),
                          pw.Container(
                            padding: const pw.EdgeInsets.only(left: 10),
                            child:  pw.Text(" SDB_INFO ", style: const pw.TextStyle(fontSize: 13)),
                          )

                        ]
                    )

                  ]
              ),






              pw.SizedBox(height: 5),
              pw.Text(
                  "----------------------",
                  style: const pw.TextStyle(fontSize: 20)),

            ],
          );
        },
      ),
    );

    return pdf.save();
  }
  Future<Uint8List> _generatePdf1(PdfPageFormat format, String title, double prix, String nom, List fiche,var date,vers,crid,name,prenom,num,fb,telephone,log,use,numbon) async {
    final pdf = pw.Document(version: PdfVersion.pdf_1_5, compress: true);


    pdf.addPage(
      pw.Page(

        pageFormat:PdfPageFormat.undefined.copyWith(marginBottom: 0,marginLeft: 0,marginRight: 0,width: 210,marginTop: 0),

        margin: const pw.EdgeInsets.all(0),
        build: (pw.Context context) {
          var customIcon=Icons.facebook;
          return pw.Column(

            children: [
              pw.Container(
                height: 60,
                child:  pw.ClipRRect(
                  child: pw.Image(pw.MemoryImage(
                    File('$log').readAsBytesSync(),
                  )),
                  verticalRadius:20,
                  horizontalRadius: 20,
                ),
              ),

              pw.Text("---$title---", style: const pw.TextStyle(fontSize: 13)),
              pw.Row(
                  children: [
                    pw.Container(
                      height:40,
                      width: 40,
                      child:pw.BarcodeWidget(
                        color: PdfColor.fromHex("#000000"),
                        barcode: pw.Barcode.qrCode(),
                        data: "$fb",

                      ),
                    ),
                    pw.Column(
                      children: [
                        pw.Row(
                            children: [
                              pw.Text("  telephone:  "),
                              pw.Text("$telephone")
                            ]
                        ),
                        pw.Row(
                            children: [
                              pw.Text(" boutique:  "),
                              pw.Text(title)
                            ]
                        ),
                        pw.Row(
                            children: [
                              pw.Text(" Vendeur:  "),
                              pw.Text("$use")
                            ]
                        )
                      ],
                    )
                  ]
              ),





              pw.SizedBox(height: 5),
              pw.Text("--votre achats--", style: const pw.TextStyle(fontSize: 13)),
              pw.SizedBox(height: 5),
              pw.Center(
                  child: pw.Row(
                      children: [
                        pw.Expanded(

                            child:  pw.Center(child:  pw.Text("Produit:" , style: const pw.TextStyle(fontSize: 11))),
                            flex: 2
                        ),
                        pw.Expanded(

                            child:  pw.Center(child:  pw.Text("T:" , style: const pw.TextStyle(fontSize: 11))),
                            flex: 2
                        ),

                        pw.Expanded(
                            child: pw.Center( child: pw.Text("PU: ", style: const pw.TextStyle(fontSize: 11))),
                            flex: 2
                        ),
                        pw.Expanded(
                          flex: 1,
                          child: pw.Center( child: pw.Text("QT: ", style: const pw.TextStyle(fontSize: 11))),
                        ),
                        pw.Expanded(
                          flex: 2,
                          child: pw.Center(child:  pw.Text("To: ", style: const pw.TextStyle(fontSize: 11))),
                        )
                      ]
                  )
              ),
              pw.Divider(),

              pw.Center(
                  child: pw.Container(
                      margin: const pw.EdgeInsets.all(0),



                      // Change as per your requirement


                      child: pw.Center(
                          child: pw.ListView.builder(
                              itemCount: fiche.length,
                              itemBuilder: (context, i) {
                                var r=1;
                                return pw.Container(

                                    child: pw.Row(children: [



                                      pw.Expanded(
                                          child: pw.Center(child:  pw.Text("${(fiche[i]['nomproduit'])}",style: const pw.TextStyle(fontSize: 9))),
                                          flex: 2
                                      ) ,
                                      pw.Expanded(
                                          child: pw.Center(child:  pw.Text("${(fiche[i]['taille'])}",style: const pw.TextStyle(fontSize: 9))),
                                          flex: 2
                                      ) ,

                                      pw.Expanded(

                                          child:   pw.Center(child: pw.Text("${fiche[i]['prixt']} ",style: const pw.TextStyle(fontSize: 9))),
                                          flex: 2
                                      ),
                                      pw.Expanded(
                                          child:  pw.Center(child:  pw.Text("${fiche[i]['qt']} ",style: const pw.TextStyle(fontSize: 9)),),
                                          flex: 1
                                      ),
                                      pw.Expanded(

                                          child:  pw.Center(child:  pw.Text("${int.parse((fiche[i]['prixt']))*int.parse(fiche[i]['qt'])} ",style: const pw.TextStyle(fontSize: 9))),
                                          flex: 2
                                      )



                                    ]));
                              })
                      ))),
              pw.SizedBox(height: 5),
              pw.Divider(),
              pw.Text("**total:$prix DA**", style: const pw.TextStyle(fontSize: 12)),
              pw.SizedBox(height: 1),
              pw.Text("**crédit:$crid DA**", style: const pw.TextStyle(fontSize: 12)),
              pw.SizedBox(height: 1),
              pw.Text("**verrsement:$vers DA**", style: const pw.TextStyle(fontSize: 12)),
              pw.SizedBox(height: 1),
              pw.Text( "date:${DateTime.now().year}-${DateTime.now().month}-${DateTime.now().day}( ${DateTime.now().hour}:${DateTime.now().minute})"),
              pw.Text(
                  "----------------------",
                  style: const pw.TextStyle(fontSize: 20)),


              pw.SizedBox(height: 1),


              pw.Row(
                  children: [
                    pw.SizedBox(width: 1),

                    pw.Column(
                        children: [
                          pw.Text('Echange et retour valable 24h avec facture', style: const pw.TextStyle(fontSize: 10)),
                          pw.Text("Nom et prenom: $name ", style: const pw.TextStyle(fontSize: 11)),pw.SizedBox(width: 10),
                          pw.SizedBox(height: 8),
                          pw.Container(
                              padding: const pw.EdgeInsets.only(left: 10),
                              child:  pw.BarcodeWidget(
                                padding: const pw.EdgeInsets.all(0),
                                barcode: Barcode.code128(
                                ),
                                data: "${numbon}",
                                width: 90,
                                height: 35,
                              )
                          ),
                          pw.Container(
                            padding: const pw.EdgeInsets.only(left: 10),
                            child:  pw.Text(" SDB_INFO ", style: const pw.TextStyle(fontSize: 13)),
                          )

                        ]
                    )

                  ]
              ),






              pw.SizedBox(height: 5),
              pw.Text(
                  "----------------------",
                  style: const pw.TextStyle(fontSize: 20)),

            ],
          );
        },
      ),
    );

    return pdf.save();
  }
  Future<Uint8List> _generatePdf2(PdfPageFormat format, String title, double prix, String nom, List fiche,var date,vers,crid,name,prenom,num,fb,telephone,log,use,numbon) async {
    final pdf = pw.Document(version: PdfVersion.pdf_1_5, compress: true);


    pdf.addPage(
      pw.Page(

        pageFormat:PdfPageFormat.a4,

        margin: const pw.EdgeInsets.all(0),
        build: (pw.Context context) {
          var customIcon=Icons.facebook;
          return pw.Column(

            children: [
              pw.Container(
                height: 60,
                child:  pw.ClipRRect(
                  child: pw.Image(pw.MemoryImage(
                    File('$log').readAsBytesSync(),
                  )),
                  verticalRadius:20,
                  horizontalRadius: 20,
                ),
              ),

              pw.Text("---$title---", style: const pw.TextStyle(fontSize: 13)),
              pw.Row(
                  children: [
                    pw.Container(
                      height:60,
                      width: 60,
                      child:pw.BarcodeWidget(
                        color: PdfColor.fromHex("#000000"),
                        barcode: pw.Barcode.qrCode(),
                        data: "$fb",

                      ),
                    ),
                    pw.Column(
                      children: [
                        pw.Row(
                            children: [
                              pw.Text("  telephone:  "),
                              pw.Text("$telephone")
                            ]
                        ),
                        pw.Row(
                            children: [
                              pw.Text(" boutique:  "),
                              pw.Text(title)
                            ]
                        ),
                        pw.Row(
                            children: [
                              pw.Text(" Vendeur:  "),
                              pw.Text("$use")
                            ]
                        ),
                        pw.Text( "Date:${DateTime.now().year}/${DateTime.now().month}/${DateTime.now().day}"),
                      ],
                    )
                  ]
              ),





              pw.SizedBox(height: 5),
              pw.Text("--Bon achats--", style: const pw.TextStyle(fontSize: 13)),
              pw.SizedBox(height: 5),
              pw.Center(
                  child: pw.Row(
                      children: [
                        pw.Expanded(

                            child:  pw.Center(child:  pw.Text("Produit:" , style: const pw.TextStyle(fontSize: 14 ))),
                            flex: 2
                        ),
                        pw.Expanded(

                            child:  pw.Center(child:  pw.Text("Taille:" , style: const pw.TextStyle(fontSize: 14))),
                            flex: 2
                        ),

                        pw.Expanded(
                            child: pw.Center( child: pw.Text("Prix unitaire: ", style: const pw.TextStyle(fontSize: 14))),
                            flex: 2
                        ),
                        pw.Expanded(
                          flex: 1,
                          child: pw.Center( child: pw.Text("Quantite: ", style: const pw.TextStyle(fontSize: 14))),
                        ),
                        pw.Expanded(
                          flex: 2,
                          child: pw.Center(child:  pw.Text("Total: ", style: const pw.TextStyle(fontSize: 14))),
                        )
                      ]
                  )
              ),
              pw.Divider(),

              pw.Center(
                  child: pw.Container(
                      margin: const pw.EdgeInsets.all(0),



                      // Change as per your requirement


                      child: pw.Center(
                          child: pw.ListView.builder(
                              itemCount: fiche.length,
                              itemBuilder: (context, i) {
                                var r=1;
                                return pw.Container(

                                    child: pw.Row(children: [



                                      pw.Expanded(
                                          child: pw.Center(child:  pw.Text("${(fiche[i]['nomproduit'])}",style: const pw.TextStyle(fontSize: 12))),
                                          flex: 2
                                      ) ,


                                      pw.Expanded(

                                          child:   pw.Center(child: pw.Text("${fiche[i]['prixt']} ",style: const pw.TextStyle(fontSize: 12))),
                                          flex: 2
                                      ),
                                      pw.Expanded(
                                          child:  pw.Center(child:  pw.Text("${fiche[i]['qt']} ",style: const pw.TextStyle(fontSize: 12)),),
                                          flex: 1
                                      ),
                                      pw.Expanded(

                                          child:  pw.Center(child:  pw.Text("${int.parse((fiche[i]['prixt']))*int.parse(fiche[i]['qt'])} ",style: const pw.TextStyle(fontSize: 12))),
                                          flex: 2
                                      )



                                    ]));
                              })
                      ))),
              pw.SizedBox(height: 5),
              pw.Divider(),
              pw.Row(
                  children: [
                    pw.SizedBox(width: 70),
                    pw.Text("Total:$prix DA", style: const pw.TextStyle(fontSize: 15)),
                    pw.SizedBox(width: 70),
                    pw.Text("Crédit:$crid DA", style: const pw.TextStyle(fontSize: 15)),
                    pw.SizedBox(width: 70),
                    pw.Text("Verrsement:$vers DA", style: const pw.TextStyle(fontSize: 15)),


                  ]
              ),
              pw.Divider(),

              pw.Text(
                  "----------------------",
                  style: const pw.TextStyle(fontSize: 20)),


              pw.SizedBox(height: 1),


              pw.Row(
                  children: [
                    pw.SizedBox(width: 200),

                    pw.Center(
                        child:  pw.Column(
                            children: [
                              pw.Text('Echange et retour valable 24h avec facture', style: const pw.TextStyle(fontSize: 10)),
                              pw.Text("Nom et prenom: $name ", style: const pw.TextStyle(fontSize: 11)),pw.SizedBox(width: 10),
                              pw.SizedBox(height: 8),
                              pw.Container(
                                  padding: const pw.EdgeInsets.only(left: 10),
                                  child:  pw.BarcodeWidget(
                                    padding: const pw.EdgeInsets.all(0),
                                    barcode: Barcode.code128(
                                    ),
                                    data: "${numbon}",
                                    width: 90,
                                    height: 35,
                                  )
                              ),
                              pw.Container(
                                padding: const pw.EdgeInsets.only(left: 10),
                                child:  pw.Text(" SDB_INFO ", style: const pw.TextStyle(fontSize: 13)),
                              )

                            ]
                        )
                    )

                  ]
              ),






              pw.SizedBox(height: 5),
              pw.Text(
                  "----------------------",
                  style: const pw.TextStyle(fontSize: 20)),

            ],
          );
        },
      ),
    );

    return pdf.save();
  }
  Future<Uint8List> _generatePdf3(PdfPageFormat format, String title, double prix, String nom, List fiche,var date,vers,crid,name,prenom,num,fb,telephone,log,use,numbon) async {
    final pdf = pw.Document(version: PdfVersion.pdf_1_5, compress: true);


    pdf.addPage(
      pw.Page(

        pageFormat:PdfPageFormat.a4,

        margin: const pw.EdgeInsets.all(0),
        build: (pw.Context context) {
          var customIcon=Icons.facebook;
          return pw.Column(

            children: [
              pw.Container(
                height: 60,
                child:  pw.ClipRRect(
                  child: pw.Image(pw.MemoryImage(
                    File('$log').readAsBytesSync(),
                  )),
                  verticalRadius:20,
                  horizontalRadius: 20,
                ),
              ),

              pw.Text("---$title---", style: const pw.TextStyle(fontSize: 13)),
              pw.Row(
                  children: [
                    pw.Container(
                      height:60,
                      width: 60,
                      child:pw.BarcodeWidget(
                        color: PdfColor.fromHex("#000000"),
                        barcode: pw.Barcode.qrCode(),
                        data: "$fb",

                      ),
                    ),
                    pw.Column(
                      children: [
                        pw.Row(
                            children: [
                              pw.Text("  telephone:  "),
                              pw.Text("$telephone")
                            ]
                        ),
                        pw.Row(
                            children: [
                              pw.Text(" boutique:  "),
                              pw.Text(title)
                            ]
                        ),
                        pw.Row(
                            children: [
                              pw.Text(" Vendeur:  "),
                              pw.Text("$use")
                            ]
                        ),
                        pw.Text( "Date:${DateTime.now().year}/${DateTime.now().month}/${DateTime.now().day}"),
                      ],
                    )
                  ]
              ),





              pw.SizedBox(height: 5),
              pw.Text("--Bon achats--", style: const pw.TextStyle(fontSize: 13)),
              pw.SizedBox(height: 5),
              pw.Center(
                  child: pw.Row(
                      children: [
                        pw.Expanded(

                            child:  pw.Center(child:  pw.Text("Produit:" , style: const pw.TextStyle(fontSize: 14 ))),
                            flex: 2
                        ),
                        pw.Expanded(

                            child:  pw.Center(child:  pw.Text("Taille:" , style: const pw.TextStyle(fontSize: 14))),
                            flex: 2
                        ),

                        pw.Expanded(
                            child: pw.Center( child: pw.Text("Prix unitaire: ", style: const pw.TextStyle(fontSize: 14))),
                            flex: 2
                        ),
                        pw.Expanded(
                          flex: 1,
                          child: pw.Center( child: pw.Text("Quantite: ", style: const pw.TextStyle(fontSize: 14))),
                        ),
                        pw.Expanded(
                          flex: 2,
                          child: pw.Center(child:  pw.Text("Total: ", style: const pw.TextStyle(fontSize: 14))),
                        )
                      ]
                  )
              ),
              pw.Divider(),

              pw.Center(
                  child: pw.Container(
                      margin: const pw.EdgeInsets.all(0),



                      // Change as per your requirement


                      child: pw.Center(
                          child: pw.ListView.builder(
                              itemCount: fiche.length,
                              itemBuilder: (context, i) {
                                var r=1;
                                return pw.Container(

                                    child: pw.Row(children: [



                                      pw.Expanded(
                                          child: pw.Center(child:  pw.Text("${(fiche[i]['nomproduit'])}",style: const pw.TextStyle(fontSize: 12))),
                                          flex: 2
                                      ) ,
                                      pw.Expanded(
                                          child: pw.Center(child:  pw.Text("${(fiche[i]['taille'])}",style: const pw.TextStyle(fontSize: 12))),
                                          flex: 2
                                      ) ,

                                      pw.Expanded(

                                          child:   pw.Center(child: pw.Text("${fiche[i]['prixt']} ",style: const pw.TextStyle(fontSize: 12))),
                                          flex: 2
                                      ),
                                      pw.Expanded(
                                          child:  pw.Center(child:  pw.Text("${fiche[i]['qt']} ",style: const pw.TextStyle(fontSize: 12)),),
                                          flex: 1
                                      ),
                                      pw.Expanded(

                                          child:  pw.Center(child:  pw.Text("${int.parse((fiche[i]['prixt']))*int.parse(fiche[i]['qt'])} ",style: const pw.TextStyle(fontSize: 12))),
                                          flex: 2
                                      )



                                    ]));
                              })
                      ))),
              pw.SizedBox(height: 5),
              pw.Divider(),
              pw.Row(
                  children: [
                    pw.SizedBox(width: 70),
                    pw.Text("Total:$prix DA", style: const pw.TextStyle(fontSize: 15)),
                    pw.SizedBox(width: 70),
                    pw.Text("Crédit:$crid DA", style: const pw.TextStyle(fontSize: 15)),
                    pw.SizedBox(width: 70),
                    pw.Text("Verrsement:$vers DA", style: const pw.TextStyle(fontSize: 15)),


                  ]
              ),
              pw.Divider(),

              pw.Text(
                  "----------------------",
                  style: const pw.TextStyle(fontSize: 20)),


              pw.SizedBox(height: 1),


              pw.Row(
                  children: [
                    pw.SizedBox(width: 200),

                    pw.Center(
                        child:  pw.Column(
                            children: [
                              pw.Text('Echange et retour valable 24h avec facture', style: const pw.TextStyle(fontSize: 10)),
                              pw.Text("Nom et prenom: $name ", style: const pw.TextStyle(fontSize: 11)),pw.SizedBox(width: 10),
                              pw.SizedBox(height: 8),
                              pw.Container(
                                  padding: const pw.EdgeInsets.only(left: 10),
                                  child:  pw.BarcodeWidget(
                                    padding: const pw.EdgeInsets.all(0),
                                    barcode: Barcode.code128(
                                    ),
                                    data: "${numbon}",
                                    width: 90,
                                    height: 35,
                                  )
                              ),
                              pw.Container(
                                padding: const pw.EdgeInsets.only(left: 10),
                                child:  pw.Text(" SDB_INFO ", style: const pw.TextStyle(fontSize: 13)),
                              )

                            ]
                        )
                    )

                  ]
              ),






              pw.SizedBox(height: 5),
              pw.Text(
                  "----------------------",
                  style: const pw.TextStyle(fontSize: 20)),

            ],
          );
        },
      ),
    );

    return pdf.save();
  }
  Future bon_de_vente_sans_taille()async{
    await  Printing.layoutPdf(onLayout: (format) =>_generatePdf(format, widget.boutique, all, "nom",  nom_de_produit,"${DateTime.now().year}/${DateTime.now().month}/${DateTime.now().day}",(all - crid) == all ? 0.0 : (all - crid), crid, name, prenom, num, fb, telephone, logd, userb,num1 * 99 * 98 * 09 * 07));
  }
  Future bon_de_vente_sans_taille_fact()async{
    await  Printing.layoutPdf(onLayout: (format) =>_generatePdf(format, widget.boutique, somme_fact, "nom",  list_att,"${DateTime.now().year}/${DateTime.now().month}/${DateTime.now().day}",(somme_fact - credit_somme) == somme_fact ? 0.0 : (somme_fact - credit_somme), credit_somme, name, prenom, num, fb, telephone, logd, userb,num_bon));
  }
  Future bon_de_vente_sans_taille1()async{
    await  Printing.layoutPdf(onLayout: (format) =>_generatePdf2(format, widget.boutique, all, "nom",  nom_de_produit,"${DateTime.now().year}/${DateTime.now().month}/${DateTime.now().day}",(all - crid) == all ? 0.0 : (all - crid), crid, name, prenom, num, fb, telephone, logd, userb,num1 * 99 * 98 * 09 * 07));
  }
  Future bon_de_vente_avec_taille()async{
    await  Printing.layoutPdf(onLayout: (format) =>_generatePdf1(format, widget.boutique, all, "nom",  nom_de_produit,"${DateTime.now().year}/${DateTime.now().month}/${DateTime.now().day}",(all - crid) == all ? 0.0 : (all - crid), crid, name, prenom, num, fb, telephone, logd, userb,num1 * 99 * 98 * 09 * 07));
  }
  Future bon_de_vente_avec_taille_fact()async{
    await  Printing.layoutPdf(onLayout: (format) =>_generatePdf1(format, widget.boutique, somme_fact, "nom",  list_att,"${DateTime.now().year}/${DateTime.now().month}/${DateTime.now().day}",(somme_fact - credit_somme) == somme_fact ? 0.0 : (somme_fact - credit_somme), crid, name, prenom, num, fb, telephone, logd, userb,num1 * 99 * 98 * 09 * 07));
  }
  Future bon_de_vente_avec_taille1()async{
    await  Printing.layoutPdf(onLayout: (format) =>_generatePdf3(format, widget.boutique, all, "nom",  nom_de_produit,"${DateTime.now().year}/${DateTime.now().month}/${DateTime.now().day}",(all - crid) == all ? 0.0 : (all - crid), crid, name, prenom, num, fb, telephone, logd, userb,num1 * 99 * 98 * 09 * 07));
  }
  var testbuton= "true";


  @override
  Widget build(BuildContext context) => RawKeyboardListener(
      focusNode: FocusNode(),
      autofocus: false,
      onKey: (event) {
        if (event.isKeyPressed(LogicalKeyboardKey.f1)  ) {
          setState(() {
            getventee();
            testbuton= "false";

            setState(() {
              if (element2.isNotEmpty) {
                setState(() {
                  for (var i = 0; i <= element2.length - 1; i++) {
                    addata(nom_de_produit[i]['nomproduit'], nom_de_produit[i]['prixg'], nom_de_produit[i]['prixt'], nom_de_produit[i]['priixbini'],nom_de_produit[i]['id'], nom_de_produit[i]['codebar'], (i + 1).toString(), userb, typeboytique == "vetement" ? nom_de_produit[i]['taille'] : "NO", (num1 * 99 * 98 * 09 * 07).toString(), nom_de_produit[i]['verssement'],nom_de_produit[i]['cridi'], "0",nom_de_produit[i]['qt'], nom_de_produit[i]['prixg2'], nom_de_produit[i]['prixbini2']);
                    if (testcnx == "oki") {
                      setState(() {
                        cloud(element2[i]['nomproduit'], element2[i]['prixg'], element2[i]['prixt'], element2[i]['priixbini'], element2[i]['id'], element2[i]['codebar'], (i + 1).toString(), userb, typeboytique == "vetement" ? element2[i]['taille'] : "null");});
                      if (listnomenvoi.isNotEmpty) {
                        for (var s = 0; s <= listnomenvoi.length - 1; s++) {
                          cloud(listnomenvoi[i]['nomproduit'], listnomenvoi[i]['prixg'], listnomenvoi[i]['prixt'], listnomenvoi[i]['priixbini'], listnomenvoi[i]['id'], listnomenvoi[i]['codebar'], (i + 1).toString(), userb, typeboytique == "vetement" ? element2[i]['taille'] : "null");
                        }
                      }
                      datavente.clear();
                    }
                    if (testcnx == "notoki") {
                      listnomenvoi.add(element2[i]);
                    }
                    //  print("ssssssssmohcen$listnomenvoi");
                    datavente.clear();

                  }

                });
              } else {
                setState(() {
                  all = 0;
                  sub = 0;
                  element2.clear();
                  nom_de_produit.clear();
                  element.clear();
                  r = 0;
                  qtprod.clear();
                  crid = 0;
                  rest = 0;
                });
                //  print("goddd");
              }
            });


          });
          setState((){
            testbuton= "true";
            element2.clear();
            nom_de_produit.clear();
            element.clear();
            r = 0;
            qtprod.clear();
            all = 0;
            crid = 0;
            // print("test");

            focusNode1.requestFocus();
            focusNode2.requestFocus();
            //print(testbuton);
          });
        }
        if (event.isKeyPressed(LogicalKeyboardKey.f2)) {
          //print("bon recu");

        }
        if (event.isKeyPressed(LogicalKeyboardKey.f3)) {
          // print("seif");

          showDialog(
              context: context,
              builder: (_) => AlertDialog(
                title: const Text("Retour"),
                content: SizedBox(
                  width: MediaQuery.of(context).size.width * 0.25,
                  child: TextFormField(
                      decoration: InputDecoration(
                        hintText:langage2=="Francer"? "enter le code bar de produit":"أدخل الرمز الشريطي للمنتج",
                      ),
                      controller: ventedetale,
                      onChanged: (text) {
                        boucle_rtour:
                        for (var i = 0; i <= ventelist2.length - 1; i++) {
                          if (ventelist2[i]["codebar"] == text) {
                            try {
                              if (ventelist2[i]["codebar"] == text &&
                                  double.parse(ventelist2[i]['retour']) <=
                                      0) {
                                setState(() {
                                  addata("${ventelist2[i]['nomproduit']}(R)", (ventelist2[i]['prixg']), ventelist2[i]['prixt'], ventelist2[i]['prixbene'], ventelist2[i]['id'], ventelist2[i]['codebar'], (i + 1).toString(), userb, typeboytique == "vetement" ? ventelist2[i]['taille'] : "null", ventelist2[i]['codebar'], ventelist2[i]['verssement'], ventelist2[i]['cridi'], ventelist2[i]['prixt'],ventelist2[i]['qt'], nom_de_produit[i]['prixg2'], nom_de_produit[i]['prixbini2'])
                                      .then((value) {
                                    cri2((ventelist2[i]["idd"]).toString())
                                        .then((value) {
                                      ventedetale.clear();

                                      Navigator.of(context).pop();
                                    });
                                  });
                                });
                                break boucle_rtour;
                              }
                            } on Exception catch (e) {
                            }

                            //;

                          }
                        }
                      }),
                ),
              ));
          focusNode1.requestFocus();
        }
        if (event.isKeyPressed(LogicalKeyboardKey.f4)) {
          //print("bouragbi");
          setState(() {
            showDialog(
                context: context,
                builder: (_) => AlertDialog(
                  content: SizedBox(
                    width: MediaQuery.of(context).size.width * 0.25,
                    child: SingleChildScrollView(
                      child: Form(
                        child: Column(
                          children: [
                            SizedBox(
                              width:
                              MediaQuery.of(context).size.width * 0.02,
                            ),
                            SizedBox(
                              width:
                              MediaQuery.of(context).size.width * 0.2,
                              child: TextFormField(
                                textInputAction: TextInputAction.next,
                                validator: (text) {
                                  if (text == null || text.isEmpty) {
                                    return langage2=="Francer"?'Text est vide':"النص فارغ";
                                  }
                                  return null;
                                },
                                onTap: () {
                                  setState(() {});
                                },
                                onChanged: (text) {
                                  // print(text);
                                  setState(() {
                                    for (int i = 0;
                                    i <= Clinet.length - 1;
                                    i++) {
                                      if (text ==
                                          Clinet[i]["numtelephone"]) {
                                        nom = Clinet[i]["nom"];
                                        telephone =
                                        Clinet[i]["numtelephone"];
                                        Navigator.of(context).pop();
                                        setState(() {
                                          if (element2.isNotEmpty) {
                                            setState(() {
                                              for (var i = 0;
                                              i <= element2.length - 1;
                                              i++) {
                                                addataclient(
                                                    element2[i]
                                                    ['nomproduit'],
                                                    element2[i]
                                                    ['prixg'],
                                                    element2[i]
                                                    ['prixt'],
                                                    element2[i]
                                                    ['priixbini'],
                                                    element2[i]['id'],
                                                    element2[i]
                                                    ['codebar'],
                                                    nom,
                                                    telephone)
                                                    .then((value) => {
                                                  datavente.clear(),
                                                });
                                                if (qtprod.contains(
                                                    element2[i]) ==
                                                    false) {
                                                  qtprod.add(element2[i]);

                                                  for (var x = 0;
                                                  x <=
                                                      qtprod.length - 1;
                                                  x++) {
                                                    r = 0;
                                                    for (var z = 0;
                                                    z <=
                                                        element2.length -
                                                            1;
                                                    z++) {
                                                      if (qtprod[x] ==
                                                          element2[z]) {
                                                        r = r + 1;
                                                      }
                                                    }
                                                    qtprod[x]["qt"] =
                                                        r.toString();
                                                  }
                                                  //print("ssssssqt$r");
                                                }
                                              }
                                            });
                                          } else {
                                            setState(() {
                                              all = 0;
                                              sub = 0;
                                              element2.clear();
                                              element.clear();
                                              crid = 0;
                                              rest = 0;
                                              r = 0;
                                              qtprod.clear();
                                            });
                                            //  print("goddd");
                                          }
                                        });
                                        showDialog(
                                            context: context,
                                            builder: (_) => AlertDialog(
                                              content: typeboytique ==
                                                  "vetement"
                                                  ? codebou(widget.boutique, all, qtprod, (all - crid) == all ? 0.0 : (all - crid), crid, nom, prenom, telephone, num1 * 99 * 98 * 09 * 07)
                                                  : code(widget.boutique, all, qtprod, (all - crid) == all ? 0.0 : (all - crid), crid, nom, prenom, telephone, num1 * 99 * 98 * 09 * 07),
                                              actions: [
                                                CupertinoButton(
                                                    color: Colors.amber,
                                                    onPressed: () {
                                                      setState(() {
                                                        element2
                                                            .clear();
                                                        element.clear();
                                                        all = 0;
                                                        crid = 0;
                                                        r = 0;
                                                        qtprod.clear();
                                                        Navigator.of(
                                                            context)
                                                            .pop();
                                                      });
                                                    },
                                                    child:
                                                    Text(langage2=="Francer"?"vente":"بيع"))
                                              ],
                                            ));
                                      }
                                    }
                                  });
                                },
                                controller: text001,
                                decoration: InputDecoration(
                                  focusColor: Colors.red,
                                  fillColor: Colors.red,
                                  icon: const Icon(
                                    Icons.phone,
                                  ),
                                  border: const OutlineInputBorder(
                                    borderRadius: BorderRadius.all(
                                      Radius.circular(7),
                                    ),
                                  ),
                                  hoverColor: Colors.red,
                                  hintText: langage2=="Francer"?"telephone":"هاتف",
                                  helperText: langage2=="Francer"?"telephone":"هاتف",
                                  labelText: langage2=="Francer"?"telephone":"هاتف",
                                ),
                                // Only numbers can be entered
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ));
          });
        }
        if (event.isKeyPressed(LogicalKeyboardKey.f5)  ) {
          // print("seif");
          // print(testbuton);
          setState(() {
            // getventee();
            testbuton= "false";

            setState(() {
              if (element2.isNotEmpty) {
                setState(() {
                  for (var i = 0; i <= element2.length - 1; i++) {
                    addata(nom_de_produit[i]['nomproduit'], nom_de_produit[i]['prixg'], nom_de_produit[i]['prixt'], nom_de_produit[i]['priixbini'],nom_de_produit[i]['id'], nom_de_produit[i]['codebar'], (i + 1).toString(), userb, typeboytique == "vetement" ? nom_de_produit[i]['taille'] : "null", (num1 * 99 * 98 * 09 * 07).toString(), nom_de_produit[i]['verssement'],nom_de_produit[i]['cridi'], "0",nom_de_produit[i]['qt'], nom_de_produit[i]['prixg2'], nom_de_produit[i]['prixbini2']);
                    if (testcnx == "oki") {
                      setState(() {
                        cloud(element2[i]['nomproduit'], element2[i]['prixg'], element2[i]['prixt'], element2[i]['priixbini'], element2[i]['id'], element2[i]['codebar'], (i + 1).toString(), userb, typeboytique == "vetement" ? element2[i]['taille'] : "null");
                      });
                      if (listnomenvoi.isNotEmpty) {
                        for (var s = 0; s <= listnomenvoi.length - 1; s++) {
                          cloud(listnomenvoi[i]['nomproduit'], listnomenvoi[i]['prixg'], listnomenvoi[i]['prixt'], listnomenvoi[i]['priixbini'], listnomenvoi[i]['id'], listnomenvoi[i]['codebar'], (i + 1).toString(), userb, typeboytique == "vetement" ? element2[i]['taille'] : "null");
                        }
                      }
                      datavente.clear();
                    }
                    if (testcnx == "notoki") {
                      listnomenvoi.add(element2[i]);
                    }
                    datavente.clear();
                  }
                });
              } else {
                setState(() {
                  all = 0;
                  sub = 0;
                  element2.clear();
                  element.clear();
                  r = 0;
                  qtprod.clear();
                  crid = 0;
                  rest = 0;
                  // print(sub);
                  //print(all);
                });
                // print("goddd");
              }
            });
            showDialog(
                context: context,
                builder: (_) => AlertDialog(
                  content: typeboytique == "vetement"
                      ? codebou(
                      widget.boutique,
                      all,
                      element2,
                      (all - crid) == all ? 0.0 : (all - crid),
                      crid,
                      name,
                      prenom,
                      num,
                      num1 * 99 * 98 * 09 * 07)
                      : code(
                      widget.boutique,
                      all,
                      element2,
                      (all - crid) == all ? 0.0 : (all - crid),
                      crid,
                      name,
                      prenom,
                      num,
                      num1 * 99 * 98 * 09 * 07),
                  actions: [
                    CupertinoButton(
                        color: Colors.amber,
                        onPressed: () {
                          setState(() {
                            getventee();

                            element2.clear();
                            nom_de_produit.clear();
                            element.clear();
                            r = 0;
                            qtprod.clear();
                            all = 0;
                            crid = 0;

                            Navigator.of(context).pop();
                            focusNode1.requestFocus();
                            focusNode2.requestFocus();
                          });
                        },
                        child: Text(langage2=="Francer"?"vente":"بيع"))
                  ],
                ));

          });
          setState((){
            testbuton= "true";
            // print(testbuton);
          });
        }
        if (event.isKeyPressed(LogicalKeyboardKey.controlRight)  ) {
          setState(() {
            focusNode1.requestFocus();
            getventee();
            if (element2.isNotEmpty) {
              setState(() {
                for (var i = 0; i <= element2.length - 1; i++) {
                  addata(nom_de_produit[i]['nomproduit'], nom_de_produit[i]['prixg'], nom_de_produit[i]['prixt'], nom_de_produit[i]['priixbini'], nom_de_produit[i]['id'], nom_de_produit[i]['codebar'], (i + 1).toString(), userb, typeboytique == "vetement" ? nom_de_produit[i]['taille'] : "null",
                      (num1 * 99 * 98 * 9 * 7).toString(), nom_de_produit[i]['verssement'], element2[i]['cridi'], "0",nom_de_produit[i]['qt'], nom_de_produit[i]['prixg2'], nom_de_produit[i]['prixbini2']);
                  if (testcnx == "oki") {
                    setState(() {
                      cloud(nom_de_produit[i]['nomproduit'], nom_de_produit[i]['prixg'], nom_de_produit[i]['prixt'], nom_de_produit[i]['priixbini'], nom_de_produit[i]['id'], nom_de_produit[i]['codebar'], (i + 1).toString(), userb, typeboytique == "vetement" ? element2[i]['taille'] : "null");
                    });
                    if (listnomenvoi.isNotEmpty) {
                      for (var s = 0;
                      s <=
                          listnomenvoi.length - 1;
                      s++) {
                        cloud(
                            listnomenvoi[i]
                            ['nomproduit'],
                            listnomenvoi[i]['prixg'],
                            listnomenvoi[i]['prixt'],
                            listnomenvoi[i]
                            ['priixbini'],
                            listnomenvoi[i]['id'],
                            listnomenvoi[i]
                            ['codebar'],
                            (i + 1).toString(),
                            userb,
                            typeboytique == "vetement"
                                ? element2[i]
                            ['taille']
                                : "null");
                      }
                    }
                    datavente.clear();
                  }
                  if (testcnx == "notoki") {
                    listnomenvoi.add(element2[i]);
                  }

                  datavente.clear();

                }

              });
            } else {
              setState(() {
                all = 0;
                sub = 0;
                element2.clear();
                element.clear();
                r = 0;
                qtprod.clear();
                crid = 0;
                rest = 0;
              });
              //print("goddd");
            }
          });
          /* showDialog(
                                        context: context,
                                        builder: (_) => AlertDialog(
                                              content: typeboytique ==
                                                      "vetement"
                                                  ? codebou(
                                                      widget.boutique,
                                                      all,
                                                      qtprod,
                                                      (all - crid) == all
                                                          ? 0.0
                                                          : (all - crid),
                                                      crid,
                                                      name,
                                                      prenom,
                                                      num,
                                                      num1 * 99 * 98 * 09 * 07)
                                                  : code(
                                                      widget.boutique,
                                                      all,
                                                      qtprod,
                                                      (all - crid) == all
                                                          ? 0.0
                                                          : (all - crid),
                                                      crid,
                                                      name,
                                                      prenom,
                                                      num,
                                                      num1 * 99 * 98 * 09 * 07),
                                              actions: [
                                                CupertinoButton(
                                                    child: Text("vente"),
                                                    color: Colors.amber,
                                                    onPressed: () {
                                                      setState(() {
                                                        focusNode1
                                                            .requestFocus();
                                                        getventee();
                                                        element2.clear();
                                                        element.clear();
                                                        r = 0;
                                                        qtprod.clear();
                                                        all = 0;
                                                        crid = 0;
                                                        print("test");
                                                        Navigator.of(context)
                                                            .pop();
                                                      });
                                                    })
                                              ],
                                            ));*/
          if(typeboytique == "vetement"){

            bon_de_vente_avec_taille().then((value){
              setState(() {

                getventee();
                testbuton= "true";
                element2.clear();
                element.clear();
                r = 0;
                qtprod.clear();
                all = 0;
                crid = 0;
                // print("test");

                focusNode1.requestFocus();
              });
            });

          }
          if(typeboytique != "vetement"){

            bon_de_vente_sans_taille().then((value){
              setState(() {
                testbuton= "true";
                getventee();
                element2.clear();
                element.clear();
                all = 0;
                crid = 0;
                // print("test");

                focusNode1.requestFocus();
                focusNode2.requestFocus();
              });
            });

          }
        }
        if (event.isKeyPressed(LogicalKeyboardKey.controlLeft)  ) {
          setState(() {
            focusNode1.requestFocus();
            getventee();
            if (element2.isNotEmpty) {
              setState(() {
                for (var i = 0; i <= element2.length - 1; i++) {
                  addata(nom_de_produit[i]['nomproduit'], nom_de_produit[i]['prixg'], nom_de_produit[i]['prixt'], nom_de_produit[i]['priixbini'], nom_de_produit[i]['id'], nom_de_produit[i]['codebar'], (i + 1).toString(), userb, typeboytique == "vetement" ? nom_de_produit[i]['taille'] : "null",
                      (num1 * 99 * 98 * 9 * 7).toString(), nom_de_produit[i]['verssement'], element2[i]['cridi'], "0",nom_de_produit[i]['qt'], nom_de_produit[i]['prixg2'], nom_de_produit[i]['prixbini2']);
                  if (testcnx == "oki") {
                    setState(() {
                      cloud(nom_de_produit[i]['nomproduit'], nom_de_produit[i]['prixg'], nom_de_produit[i]['prixt'], nom_de_produit[i]['priixbini'], nom_de_produit[i]['id'], nom_de_produit[i]['codebar'], (i + 1).toString(), userb, typeboytique == "vetement" ? element2[i]['taille'] : "null");
                    });
                    if (listnomenvoi.isNotEmpty) {
                      for (var s = 0;
                      s <=
                          listnomenvoi.length - 1;
                      s++) {
                        cloud(
                            listnomenvoi[i]
                            ['nomproduit'],
                            listnomenvoi[i]['prixg'],
                            listnomenvoi[i]['prixt'],
                            listnomenvoi[i]
                            ['priixbini'],
                            listnomenvoi[i]['id'],
                            listnomenvoi[i]
                            ['codebar'],
                            (i + 1).toString(),
                            userb,
                            typeboytique == "vetement"
                                ? element2[i]
                            ['taille']
                                : "null");
                      }
                    }
                    datavente.clear();
                  }
                  if (testcnx == "notoki") {
                    listnomenvoi.add(element2[i]);
                  }
                  // print("ssssssssmohcen$listnomenvoi");
                  datavente.clear();

                }

              });
            } else {
              setState(() {
                all = 0;
                sub = 0;
                element2.clear();
                element.clear();
                r = 0;
                qtprod.clear();
                crid = 0;
                rest = 0;
              });
              // print("goddd");
            }
          });
          /* showDialog(
                                        context: context,
                                        builder: (_) => AlertDialog(
                                              content: typeboytique ==
                                                      "vetement"
                                                  ? codebou(
                                                      widget.boutique,
                                                      all,
                                                      qtprod,
                                                      (all - crid) == all
                                                          ? 0.0
                                                          : (all - crid),
                                                      crid,
                                                      name,
                                                      prenom,
                                                      num,
                                                      num1 * 99 * 98 * 09 * 07)
                                                  : code(
                                                      widget.boutique,
                                                      all,
                                                      qtprod,
                                                      (all - crid) == all
                                                          ? 0.0
                                                          : (all - crid),
                                                      crid,
                                                      name,
                                                      prenom,
                                                      num,
                                                      num1 * 99 * 98 * 09 * 07),
                                              actions: [
                                                CupertinoButton(
                                                    child: Text("vente"),
                                                    color: Colors.amber,
                                                    onPressed: () {
                                                      setState(() {
                                                        focusNode1
                                                            .requestFocus();
                                                        getventee();
                                                        element2.clear();
                                                        element.clear();
                                                        r = 0;
                                                        qtprod.clear();
                                                        all = 0;
                                                        crid = 0;
                                                        print("test");
                                                        Navigator.of(context)
                                                            .pop();
                                                      });
                                                    })
                                              ],
                                            ));*/

        }

      },
      
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Color.fromRGBO(reed, greeen, bluee, alphaa),
        


          actions: [
            IconButton(
              icon: const Icon(Icons.logout),
              onPressed: () {
                setState(() {
                  testbuton="true";
                  focusNode1.requestFocus();
                });
                Navigator.push(
                    context, MaterialPageRoute(builder: (context) => const enter2()));
              },
            ),
            Container(
                child: IconButton(
                  onPressed: () {
                    testbuton="true";
                    focusNode1.requestFocus();
                    showDialog(
                        context: context,
                        builder: (_) => AlertDialog(
                          content: SizedBox(
                            height: MediaQuery.of(context).size.height * 0.1,
                            child: TextFormField(
                                decoration: InputDecoration(
                                  hintText:langage2=="Francer"? "enter le code bar de bon":"أدخل الرمز الشريطي للقسيمة الشراء",
                                ),
                                controller: ventedetale,
                                onChanged: (text) {
                                  ventetest = 0;
                                  recupiration.clear();
                                  all2 = 0.0;
                                  cridi2 = 0.0;
                                  qtprod2.clear();

                                  recupe(text).then((value) {

                                    recupecridi(text).then((value) {


                                      if (all2 > 0) {
                                        Navigator.of(context).pop();
                                        showDialog(
                                            context: context,
                                            builder: (_) => AlertDialog(
                                              content: SizedBox(
                                                  width: MediaQuery.of(context).size.width*0.15,
                                                  child: typeboytique ==
                                                      "vetement"
                                                      ? codebou(
                                                      widget
                                                          .boutique,
                                                      all2,
                                                      recupiration,
                                                      (all2 - cridi2) ==
                                                          all2
                                                          ? 0.0
                                                          : (all2 -
                                                          cridi2),
                                                      cridi2,
                                                      name2,
                                                      prenom,
                                                      num,
                                                      int.parse(
                                                          text))
                                                      : code(
                                                      widget
                                                          .boutique,
                                                      all2,
                                                      recupiration,
                                                      (all2 - cridi2) ==
                                                          all2
                                                          ? 0.0
                                                          : (all2 - cridi2),
                                                      cridi2,
                                                      name,
                                                      prenom,
                                                      num,
                                                      int.parse(
                                                          text))),



                                              actions: [
                                                CupertinoButton(
                                                    color: Colors.red,
                                                    onPressed: () {
                                                      setState(() {
                                                        ventetest = 0;
                                                        recupiration
                                                            .clear();
                                                        all2 = 0.0;
                                                        cridi2 = 0.0;
                                                        qtprod2.clear();
                                                        ventelist2
                                                            .clear();
                                                        gedata2();
                                                        ventedetale
                                                            .clear();
                                                        focusNode1
                                                            .requestFocus();
                                                        focusNode2
                                                            .requestFocus();
                                                        Navigator.of(
                                                            context)
                                                            .pop();
                                                      });
                                                    },
                                                    child: const Text("ok"))
                                              ],
                                            ));
                                      }
                                    });

                                  });
                                }),
                          ),
                        ));
                  },
                  icon: const Icon(CupertinoIcons.barcode_viewfinder),
                  tooltip: langage2=="Francer"?"Recupiration des bons":"تحصيل القسائم الشراء",
                )),
            Container(
                child: badges.Badge(
                  badgeContent: StreamBuilder(
                    stream: Stream.fromFuture(Future(() {
                      return ress;
                    })),
                    builder: (context, snapshot) {
                      if (!snapshot.hasData) {
                        return const CircularProgressIndicator();
                      }
                      return Center(
                          child: Row(
                            children: [
                              Text("${reste.length}"),
                            ],
                          ));
                    },
                  ),
                  position: badges.BadgePosition.topStart(top: 7, start: 0),
                  badgeColor: Colors.red,
                  child: IconButton(
                    onPressed: () {
                      testbuton="true";
                      focusNode1.requestFocus();
                      Navigator.push(context,
                          MaterialPageRoute(builder: (context) => const notifc()));
                    },
                    icon: const Icon(
                      Icons.notifications,
                      color: Colors.white,
                    ),
                    tooltip: langage2=="Francer"?"Remarque":"تعليق",
                  ),
                )),
            Container(
                child: IconButton(
                  onPressed: () {
                    testbuton="true";
                    focusNode1.requestFocus();
                    showDialog(
                        context: context,
                        builder: (_) => SizedBox(
                          height: MediaQuery.of(context).size.height * 0.002,
                          child: AlertDialog(
                            title: Container(
                              margin: const EdgeInsetsDirectional.all(0),
                              padding: const EdgeInsetsDirectional.all(0),
                              color:
                              Color.fromRGBO(reed, greeen, bluee, alphaa),
                              child: Text(langage2=="Francer"?"Ajouter Client":"أضف الزبون",
                                style: const TextStyle(
                                  color: Colors.white,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ),
                            content: SizedBox(
                              height: MediaQuery.of(context).size.height * 0.38,
                              child: Column(
                                children: [
                                  Form(
                                      key: formkey00,
                                      child: Column(
                                        children: [
                                          SizedBox(
                                            height: MediaQuery.of(context)
                                                .size
                                                .height *
                                                0.005,
                                          ),
                                          TextFormField(
                                            controller: text0000,
                                            textInputAction:
                                            TextInputAction.next,
                                            decoration: InputDecoration(
                                              focusColor: Colors.red,
                                              fillColor: Colors.red,
                                              icon: const Icon(
                                                Icons.person,
                                              ),
                                              border: const OutlineInputBorder(
                                                borderRadius: BorderRadius.all(
                                                  Radius.circular(7),
                                                ),
                                              ),
                                              hoverColor: Colors.red,
                                              hintText: langage2=="Farncer"?"le nom et prenom":"الاسم الأول والاسم الأخير",
                                              labelText: langage2=="Farncer"?"le nom et prenom":"الاسم الأول والاسم الأخير",
                                            ),

                                            // Only numbers can be entered
                                            validator: (text) {
                                              if (text == null ||
                                                  text.isEmpty) {
                                                return langage2=="Francer"?'Text est vide':"النص فارغ";
                                              }
                                              return null;
                                            },
                                          ),
                                          SizedBox(
                                            height: MediaQuery.of(context)
                                                .size
                                                .height *
                                                0.04,
                                          ),
                                          TextFormField(
                                            controller: text3300,
                                            decoration: InputDecoration(
                                              focusColor: Colors.red,
                                              fillColor: Colors.red,
                                              icon: const Icon(
                                                Icons.phone,
                                              ),
                                              border: const OutlineInputBorder(
                                                borderRadius: BorderRadius.all(
                                                  Radius.circular(7),
                                                ),
                                              ),
                                              hoverColor: Colors.red,
                                              hintText: langage2=="Francer"?"Telphone":"الهاتف",
                                              helperText: langage2=="Francer"?"Telphone":"الهاتف",
                                              labelText: langage2=="Francer"?"Telphone":"الهاتف",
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
                                                return langage2=="Francer"?'Text est vide':"النص فارغ";
                                              }
                                              return null;
                                            },
                                          ),
                                          SizedBox(
                                            height: MediaQuery.of(context)
                                                .size
                                                .height *
                                                0.01,
                                          ),
                                          CupertinoButton(
                                              color: Color.fromRGBO(
                                                  reed, greeen, bluee, alphaa),
                                              onPressed: () {
                                                setState(() {
                                                  adddataaclient()
                                                      .then((value) {
                                                    focusNode1.requestFocus();
                                                    text0000.clear();
                                                    text3300.clear();
                                                  });
                                                });
                                              },
                                              child: Text(langage2=="Francer"?"ajouter":"إضافة")),
                                        ],
                                      ))
                                ],
                              ),
                            ),
                          ),
                        ));
                  },
                  icon: const Icon(CupertinoIcons.person_add),
                  tooltip: langage2=="Francer"?"Ajouter Cleint":"أضف الزبون",
                )),
            typeboytique == "phone"
                ? Container(
                child: IconButton(
                  onPressed: () {
                    testbuton="true";
                    focusNode1.requestFocus();
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => riparatione("sss")));
                  },
                  icon: const Icon(Icons.handyman),
                  tooltip: langage2=="Francer"?"Ajouter Cleint":"أضف الزبون",
                ))
                : const Text(""),
            if (typeboytique == "Cosmitique")
              badges.Badge(
                badgeContent: StreamBuilder(
                  stream: Stream.fromFuture(Future(() {
                    return reste2.length;
                  })),
                  builder: (context, snapshot) {
                    if (!snapshot.hasData) {
                      return const CircularProgressIndicator();
                    }
                    return Center(
                        child: Row(
                          children: [
                            Text("${reste2.length}"),
                          ],
                        ));
                  },
                ),
                position: badges.BadgePosition.topStart(top: 7, start: 0),
                badgeColor: Colors.red,
                child: IconButton(
                  onPressed: () {
                    focusNode1.requestFocus();
                    Navigator.push(context,
                        MaterialPageRoute(builder: (context) => const notifc1()));
                  },
                  icon: const Icon(
                    Icons.timer,
                    color: Colors.white,
                  ),
                  tooltip: langage2=="Francer"?"Remarque":"تعليق",
                ),
              )
            else
              const Text(""),


          ],
        ),
        body: Container(

          child: SingleChildScrollView(
              child: Stack(
                children: [



                  Container(
                    width: MediaQuery.of(context).size.width * 0.8,

                    child: Form(
                      key: formkey,
                      child: Column(
                        children: [

                          Row(
                            children: [
                              SizedBox(
                                width: MediaQuery.of(context).size.width * 0.02,
                              ),
                              Text(langage2=="Francer"?"Scanner Code Bar :":"امسح الباركود ضوئيًا",
                                style: const TextStyle(fontSize: 22),
                              ),
                              SizedBox(
                                width: MediaQuery.of(context).size.width * 0.24,
                              ),
                              Text(langage2=="Francer"?"La Recherche Manuel :":"بحث يدوي",
                                style: const TextStyle(fontSize: 22),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: MediaQuery.of(context).size.height * 0.005,
                          ),
                          Row(
                            children: [
                              SizedBox(
                                width: MediaQuery.of(context).size.width * 0.02,
                              ),
                              GestureDetector(
                                child: SizedBox(
                                  width: MediaQuery.of(context).size.width * 0.3,
                                  child: Center(
                                    child: TextFormField(
                                      decoration: InputDecoration(
                                        border: const OutlineInputBorder(
                                          borderRadius: BorderRadius.all(
                                            Radius.circular(7),
                                          ),
                                        ),
                                        hintText:langage2=="Francer"? "Entez Code Bar Du Produit":"أدخل الرمز الشريطي للمنتج",
                                        helperText: langage2=="Francer"?"expl :25025115272752 ":"مثال:25025115272752 ",
                                        labelText: langage2=="Francer"? "Entez Code Bar Du Produit":"أدخل الرمز الشريطي للمنتج",
                                        prefixIcon: const Icon(Icons.qr_code_scanner),
                                      ),
                                      focusNode: focusNode1,
                                      textInputAction: TextInputAction.none,
                                      validator: (val) {
                                        if (val!.isEmpty) {
                                          return langage2=="Francer"? "Entez Code Bar Du Produit":"أدخل الرمز الشريطي للمنتج";
                                        } else {
                                          return null;
                                        }
                                      },
                                      onChanged: (text) {
                                        setState((){
                                          testbuton="true";
                                          numbre();
                                        });
                                        focusNode2.requestFocus();
                                        if (formkey.currentState!.validate()) {
                                          //print("sss ikram");
                                          setState(() {
                                            ent = true;

                                            for (int j = 0; j <= test.length - 1; j++) {
                                              // print("je suis test"+(test[j]).toString());

                                              if (test[j]["codebar"] == text) {
                                                for (int s = 0; s <= datavente.length - 1; s++) {
                                                  if (datavente[s]["codebar"] == text && datavente[s]["etat"]=="treu" ) {
                                                    sommestockkk = sommestockkk + 1;
                                                  }
                                                }
                                                if (sommestockkk == (int.parse(test[j]["stock"]) - 1)) {

                                                  showDialog(
                                                      context: context,
                                                      builder: (_) => AlertDialog(
                                                        title: Text(langage2=="Francer"?"Remarque!!":"ملاحظات"),
                                                        content: Text(langage2=="Francer"?"Il reste que une seul peice ":"بقي قطعة واحدة فقط"),
                                                        actions: [
                                                          ElevatedButton(
                                                              onPressed: () {
                                                                Navigator.of(
                                                                    context)
                                                                    .pop();
                                                              },
                                                              child: Text(langage2=="Francer"?"oki":"نعم"))
                                                        ],
                                                      ));
                                                }
                                                //print(sommestockkk);
                                                sommestockkk = 0;
                                                //print("/////////");
                                              }
                                            }



                                            for (var i = 0; i <= test.length - 1; i++) {
                                              if (test[i]["codebar"] == text) {
                                                //print("seif");
                                                if(nom_de_produit.isEmpty){
                                                  test[i]["qt"]="1";
                                                  nom_de_produit.add(test[i]);
                                                  element.add(int.parse(test[i]["prixt"]));

                                                }else{
                                                  for (var z = 0; z <= nom_de_produit.length - 1; z++) {
                                                    if (nom_de_produit[z]["codebar"] == test[i]["codebar"]) {
                                                      //print("je suis no") ;
                                                      //print("test$existe") ;
                                                      existe="no" ;
                                                      showDialog(context: context, builder: (_)=>AlertDialog(
                                                        content: Container(
                                                          child:TextFormField(
                                                            controller:textqt,
                                                            decoration: InputDecoration(
                                                              labelText:langage2=="Francer"? "enter la quantite qui reste":"أدخل الكمية المتبقية",
                                                              hintText:langage2=="Francer"? "enter la quantite qui reste":"أدخل الكمية المتبقية",
                                                            ),
                                                          ),
                                                        ),
                                                        actions: [
                                                          ElevatedButton(onPressed: (){
                                                            nom_de_produit[z]["qt"]=(int.parse(nom_de_produit[z]["qt"])+int.parse(textqt.text)).toString();
                                                            element[z]=element[z]+(int.parse(nom_de_produit[z]["prixt"])*int.parse(textqt.text));
                                                            fin();
                                                            textqt.text;
                                                            focusNode2.requestFocus();
                                                            focusNode1.requestFocus();
                                                            Navigator.of(context).pop();


                                                          }, child:const Text("ok"))

                                                        ],

                                                      ));
                                                    }
                                                  }
                                                  for (var z = 0; z <= nom_de_produit.length - 1; z++) {


                                                    if (nom_de_produit[z]["codebar"] == test[i]["codebar"]) {
                                                      u=0;
                                                      //print("seif existe");
                                                      // print(" le nombre de la list  nnos et $u");
                                                    }else{
                                                      u=u+1;
                                                      // print(" le nombre de la list  nno et $u");
                                                    }
                                                  }

                                                  if(u==nom_de_produit.length){
                                                    u=0;
                                                    test[i]["qt"]="1";
                                                    nom_de_produit.add(test[i]);
                                                    element.add(int.parse(test[i]['prixt']));
                                                  }


                                                }

                                                focusNode2.requestFocus();
                                                if (typeboytique == "vetement") {
                                                  focusNode2.requestFocus();
                                                  showDialog(
                                                      context: context,
                                                      builder: (_) => AlertDialog(
                                                        content: TextFormField(
                                                          decoration: InputDecoration(
                                                              labelText: langage2=="Francer"?"la taille de produit":"حجم المنتج"),
                                                          controller: taille,
                                                          focusNode: focusNode2,
                                                        ),
                                                        actions: [
                                                          Center(
                                                            child: ElevatedButton(
                                                              child: Text(langage2=="Francer"?"ok":"نعم"),
                                                              onPressed: () {
                                                                setState(() {
                                                                  element2[element2.length - 1]["taille"] = taille.text;
                                                                  taille.clear();
                                                                  Navigator.of(context).pop();
                                                                });
                                                              },
                                                            ),
                                                          )
                                                        ],
                                                      ));
                                                }
                                                //element.add(int.parse(test[i]["prixt"]));


                                                fin();
                                                text00.clear();
                                              }
                                            }
                                          });
                                        }
                                      },
                                      maxLength: 250,
                                      controller: text00,
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: MediaQuery.of(context).size.width * 0.07,
                              ),
                              SizedBox(
                                width: MediaQuery.of(context).size.width * 0.31,
                                child: Center(
                                  child: Form(
                                    key: _formkey,
                                    child: TypeAheadField<userr>(
                                      textFieldConfiguration:
                                      TextFieldConfiguration(
                                          decoration: InputDecoration(
                                            border: const OutlineInputBorder(
                                              borderRadius: BorderRadius.all(
                                                Radius.circular(7),
                                              ),
                                            ),
                                            prefixIcon: const Icon(Icons.search),
                                            hintText: langage2=="Francer"?"le Nom  du produit":"اسم المنتج",
                                            helperText:  langage2=="Francer"?"le Nom  du produit":"اسم المنتج",
                                          )),
                                      suggestionsCallback: userrApi.getuser,
                                      itemBuilder: (context, userr? suggestion) {
                                        final userr = suggestion!;
                                        return ListTile(
                                          title: Text(userr.name),
                                          subtitle: Row(
                                            children: [
                                              Text(userr.codebar),
                                              const SizedBox(
                                                child: Text(" / "),
                                              ),
                                              Text(userr.datee),
                                              SizedBox(
                                                child: Text(langage2=="Francer"?" / prix:${userr.nomfornuseur} /  ":"  / ${userr.nomfornuseur}السعر"),
                                              ),

                                            ],
                                          ),
                                        );
                                      },
                                      onSuggestionSelected: (userr? suggestion) {
                                        final user = suggestion!;
                                        testbuton="true";
                                        ent = false;
                                        numbre();
                                        focusNode1.requestFocus();
                                        for (int j = 0; j <= test.length - 1; j++) {
                                          // print("je suis test"+(test[j]).toString());
                                          if (test[j]["codebar"] == user.codebar) {
                                            for (int s = 0; s <= datavente.length - 1; s++) {
                                              //print("je suis vente"+(datavente[i]).toString());
                                              if (datavente[s]["codebar"] == user.codebar && datavente[s]["etat"]=="treu" ) {
                                                sommestockkk = sommestockkk + 1;
                                              }
                                            }
                                            if (sommestockkk == (int.parse(test[j]["stock"]) - 1)) {
                                              // print("test 1");
                                              //print("  les stock dans datat base: ${int.parse(test[j]["stock"])}");
                                              //print("test 1");
                                              //print(sommestockkk);
                                              //print("test 1");
                                              showDialog(
                                                  context: context,
                                                  builder: (_) => AlertDialog(
                                                    title: Text(langage2=="Francer"?"Remarque!!":"ملاحظات"),
                                                    content: Text(langage2=="Francer"?"Il reste que une seul peice ":"بقي قطعة واحدة فقط"),
                                                    actions: [
                                                      ElevatedButton(
                                                          onPressed: () {
                                                            Navigator.of(
                                                                context)
                                                                .pop();
                                                          },
                                                          child: Text(langage2=="Francer"?"oki":"نعم"))
                                                    ],
                                                  ));
                                            }
                                            //print(sommestockkk);
                                            sommestockkk = 0;
                                            //print("/////////");
                                          }
                                        }

                                        for (var i = 0; i <= test.length - 1; i++) {
                                          if (test[i]["codebar"] == user.codebar) {
                                            //print("seif");
                                            if(nom_de_produit.isEmpty){
                                              test[i]["qt"]="1";
                                              nom_de_produit.add(test[i]);
                                              element.add(int.parse(test[i]["prixt"]));

                                            }else{
                                              //print("seif dans le else");
                                              for (var z = 0; z <= nom_de_produit.length - 1; z++) {
                                                if (nom_de_produit[z]["codebar"] == test[i]["codebar"]) {
                                                  //print("je suis no") ;
                                                  //print("test$existe") ;
                                                  existe="no" ;
                                                  showDialog(context: context, builder: (_)=>AlertDialog(
                                                    content: Container(
                                                      child:TextFormField(
                                                        controller:textqt,
                                                        decoration: InputDecoration(
                                                          labelText: langage2=="Francer"? "enter la quantite qui reste":"أدخل الكمية المتبقية",
                                                          hintText: langage2=="Francer"? "enter la quantite qui reste":"أدخل الكمية المتبقية",
                                                        ),
                                                      ),
                                                    ),
                                                    actions: [
                                                      ElevatedButton(onPressed: (){
                                                        nom_de_produit[z]["qt"]=(int.parse(nom_de_produit[z]["qt"])+int.parse(textqt.text)).toString();
                                                        element[z]=element[z]+(int.parse(nom_de_produit[z]["prixt"])*int.parse(textqt.text));
                                                        focusNode2.requestFocus();
                                                        focusNode1.requestFocus();
                                                        fin();
                                                        textqt.text;
                                                        Navigator.of(context).pop();


                                                      }, child:Text(langage2=="Francer"?"oki":"نعم"))

                                                    ],

                                                  ));
                                                }
                                              }
                                              for (var z = 0; z <= nom_de_produit.length - 1; z++) {


                                                if (nom_de_produit[z]["codebar"] == test[i]["codebar"]) {
                                                  u=0;
                                                  // print("seif existe");
                                                  //print(" le nombre de la list  nnos et $u");
                                                }else{
                                                  u=u+1;
                                                  // print(" le nombre de la list  nno et $u");
                                                }
                                              }

                                              if(u==nom_de_produit.length){
                                                u=0;
                                                test[i]["qt"]="1";
                                                nom_de_produit.add(test[i]);
                                                element.add(int.parse(test[i]['prixt']));
                                              }
                                              // print("seif not exit");


                                              // print("la quantite = ${r1}");
                                            }

                                            focusNode2.requestFocus();
                                            if (typeboytique == "vetement") {
                                              focusNode2.requestFocus();
                                              showDialog(
                                                  context: context,
                                                  builder: (_) => AlertDialog(
                                                    content: TextFormField(
                                                      decoration: InputDecoration(
                                                          labelText:langage2=="Francer" ?"la taille de produit":"حجم المنتج"),
                                                      controller: taille,
                                                      focusNode: focusNode2,
                                                    ),
                                                    actions: [
                                                      Center(
                                                        child: ElevatedButton(
                                                          child: const Text("oki"),
                                                          onPressed: () {
                                                            setState(() {
                                                              nom_de_produit[element2.length - 1]["taille"] = taille.text;
                                                              focusNode2.requestFocus();
                                                              focusNode1.requestFocus();
                                                              taille.clear();
                                                              Navigator.of(context).pop();
                                                            });
                                                          },
                                                        ),
                                                      )
                                                    ],
                                                  ));
                                            }
                                            //element.add(int.parse(test[i]["prixt"]));


                                            fin();
                                            text00.clear();
                                          }
                                        }
                                      },
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: MediaQuery.of(context).size.height * 0.005,
                          ),
                          Row(
                            children: [
                              SizedBox(
                                width: MediaQuery.of(context).size.width * 0.17,
                                child: Center(
                                  child: Text(langage2=="Francer"?"Nom du Produit:":"إسم المنتوج",
                                    style: const TextStyle(fontSize: 23),
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: MediaQuery.of(context).size.width * 0.15,
                                child: Center(
                                  child: Text(
                                    langage2=="Francer" ?"Prix du Produit:":"سعر المنتج",
                                    style: const TextStyle(fontSize: 23),
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: MediaQuery.of(context).size.width * 0.18,
                                child: Center(
                                  child: Text(langage2=="Francer"?"Prix Total:":"الثمن الجملي",
                                    style: const TextStyle(fontSize: 23),
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: MediaQuery.of(context).size.width * 0.10,
                                child: Center(
                                  child: Text(langage2=="Francer"?"Quantité:":"كميات",
                                    style: const TextStyle(fontSize: 23),
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: MediaQuery.of(context).size.width * 0.05,
                              ),
                              Center(
                                child: SizedBox(
                                  width: MediaQuery.of(context).size.width * 0.10,
                                  child: Center(
                                    child: Text(langage2=="Francer"?"Opérations":"عمليات",
                                      style: const TextStyle(fontSize: 23),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const Divider(
                            height: 10,
                            color: Colors.black,
                          ),
                          Card(
                            elevation: 0,
                            child: SingleChildScrollView(
                              child: Container(
                                child: SingleChildScrollView(
                                  child: SizedBox(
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
                                            if (!snapshott.hasData || nom_de_produit.isEmpty) {
                                              return SizedBox(
                                                  width: MediaQuery.of(context).size.width*0.08,
                                                  child: Image.asset("image/sale.png")
                                              );
                                            }
                                            return ListView.builder(
                                              itemCount: snapshot.data.length,
                                              itemBuilder: (context, i) {
                                                return Column(
                                                  children: [
                                                    ListTile(
                                                      title: Row(
                                                        children: [
                                                          SizedBox(
                                                            width: MediaQuery.of(
                                                                context)
                                                                .size
                                                                .width *
                                                                0.15,
                                                            child: InkWell(
                                                              child: Center(
                                                                child: Text(
                                                                  (snapshot.data[
                                                                  i]
                                                                  [
                                                                  'nomproduit'])
                                                                      .toString(),
                                                                  style: const TextStyle(
                                                                      fontSize:
                                                                      20),
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                          SizedBox(
                                                            width: MediaQuery.of(
                                                                context)
                                                                .size
                                                                .width *
                                                                0.15,
                                                            child: InkWell(
                                                              child: Center(
                                                                child: Text(
                                                                  "${double.parse(snapshot.data[i]['prixt'])} ",
                                                                  style: const TextStyle(
                                                                      fontSize:
                                                                      20),
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                          SizedBox(
                                                            width: MediaQuery.of(
                                                                context)
                                                                .size
                                                                .width *
                                                                0.19,
                                                            child: InkWell(
                                                              child: Center(
                                                                child: Text(
                                                                  "${double.parse(snapshot.data[i]['prixt'])*double.parse(snapshot.data[i]['qt'])}",
                                                                  style: const TextStyle(
                                                                      fontSize:
                                                                      20),
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                          SizedBox(
                                                            width: MediaQuery.of(
                                                                context)
                                                                .size
                                                                .width *
                                                                0.1,
                                                            child: InkWell(
                                                              child: Center(
                                                                child: Row(
                                                                  children: [
                                                                    IconButton(onPressed: (){
                                                                      setState((){
                                                                        nom_de_produit[i]['qt']=(int.parse(nom_de_produit[i]['qt'])+1).toString();
                                                                        element[i]=element[i]+(int.parse(snapshot.data[i]['prixt']));
                                                                        // print("sssssssssssssss$element");
                                                                        //print("ssssssss$nom_de_produit");

                                                                        fin();
                                                                        focusNode2.requestFocus();
                                                                        focusNode1.requestFocus();
                                                                      });
                                                                    }, icon:const Icon(
                                                                      Icons.add,
                                                                    )),
                                                                    Text("${nom_de_produit[i]['qt']}",
                                                                      style: const TextStyle(
                                                                          fontSize:
                                                                          20),
                                                                    ),
                                                                    IconButton(onPressed: (){
                                                                      setState((){
                                                                        nom_de_produit[i]['qt']=(int.parse(nom_de_produit[i]['qt'])-1).toString();
                                                                        sub = sub + (int.parse(snapshot.data[i]['prixt']));
                                                                        all = all - (int.parse(snapshot.data[i]['prixt']));
                                                                        element[i]=element[i]-(int.parse(snapshot.data[i]['prixt']));
                                                                        fin();
                                                                        if (all <= 0) {
                                                                          all = 0;
                                                                        }
                                                                        if(int.parse(nom_de_produit[i]['qt'])<1){
                                                                          setState((){
                                                                            nom_de_produit.removeAt(i);
                                                                            element.removeAt(i);
                                                                          });
                                                                        }
                                                                        focusNode2.requestFocus();
                                                                        focusNode1.requestFocus();
                                                                      });
                                                                    }, icon:const Icon(
                                                                      CupertinoIcons.minus,
                                                                    )),
                                                                  ],
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                          SizedBox(
                                                            width: MediaQuery.of(
                                                                context)
                                                                .size
                                                                .width *
                                                                0.025,
                                                          ),
                                                          IconButton(
                                                            icon: const Icon(
                                                              Icons.credit_card,
                                                              color:
                                                              Colors.green,
                                                            ),
                                                            onPressed: () {
                                                              setState(() {
                                                                focusNode1
                                                                    .requestFocus();
                                                                text77.text =
                                                                element2[i][
                                                                "codebar"];

                                                                index = i;
                                                              });
                                                              showDialog(
                                                                  context:
                                                                  context,
                                                                  builder: (_) =>
                                                                      AlertDialog(
                                                                        title:
                                                                        Center(
                                                                          child:
                                                                          Text(langage2=="Francer"?"Credit":"الديون", style: const TextStyle(fontSize: 25),
                                                                          ),
                                                                        ),
                                                                        content:
                                                                        SizedBox(
                                                                          width:
                                                                          MediaQuery.of(context).size.width * 0.3,
                                                                          child:
                                                                          Form(
                                                                            key:
                                                                            formkeyyy,
                                                                            child:
                                                                            SingleChildScrollView(
                                                                              child: Column(
                                                                                children: [
                                                                                  TextFormField(
                                                                                    decoration: InputDecoration(
                                                                                      focusColor: Colors.red,
                                                                                      fillColor: Colors.red,
                                                                                      icon: const Icon(
                                                                                        Icons.paste_rounded,
                                                                                      ),
                                                                                      border: const OutlineInputBorder(
                                                                                        borderRadius: BorderRadius.all(
                                                                                          Radius.circular(7),
                                                                                        ),
                                                                                      ),
                                                                                      hoverColor: Colors.red,
                                                                                      hintText: langage2=="Francer"?"le ID de produit":"معرّف المنتج",
                                                                                      helperText: langage2=="Francer"?"le ID de produit":"معرّف المنتج",
                                                                                      labelText: langage2=="Francer"?"le ID de produit":"معرّف المنتج",
                                                                                    ),
                                                                                    controller: text77,
                                                                                    onChanged: (val) {
                                                                                      setState(() {
                                                                                        for (var i = 0; i <= testt.length - 1; i++) {
                                                                                          if (testt[i]["id"] == text77.text || testt[i]["codebar"] == text77.text) {
                                                                                            nomproduittt = testt[i]["nomproduit"];
                                                                                            prixggg = testt[i]["prixg"];
                                                                                            priixbiniii = int.parse(testt[i]["prixt2"]) - int.parse(testt[i]["prixg"]);
                                                                                            prixttt = testt[i]["prixt2"];
                                                                                            text88.text = testt[i]["prixt2"];
                                                                                          }
                                                                                        }
                                                                                      });
                                                                                    },
                                                                                  ),

                                                                                  SizedBox(
                                                                                    width: MediaQuery.of(context).size.width*0.27 ,
                                                                                    child: Center(
                                                                                      child:TypeAheadField<users>(


                                                                                        textFieldConfiguration: TextFieldConfiguration(
                                                                                            decoration: InputDecoration(
                                                                                              border: const OutlineInputBorder(
                                                                                                borderRadius: BorderRadius.all(
                                                                                                  Radius.circular(7),
                                                                                                ),
                                                                                              ),
                                                                                              prefixIcon: const Icon(Icons.search),
                                                                                              hintText:langage2=="Francer"? " nom et prenom ":"الإسم واللقب",
                                                                                              helperText:langage2=="Francer"? " nom et prenom ":"الإسم واللقب",
                                                                                              labelText: langage2=="Francer"? " nom et prenom ":"الإسم واللقب",
                                                                                            )
                                                                                        ),

                                                                                        suggestionsCallback:userDatasa.getuser ,
                                                                                        itemBuilder: (context,users? suggestion){
                                                                                          final user=suggestion!;
                                                                                          return ListTile(
                                                                                            title: Row(
                                                                                              children: [
                                                                                                Text(langage2=="Francer"?"nom:${user.name}":"ا${user.name}لإسم:"),

                                                                                              ],
                                                                                            ),


                                                                                          );
                                                                                        },
                                                                                        onSuggestionSelected: (users? suggestion){
                                                                                          final user=suggestion!;
                                                                                          setState((){
                                                                                            text33.text=user.name;
                                                                                            setState(() {
                                                                                              for (var i = 0; i <= nom_de_produit.length - 1; i++) {
                                                                                                if (nom_de_produit[i]["codebar"] == text77.text) {
                                                                                                  nomproduittt = nom_de_produit[i]["nomproduit"];
                                                                                                  prixggg = (int.parse(nom_de_produit[i]["prixg"])*int.parse(nom_de_produit[i]["prixg"])).toString();
                                                                                                  priixbiniii = ((int.parse(nom_de_produit[i]["prixt"])*int.parse(nom_de_produit[i]["qt"])) - (int.parse(nom_de_produit[i]["prixg"])*int.parse(nom_de_produit[i]["qt"]))).toString();
                                                                                                  prixttt = (int.parse(nom_de_produit[i]["prixt"])*int.parse(nom_de_produit[i]["qt"])).toString();
                                                                                                  text88.text =(int.parse(nom_de_produit[i]["prixt"])*int.parse(nom_de_produit[i]["qt"])).toString();
                                                                                                }
                                                                                              }
                                                                                              text55.text = text33.text;
                                                                                            });
                                                                                          });

                                                                                        },

                                                                                      ),

                                                                                    ),

                                                                                  ),

                                                                                  TextFormField(
                                                                                    decoration: InputDecoration(
                                                                                      focusColor: Colors.red,
                                                                                      fillColor: Colors.red,
                                                                                      icon: const Icon(
                                                                                        Icons.paste_rounded,
                                                                                      ),
                                                                                      border: const OutlineInputBorder(
                                                                                        borderRadius: BorderRadius.all(
                                                                                          Radius.circular(7),
                                                                                        ),
                                                                                      ),
                                                                                      hoverColor: Colors.red,
                                                                                      hintText:langage2=="Francer"? " nom et prenom ":"الإسم واللقب",
                                                                                      helperText: langage2=="Francer"? " nom et prenom ":"الإسم واللقب",
                                                                                      labelText: langage2=="Francer"? " nom et prenom ":"الإسم واللقب",
                                                                                    ),
                                                                                    validator: (val) {
                                                                                      if (val!.isEmpty) {
                                                                                        return langage2=="Francer"?"enter votre num de telephone":"أدخل رقم هاتفك";
                                                                                      } else {
                                                                                        return null;
                                                                                      }
                                                                                    },
                                                                                    controller: text33,
                                                                                    onTap: () {
                                                                                      setState(() {
                                                                                        for (var i = 0; i <= nom_de_produit.length - 1; i++) {
                                                                                          if (nom_de_produit[i]["codebar"] == text77.text) {
                                                                                            nomproduittt = nom_de_produit[i]["nomproduit"];
                                                                                            prixggg = (int.parse(nom_de_produit[i]["prixg"])*int.parse(nom_de_produit[i]["prixg"])).toString();
                                                                                            priixbiniii = ((int.parse(nom_de_produit[i]["prixt"])*int.parse(nom_de_produit[i]["qt"])) - (int.parse(nom_de_produit[i]["prixg"])*int.parse(nom_de_produit[i]["qt"]))).toString();
                                                                                            prixttt = (int.parse(nom_de_produit[i]["prixt"])*int.parse(nom_de_produit[i]["qt"])).toString();
                                                                                            text88.text =(int.parse(nom_de_produit[i]["prixt"])*int.parse(nom_de_produit[i]["qt"])).toString();
                                                                                          }
                                                                                        }
                                                                                        text55.text = text33.text;
                                                                                      });
                                                                                    },
                                                                                  ),
                                                                                  SizedBox(
                                                                                    height: MediaQuery.of(context).size.height * 0.01,
                                                                                  ),
                                                                                  Row(
                                                                                    children: [
                                                                                      SizedBox(
                                                                                        width: MediaQuery.of(context).size.width * 0.03,
                                                                                      ),
                                                                                      SizedBox(
                                                                                        width: MediaQuery.of(context).size.width * 0.1,
                                                                                        child: TextFormField(
                                                                                          decoration: InputDecoration(
                                                                                            focusColor: Colors.red,
                                                                                            fillColor: Colors.red,
                                                                                            icon: const Icon(
                                                                                              Icons.monetization_on_sharp,
                                                                                            ),
                                                                                            border: const OutlineInputBorder(
                                                                                              borderRadius: BorderRadius.all(
                                                                                                Radius.circular(7),
                                                                                              ),
                                                                                            ),
                                                                                            hoverColor: Colors.red,
                                                                                            hintText: langage2=="Francer"?"prix total":"الثمن الجملي",
                                                                                            helperText: langage2=="Francer"?"prix total":"الثمن الجملي",
                                                                                            labelText: langage2=="Francer"?"prix total":"الثمن الجملي",
                                                                                          ),
                                                                                          inputFormatters: <TextInputFormatter>[
                                                                                            FilteringTextInputFormatter.digitsOnly
                                                                                          ],
                                                                                          // Only numbers can be entered
                                                                                          validator: (text) {
                                                                                            if (text == null || text.isEmpty) {
                                                                                              return langage2=="Francer"?'Text est vide':"النص فارغ";
                                                                                            }
                                                                                            return null;
                                                                                          },
                                                                                          controller: text88,
                                                                                        ),
                                                                                      ),
                                                                                      SizedBox(
                                                                                        width: MediaQuery.of(context).size.width * 0.03,
                                                                                      ),
                                                                                      SizedBox(
                                                                                        width: MediaQuery.of(context).size.width * 0.1,
                                                                                        child: TextFormField(
                                                                                          decoration: InputDecoration(
                                                                                            focusColor: Colors.red,
                                                                                            fillColor: Colors.red,
                                                                                            icon: const Icon(
                                                                                              Icons.monetization_on_sharp,
                                                                                            ),
                                                                                            border: const OutlineInputBorder(
                                                                                              borderRadius: BorderRadius.all(
                                                                                                Radius.circular(7),
                                                                                              ),
                                                                                            ),
                                                                                            hoverColor: Colors.red,
                                                                                            hintText: langage2=="Francer"?"verssement":"دفع",
                                                                                            helperText: langage2=="Francer"?"verssement":"دفع",
                                                                                            labelText: langage2=="Francer"?"verssement":"دفع",
                                                                                          ),
                                                                                          controller: text99,
                                                                                          inputFormatters: <TextInputFormatter>[
                                                                                            FilteringTextInputFormatter.digitsOnly
                                                                                          ],
                                                                                          // Only numbers can be entered
                                                                                          validator: (text) {
                                                                                            if (text == null || text.isEmpty) {
                                                                                              return  langage2=="Francer"?'Text est vide':"النص فارغ";
                                                                                            }
                                                                                            return null;
                                                                                          },
                                                                                        ),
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
                                                                              color: Colors.amber,
                                                                              onPressed: () {
                                                                                focusNode1.requestFocus();
                                                                                if (formkeyyy.currentState!.validate()) {
                                                                                  cri(text33.text, text44.text, text66.text, text33.text, nomproduittt, prixttt, prixggg, priixbiniii, text99.text, (num1 * 99 * 98 * 09 * 07).toString(),(nom_de_produit[i]["qt"]).toString()).then((value) {
                                                                                    setState(() {
                                                                                      crid = crid + (int.parse(text88.text) - int.parse(text99.text));
                                                                                      rest = rest + (int.parse(text99.text));
                                                                                      name = text33.text;
                                                                                      prenom = text44.text;
                                                                                      num = text55.text;
                                                                                      //cridi de la table vente
                                                                                      setState(() {
                                                                                        var rest;

                                                                                        if (int.parse(text99.text) == 0) {
                                                                                          nom_de_produit[index]['cridi'] = element2[i]['prixt'];
                                                                                          element2[index]['cridi'] = element2[i]['prixt'];
                                                                                        }
                                                                                        if (int.parse(text99.text) > 0) {
                                                                                          nom_de_produit[index]['verssement'] = text99.text;
                                                                                          element2[index]['verssement'] = text99.text;
                                                                                        }

                                                                                      });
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
                                                                              },
                                                                              child: Text(langage2=="Francer"?"Credit":"دفع")),
                                                                          CupertinoButton(
                                                                              color: Colors.black45,
                                                                              onPressed: () {
                                                                                focusNode1.requestFocus();
                                                                                Navigator.of(context).pop();
                                                                                text33.clear();
                                                                                text44.clear();
                                                                                text55.clear();
                                                                                text66.clear();
                                                                                text77.clear();
                                                                                text88.clear();
                                                                                text99.clear();
                                                                              },
                                                                              child: Text(langage2=="Francer"?"Anuler":"إلغاء")),
                                                                        ],
                                                                      ));
                                                            },
                                                            tooltip:langage2=="Francer"? "crèdit":"الديون",
                                                          ),
                                                          typeboytique ==
                                                              "vetement"
                                                              ? IconButton(
                                                            icon: const Icon(
                                                              CupertinoIcons
                                                                  .person,
                                                              color: Colors
                                                                  .deepPurple,
                                                            ),
                                                            onPressed:
                                                                () {
                                                              setState(
                                                                      () {
                                                                    showDialog(
                                                                        context:
                                                                        context,
                                                                        builder: (_) =>
                                                                            AlertDialog(
                                                                              content: TextFormField(
                                                                                decoration: InputDecoration(labelText: "${element2[i]["taille"]}"),
                                                                                controller: taille1,
                                                                              ),
                                                                              actions: [
                                                                                Center(
                                                                                  child: ElevatedButton(

                                                                                    child: Text(langage2=="Francer"?"ok":"نعم"),

                                                                                    onPressed: () {
                                                                                      setState(() {
                                                                                        var index = i;
                                                                                        element2[index]["taille"] = taille1.text;
                                                                                        taille1.clear();
                                                                                        Navigator.of(context).pop();
                                                                                      });
                                                                                    },
                                                                                  ),
                                                                                )
                                                                              ],
                                                                            ));
                                                                  });
                                                            },
                                                            tooltip: langage2=="Francer"?"Modefie la taille":"تغيير الحجم",
                                                          )
                                                              : const Text(""),
                                                          IconButton(
                                                            onPressed: () {
                                                              setState(() {
                                                                int x;
                                                                x = i;
                                                                text40.text = (int.parse(snapshot.data[i]['prixt2'])).toString();
                                                                // print("sssssss$x");
                                                                showDialog(
                                                                    context:
                                                                    context,
                                                                    builder: (_) =>
                                                                        AlertDialog(
                                                                          content:
                                                                          SizedBox(
                                                                            height:
                                                                            MediaQuery.of(context).size.height * 0.4,
                                                                            child:
                                                                            Column(
                                                                              children: [
                                                                                Form(
                                                                                  key: formkeyy,
                                                                                  child: TextFormField(
                                                                                    controller: text40,
                                                                                    decoration: InputDecoration(
                                                                                      focusColor: Colors.red,
                                                                                      fillColor: Colors.red,
                                                                                      icon: const Icon(
                                                                                        Icons.monetization_on_sharp,
                                                                                      ),
                                                                                      border: const OutlineInputBorder(
                                                                                        borderRadius: BorderRadius.all(
                                                                                          Radius.circular(7),
                                                                                        ),
                                                                                      ),
                                                                                      hoverColor: Colors.red,
                                                                                      hintText: langage2=="Francer"?"le prix avec benefice":"السعر مع الفائدة",
                                                                                      helperText: langage2=="Francer"?"le prix avec benefice":"السعر مع الفائدة",
                                                                                      labelText: langage2=="Francer"?"le prix avec benefice":"السعر مع الفائدة",
                                                                                    ),
                                                                                    inputFormatters: <TextInputFormatter>[
                                                                                      FilteringTextInputFormatter.digitsOnly
                                                                                    ],
                                                                                    // Only numbers can be entered
                                                                                    validator: (text) {
                                                                                      if (text == null || text.isEmpty || int.parse(text) <( int.parse(snapshot.data[i]['prixg']))) {
                                                                                        return langage2=="Francer"?'Text est vide':"نص فارغ";
                                                                                      }
                                                                                      return null;
                                                                                    },
                                                                                  ),
                                                                                ),
                                                                                CupertinoButton(
                                                                                    color: Colors.indigo,
                                                                                    onPressed: () {
                                                                                      if (formkeyy.currentState!.validate()) {
                                                                                        setState(() {
                                                                                          var rest;
                                                                                          rest =nom_de_produit[i]['prixt'];
                                                                                          nom_de_produit[i]['prixt'] =text40.text;
                                                                                          nom_de_produit[i]['priixbini'] = (int.parse(text40.text) - int.parse(nom_de_produit[i]['prixg'])).toString();
                                                                                          gedata();
                                                                                          element[i] = int.parse(text40.text)*int.parse(nom_de_produit[i]['qt']);
                                                                                          all = all - ((int.parse(rest)*int.parse( nom_de_produit[i]['qt'])) - (int.parse(text40.text))*int.parse( nom_de_produit[i]['qt']));
                                                                                          text40.clear();

                                                                                          Navigator.pop(context);
                                                                                        });
                                                                                      }
                                                                                      focusNode2.requestFocus();
                                                                                      focusNode1.requestFocus();
                                                                                    },
                                                                                    child: Text(langage2=="Francer"?"modifier":"تعديل"))
                                                                              ],
                                                                            ),
                                                                          ),
                                                                        ));
                                                              });
                                                            },
                                                            icon: const Icon(
                                                                Icons.create),
                                                            color: Colors.amber,
                                                            tooltip:langage2=="Francer"?"modifier":"تعديل",
                                                          ),
                                                          /*IconButton(
                                                      icon: Icon(
                                                        Icons.text_snippet_rounded,
                                                        color: Colors.blueAccent,
                                                      ),
                                                      onPressed: () {
                                                        focusNode1.requestFocus();
                                                        focusNode2.requestFocus();
                                                        numbre();
                                                        setState(() {
                                                          showDialog(context: context, builder: (_)=>AlertDialog(
                                                            content: Container(
                                                              height: MediaQuery.of(context).size.height*0.35,
                                                              child: Form(child: Column(
                                                                children: [
                                                                  TextFormField(
                                                                    controller: nom_client,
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
                                                                      hintText: langage2=="Francer"?"le nom du client":"الإسم الكامل ",
                                                                      helperText: langage2=="Francer"?"le nom du client":"الإسم الكامل ",
                                                                      labelText: langage2=="Francer"?"le nom du client":"الإسم الكامل ",
                                                                    ),

                                                                    // Only numbers can be entered

                                                                  ),
                                                                  TextFormField(
                                                                    controller: adrasse_client,
                                                                    decoration: InputDecoration(
                                                                      focusColor: Colors.red,
                                                                      fillColor: Colors.red,
                                                                      icon: Icon(
                                                                        Icons.location_city,
                                                                      ),
                                                                      border: OutlineInputBorder(
                                                                        borderRadius: BorderRadius.all(
                                                                          Radius.circular(7),
                                                                        ),
                                                                      ),
                                                                      hoverColor: Colors.red,
                                                                      hintText: langage2=="Francer"?"l'adrasse du client":"العنوان",
                                                                      helperText: langage2=="Francer"?"l'adrasse du client":"العنوان",
                                                                      labelText: langage2=="Francer"?"l'adrasse du client":"العنوان",
                                                                    ),

                                                                    // Only numbers can be entered

                                                                  ),
                                                                  TextFormField(
                                                                    controller: telephone_client,
                                                                    decoration: InputDecoration(
                                                                      focusColor: Colors.red,
                                                                      fillColor: Colors.red,
                                                                      icon: Icon(
                                                                        Icons.phone_android
                                                                      ),
                                                                      border: OutlineInputBorder(
                                                                        borderRadius: BorderRadius.all(
                                                                          Radius.circular(7),
                                                                        ),
                                                                      ),
                                                                      hoverColor: Colors.red,
                                                                      hintText: langage2=="Francer"?"le numéro de téléphone":"رقم الهاتف",
                                                                      helperText:langage2=="Francer"?"le numéro de téléphone":"رقم الهاتف",
                                                                      labelText: langage2=="Francer"?"le numéro de téléphone":"رقم الهاتف",
                                                                    ),
                                                                    inputFormatters: <TextInputFormatter>[
                                                                      FilteringTextInputFormatter.digitsOnly
                                                                    ],
                                                                    // Only numbers can be entered

                                                                  ),

                                                                ],

                                                              )),
                                                            ),
                                                            actions: [
                                                              ElevatedButton(onPressed: (){
                                                                Navigator.of(context).pop();
                                                                showDialog(context: context, builder:(_)=>AlertDialog(
                                                                  content:garanter(boutique,nom_de_produit[i]['nomproduit'],nom_de_produit[i]['prixt'], (num1 * 99 * 98 * 09 * 07).toString(),nom_client.text,adrasse_client.text,telephone_client.text),
                                                                ));
                                                              }, child: Text(langage2=="Francer"?"inprimer":"طباعة"))
                                                            ],
                                                          ));


                                                        });
                                                      },
                                                      tooltip: langage2=="Francer"?"Certificat de garantie":"شهادة الضمان",
                                                    ),*/
                                                          IconButton(
                                                            icon: const Icon(
                                                              Icons.clear,
                                                              color: Colors.red,
                                                            ),
                                                            onPressed: () {
                                                              focusNode1.requestFocus();
                                                              focusNode2.requestFocus();
                                                              setState(() {
                                                                var r = i;
                                                                sub = sub + (int.parse(snapshot.data[i]['prixt'])*int.parse(snapshot.data[i]['qt']));
                                                                all = all - (int.parse(snapshot.data[i]['prixt'])*int.parse(snapshot.data[i]['qt']));

                                                                nom_de_produit.removeAt(i);
                                                                element.removeAt(i);

                                                                if (all <= 0 || element.isEmpty) {
                                                                  all = 0;
                                                                }
                                                              });
                                                            },
                                                            tooltip: langage2=="Francer"?"supprimer":"حذف",
                                                          ),

                                                        ],
                                                      ),
                                                      onTap: () {
                                                        setState(() {
                                                          text777.text =
                                                          snapshot.data[i]
                                                          ['codebar'];
                                                          focusNode1
                                                              .requestFocus();
                                                          showDialog(
                                                              context: context,
                                                              builder: (_) =>
                                                                  AlertDialog(
                                                                    content:
                                                                    SizedBox(
                                                                      height: MediaQuery.of(context)
                                                                          .size
                                                                          .height *
                                                                          0.4,
                                                                      child:
                                                                      Column(
                                                                        children: [
                                                                          TextFormField(
                                                                            decoration: const InputDecoration(
                                                                              focusColor: Colors.red,
                                                                              fillColor: Colors.red,
                                                                              icon: Icon(
                                                                                Icons.paste_rounded,
                                                                              ),
                                                                              border: OutlineInputBorder(
                                                                                borderRadius: BorderRadius.all(
                                                                                  Radius.circular(7),
                                                                                ),
                                                                              ),
                                                                              hoverColor: Colors.red,
                                                                              hintText: "le ID de produit",
                                                                              helperText: "ID de produit ",
                                                                              labelText: "ID de produit",
                                                                            ),
                                                                            controller: text777,
                                                                          ),
                                                                          TextFormField(
                                                                            decoration: const InputDecoration(
                                                                              focusColor: Colors.red,
                                                                              fillColor: Colors.red,
                                                                              icon: Icon(
                                                                                Icons.paste_rounded,
                                                                              ),
                                                                              border: OutlineInputBorder(
                                                                                borderRadius: BorderRadius.all(
                                                                                  Radius.circular(7),
                                                                                ),
                                                                              ),
                                                                              hoverColor: Colors.red,
                                                                              hintText: "quantitè",
                                                                              helperText: "quantitè ",
                                                                              labelText: "quantitè",
                                                                            ),
                                                                            controller: text56,
                                                                          ),
                                                                          SizedBox(
                                                                            height:
                                                                            MediaQuery.of(context).size.height * 0.02,
                                                                          ),
                                                                          CupertinoButton(
                                                                              color: Colors.green,
                                                                              padding: EdgeInsets.only(left: MediaQuery.of(context).size.width * 0.03, right: MediaQuery.of(context).size.width * 0.03),
                                                                              onPressed: () {
                                                                                focusNode1.requestFocus();
                                                                                setState(() {
                                                                                  /*for (var j = 1; j <= int.parse(text56.text); j++) {
                                                                              for (var i = 0; i <= test.length - 1; i++) {
                                                                                if (test[i]["id"] == text777.text || test[i]["nomproduit"] == text777.text || test[i]["codebar"] == text777.text) {
                                                                                  nom_de_produit.add(test[i]);
                                                                                  element.add(int.parse(test[i]["prixt"]));
                                                                                  print("sssssssssssssss$element");
                                                                                  print("ssssssss$nom_de_produit");
                                                                                  fin();
                                                                                  text00.clear();
                                                                                }
                                                                              }
                                                                            }*/
                                                                                  nom_de_produit[i]["qt"]=text56.text;
                                                                                  element[i]=int.parse( nom_de_produit[i]["qt"])* int.parse( nom_de_produit[i]["prixt"]);
                                                                                  Navigator.of(context).pop();
                                                                                });
                                                                              },
                                                                              child: const Text("ajouter")),
                                                                        ],
                                                                      ),
                                                                    ),
                                                                  ));
                                                        });
                                                      },
                                                    ),
                                                    const Divider(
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
                            height: MediaQuery.of(context).size.height * 0.008,
                          ),
                          Row(
                            children: [
                              SizedBox(
                                width: MediaQuery.of(context).size.width * 0.02,
                              ),
                              Container(
                                decoration: const BoxDecoration(
                                    color: Colors.amber,
                                    borderRadius:
                                    BorderRadius.all(Radius.circular(30))),
                                child: IconButton(
                                    iconSize:
                                    MediaQuery.of(context).size.width * 0.03,
                                    color: Colors.white,
                                    tooltip: langage2=="Francer"?"Vente":"بيع",
                                    onPressed: () async {
                                      setState(() {
                                        focusNode1.requestFocus();
                                        getventee();
                                        if (element2.isNotEmpty) {
                                          setState(() {
                                            for (var i = 0; i <= element2.length - 1; i++) {
                                              addata(nom_de_produit[i]['nomproduit'], nom_de_produit[i]['prixg'], nom_de_produit[i]['prixt'], nom_de_produit[i]['priixbini'], nom_de_produit[i]['id'], nom_de_produit[i]['codebar'], (i + 1).toString(), userb, typeboytique == "vetement" ? nom_de_produit[i]['taille'] : "null",
                                                  (num1 * 99 * 98 * 9 * 7).toString(), nom_de_produit[i]['verssement'], element2[i]['cridi'], "0",nom_de_produit[i]['qt'], nom_de_produit[i]['prixg2'], nom_de_produit[i]['prixbini2']);
                                              if (testcnx == "oki") {
                                                setState(() {
                                                  cloud(nom_de_produit[i]['nomproduit'], nom_de_produit[i]['prixg'], nom_de_produit[i]['prixt'], nom_de_produit[i]['priixbini'], nom_de_produit[i]['id'], nom_de_produit[i]['codebar'], (i + 1).toString(), userb, typeboytique == "vetement" ? element2[i]['taille'] : "null");
                                                });
                                                if (listnomenvoi.isNotEmpty) {
                                                  for (var s = 0;
                                                  s <=
                                                      listnomenvoi.length - 1;
                                                  s++) {
                                                    cloud(
                                                        listnomenvoi[i]
                                                        ['nomproduit'],
                                                        listnomenvoi[i]['prixg'],
                                                        listnomenvoi[i]['prixt'],
                                                        listnomenvoi[i]
                                                        ['priixbini'],
                                                        listnomenvoi[i]['id'],
                                                        listnomenvoi[i]
                                                        ['codebar'],
                                                        (i + 1).toString(),
                                                        userb,
                                                        typeboytique == "vetement"
                                                            ? element2[i]
                                                        ['taille']
                                                            : "null");
                                                  }
                                                }
                                                datavente.clear();
                                              }
                                              if (testcnx == "notoki") {
                                                listnomenvoi.add(element2[i]);
                                              }
                                              datavente.clear();

                                            }

                                          });
                                        } else {
                                          setState(() {
                                            all = 0;
                                            sub = 0;
                                            element2.clear();
                                            element.clear();
                                            r = 0;
                                            qtprod.clear();
                                            crid = 0;
                                            rest = 0;
                                            //  print(sub);
                                            // print(all);
                                          });
                                          //print("goddd");
                                        }
                                      });
                                      /* showDialog(
                                    context: context,
                                    builder: (_) => AlertDialog(
                                          content: typeboytique ==
                                                  "vetement"
                                              ? codebou(
                                                  widget.boutique,
                                                  all,
                                                  qtprod,
                                                  (all - crid) == all
                                                      ? 0.0
                                                      : (all - crid),
                                                  crid,
                                                  name,
                                                  prenom,
                                                  num,
                                                  num1 * 99 * 98 * 09 * 07)
                                              : code(
                                                  widget.boutique,
                                                  all,
                                                  qtprod,
                                                  (all - crid) == all
                                                      ? 0.0
                                                      : (all - crid),
                                                  crid,
                                                  name,
                                                  prenom,
                                                  num,
                                                  num1 * 99 * 98 * 09 * 07),
                                          actions: [
                                            CupertinoButton(
                                                child: Text("vente"),
                                                color: Colors.amber,
                                                onPressed: () {
                                                  setState(() {
                                                    focusNode1
                                                        .requestFocus();
                                                    getventee();
                                                    element2.clear();
                                                    element.clear();
                                                    r = 0;
                                                    qtprod.clear();
                                                    all = 0;
                                                    crid = 0;
                                                    print("test");
                                                    Navigator.of(context)
                                                        .pop();
                                                  });
                                                })
                                          ],
                                        ));*/
                                      if(typeboytique == "vetement"){

                                        bon_de_vente_avec_taille().then((value){
                                          setState(() {

                                            getventee();
                                            testbuton= "true";
                                            element2.clear();
                                            element.clear();
                                            r = 0;
                                            qtprod.clear();
                                            all = 0;
                                            crid = 0;
                                            // print("test");

                                            focusNode1.requestFocus();
                                          });
                                        });

                                      }
                                      if(typeboytique != "vetement"){

                                        bon_de_vente_sans_taille().then((value){
                                          setState(() {
                                            testbuton= "true";
                                            getventee();
                                            element2.clear();
                                            element.clear();
                                            all = 0;
                                            crid = 0;
                                            //  print("test");

                                            focusNode1.requestFocus();
                                            focusNode2.requestFocus();
                                          });
                                        });

                                      }
                                    },
                                    icon: const Icon(Icons.point_of_sale)),
                              ),
                              SizedBox(
                                width: MediaQuery.of(context).size.width * 0.02,
                              ),
                              Container(
                                decoration: const BoxDecoration(
                                    color: Colors.deepOrange,
                                    borderRadius:
                                    BorderRadius.all(Radius.circular(30))),
                                child: IconButton(
                                    iconSize:
                                    MediaQuery.of(context).size.width * 0.03,
                                    color: Colors.white,
                                    tooltip: langage2=="Francer"?"Vente A4":"بيعA4",
                                    onPressed: () async {
                                      setState(() {
                                        focusNode1.requestFocus();
                                        focusNode2.requestFocus();
                                        getventee();
                                        if (element2.isNotEmpty) {
                                          setState(() {
                                            for (var i = 0; i <= element2.length - 1; i++) {
                                              addata(nom_de_produit[i]['nomproduit'], nom_de_produit[i]['prixg'], nom_de_produit[i]['prixt'], nom_de_produit[i]['priixbini'], nom_de_produit[i]['id'], nom_de_produit[i]['codebar'], (i + 1).toString(), userb, typeboytique == "vetement" ? nom_de_produit[i]['taille'] : "null",
                                                  (num1 * 99 * 98 * 9 * 7).toString(), nom_de_produit[i]['verssement'], element2[i]['cridi'], "0",nom_de_produit[i]['qt'], nom_de_produit[i]['prixg2'], nom_de_produit[i]['prixbini2']);
                                              if (testcnx == "oki") {
                                                setState(() {
                                                  cloud(nom_de_produit[i]['nomproduit'], nom_de_produit[i]['prixg'], nom_de_produit[i]['prixt'], nom_de_produit[i]['priixbini'], nom_de_produit[i]['id'], nom_de_produit[i]['codebar'], (i + 1).toString(), userb, typeboytique == "vetement" ? element2[i]['taille'] : "null");
                                                });
                                                if (listnomenvoi.isNotEmpty) {
                                                  for (var s = 0;
                                                  s <=
                                                      listnomenvoi.length - 1;
                                                  s++) {
                                                    cloud(
                                                        listnomenvoi[i]
                                                        ['nomproduit'],
                                                        listnomenvoi[i]['prixg'],
                                                        listnomenvoi[i]['prixt'],
                                                        listnomenvoi[i]
                                                        ['priixbini'],
                                                        listnomenvoi[i]['id'],
                                                        listnomenvoi[i]
                                                        ['codebar'],
                                                        (i + 1).toString(),
                                                        userb,
                                                        typeboytique == "vetement"
                                                            ? element2[i]
                                                        ['taille']
                                                            : "null");
                                                  }
                                                }
                                                datavente.clear();
                                              }
                                              if (testcnx == "notoki") {
                                                listnomenvoi.add(element2[i]);
                                              }
                                              // print("ssssssssmohcen$listnomenvoi");
                                              datavente.clear();

                                            }

                                          });
                                        } else {
                                          setState(() {
                                            all = 0;
                                            sub = 0;
                                            element2.clear();
                                            element.clear();
                                            r = 0;
                                            qtprod.clear();
                                            crid = 0;
                                            rest = 0;
                                          });
                                          //print("goddd");
                                        }
                                      });
                                      /* showDialog(
                                    context: context,
                                    builder: (_) => AlertDialog(
                                          content: typeboytique ==
                                                  "vetement"
                                              ? codebour(
                                                  widget.boutique,
                                                  all,
                                              nom_de_produit,
                                                  (all - crid) == all
                                                      ? 0.0
                                                      : (all - crid),
                                                  crid,
                                                  name,
                                                  prenom,
                                                  num,
                                                  num1 * 99 * 98 * 09 * 07)
                                              : codebour(
                                                  widget.boutique,
                                                  all,
                                                  nom_de_produit,
                                                  (all - crid) == all
                                                      ? 0.0
                                                      : (all - crid),
                                                  crid,
                                                  name,
                                                  prenom,
                                                  num,
                                                  num1 * 99 * 98 * 09 * 07),
                                          actions: [
                                            CupertinoButton(
                                                child: Text("vente"),
                                                color: Colors.amber,
                                                onPressed: () {
                                                  setState(() {
                                                    focusNode1
                                                        .requestFocus();
                                                    getventee();
                                                    element2.clear();
                                                    element.clear();
                                                    r = 0;
                                                    qtprod.clear();
                                                    all = 0;
                                                    crid = 0;
                                                    print("test");
                                                    Navigator.of(context)
                                                        .pop();
                                                  });
                                                })
                                          ],
                                        ));*/
                                      if(typeboytique == "vetement"){

                                        bon_de_vente_avec_taille1().then((value){
                                          setState(() {

                                            getventee();
                                            testbuton= "true";
                                            element2.clear();
                                            element.clear();
                                            r = 0;
                                            qtprod.clear();
                                            all = 0;
                                            crid = 0;
                                            // print("test");

                                            focusNode1.requestFocus();
                                            focusNode2.requestFocus();
                                          });
                                        });

                                      }
                                      if(typeboytique != "vetement"){

                                        bon_de_vente_sans_taille1().then((value){
                                          setState(() {
                                            testbuton= "true";
                                            getventee();
                                            element2.clear();
                                            element.clear();
                                            all = 0;
                                            crid = 0;
                                            //print("test");

                                            focusNode1.requestFocus();
                                            focusNode2.requestFocus();
                                          });
                                        });

                                      }
                                    },
                                    icon: const Icon(Icons.print)),
                              ),
                              SizedBox(
                                width: MediaQuery.of(context).size.width * 0.02,
                              ),
                              /* Container(
                          decoration: BoxDecoration(
                            color: Colors.red,
                            borderRadius:
                                BorderRadius.all(Radius.circular(30)),
                          ),
                          child: IconButton(
                              tooltip: "crèdit",
                              iconSize:
                                  MediaQuery.of(context).size.width * 0.03,
                              color: Colors.white,
                              onPressed: () {
                                focusNode1.requestFocus();
                                showDialog(
                                    context: context,
                                    builder: (_) => AlertDialog(
                                          title: Center(
                                            child: Text(
                                              "Credit",
                                              style:
                                                  TextStyle(fontSize: 25),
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
                                                    decoration:
                                                        InputDecoration(
                                                      focusColor:
                                                          Colors.red,
                                                      fillColor: Colors.red,
                                                      icon: Icon(
                                                        Icons.paste_rounded,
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
                                                          "Nom et prenom",
                                                      helperText:
                                                          "nom et prenom",
                                                      labelText:
                                                          "nom et prenom",
                                                    ),
                                                    controller: text33,
                                                    onTap: () {
                                                      setState(() {
                                                        focusNode1
                                                            .requestFocus();
                                                        text88.text =
                                                            all.toString();
                                                      });
                                                    },
                                                  ),
                                                  TextFormField(
                                                    decoration:
                                                        InputDecoration(
                                                      focusColor:
                                                          Colors.red,
                                                      fillColor: Colors.red,
                                                      icon: Icon(
                                                        Icons.phone,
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
                                                      hintText: "telephone",
                                                      helperText:
                                                          "telephone",
                                                      labelText:
                                                          "telephone",
                                                    ),
                                                    inputFormatters: <
                                                        TextInputFormatter>[
                                                      FilteringTextInputFormatter
                                                          .digitsOnly
                                                    ],
                                                    // Only numbers can be entered
                                                    controller: text55,
                                                  ),
                                                  SizedBox(
                                                    height: MediaQuery.of(
                                                                context)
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
                                                        child:
                                                            TextFormField(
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
                                                                Radius
                                                                    .circular(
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
                                                          validator:
                                                              (text) {
                                                            if (text ==
                                                                    null ||
                                                                text.isEmpty) {
                                                              return 'Text is empty';
                                                            }
                                                            return null;
                                                          },
                                                          controller:
                                                              text88,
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
                                                        child:
                                                            TextFormField(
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
                                                                Radius
                                                                    .circular(
                                                                        7),
                                                              ),
                                                            ),
                                                            hoverColor:
                                                                Colors.red,
                                                            hintText:
                                                                "rest de piémont",
                                                            helperText:
                                                                "rest de piémont",
                                                            labelText:
                                                                "rest de piémont",
                                                          ),
                                                          controller:
                                                              text99,
                                                          inputFormatters: <
                                                              TextInputFormatter>[
                                                            FilteringTextInputFormatter
                                                                .digitsOnly
                                                          ],
                                                          // Only numbers can be entered
                                                          validator:
                                                              (text) {
                                                            if (text ==
                                                                    null ||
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
                                                  focusNode1.requestFocus();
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
                                                          text88.text,
                                                          " 0",
                                                          " 0",
                                                          text99.text,
                                                          num1 *
                                                              99 *
                                                              98 *
                                                              09 *
                                                              07,"1" )
                                                      .then((value) {
                                                    text33.clear();
                                                    text44.clear();
                                                    text55.clear();
                                                    text66.clear();
                                                    text77.clear();
                                                    text88.clear();
                                                    text99.clear();
                                                    Navigator.of(context)
                                                        .pop();
                                                  });
                                                }),
                                            CupertinoButton(
                                                child: Text("Anuler"),
                                                color: Colors.black45,
                                                onPressed: () {
                                                  focusNode1.requestFocus();
                                                  Navigator.of(context)
                                                      .pop();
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
                              icon: Icon(Icons.credit_card)),
                        ),
                        SizedBox(
                          width: MediaQuery.of(context).size.width * 0.02,
                        ),*/
                              AnimatedSwitcher(
                                duration: const Duration(seconds: 1),
                                child: Container(
                                  decoration: const BoxDecoration(
                                      color: Colors.green,
                                      borderRadius:
                                      BorderRadius.all(Radius.circular(30))),
                                  child: IconButton(
                                    onPressed: () {
                                      focusNode1.requestFocus();
                                      showDialog(
                                          context: context,
                                          builder: (_) => AlertDialog(
                                            title: Text(langage2=="Francer"?"Retour un  produit":"إعادة منتوج"),
                                            content: SizedBox(
                                              width: MediaQuery.of(context)
                                                  .size
                                                  .width *
                                                  0.25,
                                              child: TextFormField(
                                                  decoration: InputDecoration(
                                                    hintText: langage2=="Francer"?"enter le code bar de produit":"أدخل الباركود للمنتج",
                                                  ),
                                                  controller: ventedetale,
                                                  onChanged: (text) {
                                                    boucle_rtour:
                                                    for (var i = 0;
                                                    i <=
                                                        ventelist2
                                                            .length -
                                                            1;
                                                    i++) {
                                                      if (ventelist2[i]["codebar"] == text && int.parse(ventelist2[i]['qt']) == 1) {
                                                        try {
                                                          if (ventelist2[i]["codebar"] == text && double.parse(ventelist2[i]['retour']) <= 0 ) {
                                                            setState(() {
                                                              addata("${ventelist2[i]['nomproduit']}(R)", (ventelist2[i]['prixg']), ventelist2[i]['prixt'], ventelist2[i]['prixbene'], ventelist2[i]['id'], ventelist2[i]['codebar'], (i + 1).toString(), userb, typeboytique == "vetement" ? ventelist2[i]['taille'] : "null", ventelist2[i]['codebar'], ventelist2[i]['verssement'], ventelist2[i]['cridi'], ventelist2[i]['prixt'],ventelist2[i]['qt'], ventelist2[i]['prixg2'], ventelist2[i]['prixbene2'])
                                                                  .then(
                                                                      (value) {
                                                                    cri2((ventelist2[i]["idd"]).toString()).then(
                                                                            (value) {
                                                                          ventedetale
                                                                              .clear();

                                                                          Navigator.of(
                                                                              context)
                                                                              .pop();
                                                                        });
                                                                  });
                                                            });
                                                            break boucle_rtour;
                                                          }
                                                        } on Exception catch (e) {
                                                        }

                                                        //;

                                                      }
                                                    }
                                                  }),
                                            ),
                                          ));
                                    },
                                    icon:
                                    const Icon(Icons.settings_backup_restore_sharp),
                                    iconSize:
                                    MediaQuery.of(context).size.width * 0.03,
                                    color: Colors.white,
                                    disabledColor: Colors.green,
                                    tooltip: langage2=="Francer"?"Retour un  produit":"إعادة منتوج",
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: MediaQuery.of(context).size.width * 0.02,
                              ),
                              Container(
                                decoration: const BoxDecoration(
                                    color: Colors.brown,
                                    borderRadius:
                                    BorderRadius.all(Radius.circular(30))),
                                child: IconButton(
                                    tooltip: langage2=="Francer"?"retour un produit  avec date":"إرجاع المنتج مع التاريخ",
                                    iconSize:
                                    MediaQuery.of(context).size.width * 0.03,
                                    color: Colors.white,
                                    onPressed: () {
                                      focusNode1.requestFocus();
                                      setState(() {
                                        getdataclient();

                                        showDialog(
                                            context: context,
                                            builder: (_) => AlertDialog(
                                              content: SizedBox(
                                                height: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                    0.1,
                                                child: TextFormField(
                                                    decoration:
                                                    InputDecoration(
                                                      hintText: langage2=="Francer"?"enter le code bar de bon ":"أدخل الرمز الشريطي للقسيمة",
                                                    ),
                                                    controller: ventedetale,
                                                    onChanged: (text) {

                                                      getventee();
                                                      setState(() {
                                                        list_ricupe_date(text)
                                                            .then((value) {

                                                          if(listbone.isNotEmpty){

                                                            Navigator.of(
                                                                context)
                                                                .pop();
                                                            showDialog(
                                                                context:
                                                                context,
                                                                builder: (_) =>
                                                                    AlertDialog(
                                                                      title: Text(langage2=="Francer"?"Le bon de client":"قسيمة العميل"),
                                                                      content: SizedBox(
                                                                        height:MediaQuery.of(context).size.height*0.9,
                                                                        width: MediaQuery.of(context)
                                                                            .size
                                                                            .width *
                                                                            0.45,
                                                                        child: Column(
                                                                          children: [
                                                                            Row(
                                                                              children: [
                                                                                Expanded( flex: 1,child: Center(
                                                                                  child: Text(langage2=="Francer"?"Produit:":"منتج",style: const TextStyle(
                                                                                      fontSize: 20
                                                                                  ),),
                                                                                )),
                                                                                typeboytique=="vetement"? Expanded(

                                                                                    child: Center(
                                                                                      child: Text(langage2=="Francer"?"Taille:":"الحجم",style: const TextStyle(
                                                                                          fontSize: 20
                                                                                      ),),
                                                                                    )):const Text(""),
                                                                                Expanded(

                                                                                    child: Center(
                                                                                      child: Text(langage2=="Francer"?"Prix T:":"السعر",style: const TextStyle(
                                                                                          fontSize: 20
                                                                                      ),),
                                                                                    )),

                                                                                Expanded(

                                                                                    child: Center(
                                                                                      child: Text(langage2=="Francer"?"D/V:":"الوقت",style: const TextStyle(
                                                                                          fontSize: 20
                                                                                      ),),
                                                                                    )),



                                                                                Expanded( child: Center(

                                                                                  child: Text(langage2=="Francer"?"Opèration:":"عمليات",style: const TextStyle(
                                                                                      fontSize: 20
                                                                                  ),),
                                                                                )),
                                                                              ],
                                                                            ),
                                                                            SizedBox(height: MediaQuery.of(context).size.height*0.02,),
                                                                            const Divider(
                                                                              color: Colors.black,
                                                                            ),
                                                                            Card(
                                                                              elevation: 0,
                                                                              child: SingleChildScrollView(
                                                                                child: SingleChildScrollView(
                                                                                  child: SizedBox(
                                                                                    height:MediaQuery.of(context).size.height*0.4,
                                                                                    child: FutureBuilder(
                                                                                      future:data() ,
                                                                                      builder:(BuildContext context , AsyncSnapshot snapshot){

                                                                                        return  StreamBuilder(stream:Stream.fromFuture(Future((){
                                                                                          return snapshot.data;
                                                                                        })) ,


                                                                                          builder: (context,snapshott){
                                                                                            if(!snapshott.hasData){
                                                                                              return const Text("actve votre exmp ou wapserveur");
                                                                                            }return ListView.builder(
                                                                                              itemCount: listbone.length,
                                                                                              itemBuilder: (context, i) {
                                                                                                return Column(
                                                                                                  children: [
                                                                                                    ListTile(
                                                                                                      title:  Row(
                                                                                                        children: [
                                                                                                          Expanded( flex: 1,child:  Center(
                                                                                                            child: Text((listbone[i]['nomproduit']).toString(),style: const TextStyle(
                                                                                                                fontSize: 20
                                                                                                            ),),
                                                                                                          ),),
                                                                                                          typeboytique=="vetement"?Expanded(
                                                                                                            flex: 1,
                                                                                                            child:   Center(
                                                                                                              child: Text("${listbone[i]['taille']}",style: const TextStyle(
                                                                                                                  fontSize: 20
                                                                                                                  ,
                                                                                                                  color: Colors.black
                                                                                                              ),),
                                                                                                            ),):const Text(""),
                                                                                                          Expanded(

                                                                                                            child:  Center(
                                                                                                              child: Text((listbone[i]['prixt']).toString() ,style: const TextStyle(
                                                                                                                  fontSize: 20
                                                                                                              ),),
                                                                                                            ),),

                                                                                                          Expanded(
                                                                                                            flex: 1,
                                                                                                            child:   Center(
                                                                                                              child: Text("${listbone[i]['date']}",style: const TextStyle(
                                                                                                                  fontSize: 20
                                                                                                                  ,
                                                                                                                  color: Colors.black
                                                                                                              ),),
                                                                                                            ),),




                                                                                                        ],
                                                                                                      ),
                                                                                                      trailing: IconButton(
                                                                                                        onPressed: (){
                                                                                                          if((listbone[i]['date']).toString() == "${DateTime.now().year}-${DateTime.now().month}-${DateTime.now().day}"){
                                                                                                            setState(() {
                                                                                                              cri2((listbone[i]['idd']).toString()).then((value){
                                                                                                                gedata();


                                                                                                                listbone.removeAt(i);



                                                                                                              });

                                                                                                            });
                                                                                                          }
                                                                                                          if((listbone[i]['date']).toString()!="${DateTime.now().year}-${DateTime.now().month}-${DateTime.now().day}"){
                                                                                                            setState((){
                                                                                                              addata("${listbone[i]['nomproduit']}(R)", (listbone[i]['prixg']), listbone[i]['prixt'], listbone[i]['prixbene'], listbone[i]['id'], listbone[i]['codebar'], (i + 1).toString(), userb, typeboytique == "vetement" ? listbone[i]['taille'] : "null", listbone[i]['codebar'], listbone[i]['verssement'], listbone[i]['cridi'], listbone[i]['prixt'], listbone[i]['qt'], listbone[i]['prixg2'],listbone[i]['prixbini2']);
                                                                                                              setState(() {
                                                                                                                cri2((listbone[i]['idd']).toString()).then((value){
                                                                                                                  gedata();


                                                                                                                  listbone.removeAt(i);



                                                                                                                });

                                                                                                              });

                                                                                                            });
                                                                                                          }



                                                                                                        },
                                                                                                        icon: const Icon(
                                                                                                          Icons.delete,
                                                                                                          color: Colors.redAccent,
                                                                                                        ),
                                                                                                      ),




                                                                                                    ),
                                                                                                    const Divider(),
                                                                                                  ],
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
                                                                      ),
                                                                      actions: [
                                                                        SizedBox(
                                                                          width:MediaQuery.of(context).size.width*0.15,
                                                                          child:ElevatedButton(

                                                                            child: Row(
                                                                              children: [


                                                                                Text(langage2=="Francer"?"Print":"طباعة"),
                                                                                const Icon(Icons.print,color:Colors.white)
                                                                              ],
                                                                            ),
                                                                            onPressed: (){
                                                                              listbone.clear();
                                                                              ventedetale.clear();
                                                                              // ventelist2.clear();
                                                                              gedata2();
                                                                              Navigator.of(context).pop();
                                                                              setState(() {
                                                                                focusNode1.requestFocus();
                                                                                ventetest = 0;
                                                                                recupiration.clear();
                                                                                all2 = 0.0;
                                                                                cridi2 = 0.0;
                                                                                qtprod2.clear();
                                                                                gedata2();

                                                                                recupe(text).then((value) {
                                                                                  //print(recupiration);

                                                                                  // print("ssssss");
                                                                                  // print(qtprod2);
                                                                                  // print(r2);
                                                                                  recupecridi(text).then((value) {
                                                                                    //print(cridi2);

                                                                                    if (all2 > 0) {

                                                                                      showDialog(
                                                                                          context: context,
                                                                                          builder: (_) => AlertDialog(
                                                                                            content: SizedBox(
                                                                                              width: MediaQuery.of(context).size.width*0.15,

                                                                                              child: typeboytique == "vetement"
                                                                                                  ? codebou(widget.boutique, all2, recupiration,(all2 - cridi2) == all2 ? 0.0 : (all2 - cridi2), cridi2, name2, prenom, num, int.parse(text))
                                                                                                  : code(widget.boutique, all2, recupiration, (all2 - cridi2) == all2 ? 0.0 : (all2 - cridi2), cridi2, name2, prenom, num, int.parse(text)),
                                                                                            ),
                                                                                            actions: [
                                                                                              CupertinoButton(
                                                                                                  color: Colors.red,
                                                                                                  onPressed: () {
                                                                                                    setState(() {
                                                                                                      ventetest = 0;
                                                                                                      recupiration.clear();
                                                                                                      all2 = 0.0;
                                                                                                      cridi2 = 0.0;
                                                                                                      qtprod2.clear();
                                                                                                      ventelist2.clear();
                                                                                                      gedata2();
                                                                                                      ventedetale.clear();
                                                                                                      focusNode1
                                                                                                          .requestFocus();
                                                                                                      focusNode2
                                                                                                          .requestFocus();
                                                                                                      Navigator.of(context)
                                                                                                          .pop();
                                                                                                    });
                                                                                                  },
                                                                                                  child: Text(langage2=="Francer"?"ok":"نعم"))
                                                                                            ],
                                                                                          ));
                                                                                    }
                                                                                  });

                                                                                });
                                                                              });

                                                                            },

                                                                          ),
                                                                        ),
                                                                        SizedBox(
                                                                          width:MediaQuery.of(context).size.width*0.15,
                                                                          child: ElevatedButton(
                                                                            child: Text(langage2=="Francer"?"ok":"نعم"),
                                                                            onPressed: (){
                                                                              listbone.clear();
                                                                              ventedetale.clear();
                                                                              Navigator.of(
                                                                                  context)
                                                                                  .pop();

                                                                            },

                                                                          ),
                                                                        ),

                                                                      ],
                                                                    ));
                                                          }
                                                        });
                                                      });
                                                    }),
                                              ),
                                            ));
                                      });
                                    },
                                    icon: const Icon(Icons.date_range)),
                              ),
                              SizedBox(
                                width: MediaQuery.of(context).size.width * 0.02,
                              ),
                              Container(
                                decoration: const BoxDecoration(
                                    color: Colors.teal,
                                    borderRadius:
                                    BorderRadius.all(Radius.circular(30))),
                                child: IconButton(
                                    tooltip: langage2=="Francer"?"Problème":"عيب في المنتوج",
                                    iconSize:
                                    MediaQuery.of(context).size.width * 0.03,
                                    color: Colors.white,
                                    onPressed: () {
                                      focusNode1.requestFocus();
                                      setState(() {
                                        getdataclient();
                                        showDialog(
                                            context: context,
                                            builder: (_) => AlertDialog(
                                              content: SizedBox(
                                                height: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                    0.1,
                                                child: TextFormField(
                                                    decoration:
                                                    InputDecoration(
                                                      hintText:
                                                      langage2=="Francer"?"enter le code bar de produit":"أدخل الرمز الشريطي للمنتج",
                                                    ),
                                                    controller: ventedetale,
                                                    onChanged: (text) {
                                                      ventetest = 0;
                                                      for (var i = 0;
                                                      i <=
                                                          test.length - 1;
                                                      i++) {
                                                        try {
                                                          if (test[i][
                                                          "codebar"] ==
                                                              text) {
                                                            while (ventetest <
                                                                1) {
                                                              addretour(
                                                                  test[i][
                                                                  "nomproduit"],
                                                                  test[i][
                                                                  "codebar"],
                                                                  test[i][
                                                                  "prixg"],
                                                                  test[i][
                                                                  "nomfornuseur"])
                                                                  .then(
                                                                      (value) {
                                                                    ventedetale
                                                                        .clear();
                                                                    Navigator.of(
                                                                        context)
                                                                        .pop();
                                                                  });
                                                              // print(ventelist2[i]["idd"]);
                                                              ventetest++;
                                                            }
                                                          }
                                                        } on Exception catch (e) {
                                                        }

                                                        //;

                                                      }
                                                    }),
                                              ),
                                            ));
                                      });
                                    },
                                    icon: const Icon(Icons.sync_problem)),
                              ),
                              SizedBox(
                                width: MediaQuery.of(context).size.width * 0.02,
                              ),

                              SizedBox(
                                width: MediaQuery.of(context).size.width * 0.02,
                              ),
                              Container(
                                decoration: const BoxDecoration(
                                    color: Colors.blue,
                                    borderRadius:
                                    BorderRadius.all(Radius.circular(30))),
                                child: IconButton(
                                    tooltip:langage2=="Francer"? "Vente Cleint":"الزباء",
                                    iconSize:
                                    MediaQuery.of(context).size.width * 0.03,
                                    color: Colors.white,
                                    onPressed: () {
                                      focusNode1.requestFocus();
                                      setState(() {
                                        getdataclient();
                                        showDialog(
                                            context: context,
                                            builder: (_) => AlertDialog(
                                              content: SizedBox(
                                                width: MediaQuery.of(context)
                                                    .size
                                                    .width *
                                                    0.25,
                                                child: SingleChildScrollView(
                                                  child: Form(
                                                    child: Column(
                                                      children: [
                                                        SizedBox(
                                                          width: MediaQuery.of(
                                                              context)
                                                              .size
                                                              .width *
                                                              0.02,
                                                        ),
                                                        SizedBox(
                                                            width: MediaQuery.of(
                                                                context)
                                                                .size
                                                                .width *
                                                                0.2,
                                                            child:
                                                            TypeAheadField<
                                                                user>(
                                                              textFieldConfiguration: TextFieldConfiguration(
                                                                  decoration: InputDecoration(
                                                                      prefixIcon:
                                                                      const Icon(Icons
                                                                          .search),
                                                                      hintText:langage2=="Francer"? "Le Numèro de Telephone":"رقم الهاتف")),
                                                              suggestionsCallback:
                                                              userData
                                                                  .getuser,
                                                              itemBuilder:
                                                                  (context,
                                                                  user?
                                                                  suggestion) {
                                                                final user =
                                                                suggestion!;
                                                                return ListTile(
                                                                  title: Row(
                                                                    children: [
                                                                      Text(
                                                                          langage2=="Francer"?"nom:${user.name}   ":"${user.name}الإسم"),
                                                                    ],
                                                                  ),
                                                                  subtitle:
                                                                  Text(user
                                                                      .telephone),
                                                                );
                                                              },
                                                              onSuggestionSelected:
                                                                  (user?
                                                              suggestion) {
                                                                final user = suggestion!;
                                                                setState(() {
                                                                  for (int i = 0; i <= Clinet.length - 1; i++) {
                                                                    if (user.telephone ==Clinet[i]["numtelephone"]) {
                                                                      nom = Clinet[i]["nom"];
                                                                      telephone = Clinet[i]["numtelephone"];
                                                                      Navigator.of(context).pop();
                                                                    }
                                                                  }
                                                                  setState(() {
                                                                    setState(() {
                                                                      focusNode1.requestFocus();
                                                                      getventee();
                                                                      if (element2.isNotEmpty) {
                                                                        setState(() {
                                                                          for (var i = 0; i <= element2.length - 1; i++) {
                                                                            addata(nom_de_produit[i]['nomproduit'], nom_de_produit[i]['prixg'], nom_de_produit[i]['prixt'], nom_de_produit[i]['priixbini'], nom_de_produit[i]['id'], nom_de_produit[i]['codebar'], (i + 1).toString(), userb, typeboytique == "vetement" ? nom_de_produit[i]['taille'] : "null",
                                                                                (num1 * 99 * 98 * 9 * 7).toString(), nom_de_produit[i]['verssement'], element2[i]['cridi'], "0",nom_de_produit[i]['qt'], nom_de_produit[i]['prixg2'], nom_de_produit[i]['prixbini2']);
                                                                            if (testcnx == "oki") {
                                                                              setState(() {
                                                                                cloud(nom_de_produit[i]['nomproduit'], nom_de_produit[i]['prixg'], nom_de_produit[i]['prixt'], nom_de_produit[i]['priixbini'], nom_de_produit[i]['id'], nom_de_produit[i]['codebar'], (i + 1).toString(), userb, typeboytique == "vetement" ? element2[i]['taille'] : "null");
                                                                              });
                                                                              if (listnomenvoi.isNotEmpty) {
                                                                                for (var s = 0;
                                                                                s <=
                                                                                    listnomenvoi.length - 1;
                                                                                s++) {
                                                                                  cloud(
                                                                                      listnomenvoi[i]
                                                                                      ['nomproduit'],
                                                                                      listnomenvoi[i]['prixg'],
                                                                                      listnomenvoi[i]['prixt'],
                                                                                      listnomenvoi[i]
                                                                                      ['priixbini'],
                                                                                      listnomenvoi[i]['id'],
                                                                                      listnomenvoi[i]
                                                                                      ['codebar'],
                                                                                      (i + 1).toString(),
                                                                                      userb,
                                                                                      typeboytique == "vetement"
                                                                                          ? element2[i]
                                                                                      ['taille']
                                                                                          : "null");
                                                                                }
                                                                              }
                                                                              datavente.clear();
                                                                            }
                                                                            if (testcnx == "notoki") {
                                                                              listnomenvoi.add(element2[i]);
                                                                            }
                                                                            datavente.clear();

                                                                          }

                                                                        });
                                                                      } else {
                                                                        setState(() {
                                                                          all = 0;
                                                                          sub = 0;
                                                                          element2.clear();
                                                                          element.clear();
                                                                          r = 0;
                                                                          qtprod.clear();
                                                                          crid = 0;
                                                                          rest = 0;
                                                                        });
                                                                      }
                                                                    });
                                                                    /* showDialog(
                                    context: context,
                                    builder: (_) => AlertDialog(
                                          content: typeboytique ==
                                                  "vetement"
                                              ? codebou(
                                                  widget.boutique,
                                                  all,
                                                  qtprod,
                                                  (all - crid) == all
                                                      ? 0.0
                                                      : (all - crid),
                                                  crid,
                                                  name,
                                                  prenom,
                                                  num,
                                                  num1 * 99 * 98 * 09 * 07)
                                              : code(
                                                  widget.boutique,
                                                  all,
                                                  qtprod,
                                                  (all - crid) == all
                                                      ? 0.0
                                                      : (all - crid),
                                                  crid,
                                                  name,
                                                  prenom,
                                                  num,
                                                  num1 * 99 * 98 * 09 * 07),
                                          actions: [
                                            CupertinoButton(
                                                child: Text("vente"),
                                                color: Colors.amber,
                                                onPressed: () {
                                                  setState(() {
                                                    focusNode1
                                                        .requestFocus();
                                                    getventee();
                                                    element2.clear();
                                                    element.clear();
                                                    r = 0;
                                                    qtprod.clear();
                                                    all = 0;
                                                    crid = 0;
                                                    print("test");
                                                    Navigator.of(context)
                                                        .pop();
                                                  });
                                                })
                                          ],
                                        ));*/
                                                                    if(typeboytique == "vetement"){

                                                                      bon_de_vente_avec_taille().then((value){
                                                                        setState(() {

                                                                          getventee();
                                                                          testbuton= "true";
                                                                          element2.clear();
                                                                          element.clear();
                                                                          r = 0;
                                                                          qtprod.clear();
                                                                          all = 0;
                                                                          crid = 0;

                                                                          focusNode1.requestFocus();
                                                                        });
                                                                      });

                                                                    }
                                                                    if(typeboytique != "vetement"){

                                                                      bon_de_vente_sans_taille().then((value){
                                                                        setState(() {
                                                                          testbuton= "true";
                                                                          getventee();
                                                                          element2.clear();
                                                                          element.clear();
                                                                          all = 0;
                                                                          crid = 0;

                                                                          focusNode1.requestFocus();
                                                                          focusNode2.requestFocus();
                                                                        });
                                                                      });

                                                                    }
                                                                  });
                                                                });
                                                              },
                                                            )),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ));
                                      });
                                    },
                                    icon: const Icon(Icons.account_circle_rounded)),
                              ),
                              SizedBox(
                                width: MediaQuery.of(context).size.width * 0.02,
                              ),
                              Container(
                                decoration: const BoxDecoration(
                                    color: Colors.deepPurple,
                                    borderRadius:
                                    BorderRadius.all(Radius.circular(30))),
                                child: IconButton(
                                    tooltip: langage2=="Francer"?"Manuellemrnt":"إضافة يدوية",
                                    iconSize:
                                    MediaQuery.of(context).size.width * 0.03,
                                    color: Colors.white,
                                    onPressed: () {
                                      focusNode1.requestFocus();
                                      setState(() {
                                        getboutiquelist();
                                        listitem = choix;
                                        showDialog(
                                            context: context,
                                            builder: (_) => AlertDialog(
                                              content: Column(
                                                children: [
                                                  Row(
                                                    children: [
                                                      DropdownButton(
                                                        hint:langage2=="Francer"? const Text("choix"):const Text("خيرات"),
                                                        icon: const Icon(Icons
                                                            .arrow_downward),
                                                        iconSize: 20,
                                                        elevation: 16,
                                                        style: const TextStyle(
                                                            color: Colors
                                                                .black,
                                                            fontSize: 20),
                                                        underline:
                                                        Container(
                                                          height: 4,
                                                          color: Colors
                                                              .deepOrange,
                                                        ),
                                                        value: valuechose,
                                                        onChanged:
                                                            (newValue) {
                                                          setState(() {
                                                            valuechose =
                                                            newValue!;
                                                          });
                                                        },
                                                        items: listitem
                                                            .map((vla) {
                                                          return DropdownMenuItem(
                                                            value: vla,
                                                            child:
                                                            Text(vla),
                                                          );
                                                        }).toList(),
                                                      ),
                                                      const SizedBox(
                                                        width: 10,
                                                      ),
                                                      StreamBuilder(
                                                        stream: Stream
                                                            .fromFuture(
                                                            Future(
                                                                    () {
                                                                  return tootal;
                                                                })),
                                                        builder: (context,
                                                            snapshot) {
                                                          if (!snapshot
                                                              .hasData) {
                                                            return const CircularProgressIndicator();
                                                          }
                                                          return Container(
                                                            decoration:
                                                            const BoxDecoration(
                                                              borderRadius:
                                                              BorderRadius.all(
                                                                  Radius.circular(20)),
                                                            ),
                                                            child: Center(
                                                                child:
                                                                Row(
                                                                  children: [
                                                                    Text(
                                                                      " :$valuechose",
                                                                      style:
                                                                      const TextStyle(
                                                                        fontSize:
                                                                        20,
                                                                      ),
                                                                    ),
                                                                  ],
                                                                )),
                                                          );
                                                        },
                                                      )
                                                    ],
                                                  ),
                                                  SizedBox(
                                                    width:
                                                    MediaQuery.of(context)
                                                        .size
                                                        .width *
                                                        0.15,
                                                    child: TextFormField(
                                                      onTap: () {
                                                        setState(() {
                                                          valuechose =
                                                              valuechose;
                                                        });
                                                      },
                                                      controller: text31,
                                                      decoration:
                                                      InputDecoration(
                                                        focusColor:
                                                        Colors.red,
                                                        fillColor: Colors.red,
                                                        icon: const Icon(
                                                          Icons
                                                              .monetization_on_sharp,
                                                        ),
                                                        border:
                                                        const OutlineInputBorder(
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
                                                        langage2=="Francer"? "sans bénéfice":"بدون فائدة",
                                                        helperText:
                                                        langage2=="Francer"? "sans bénéfice":"بدون فائدة",
                                                        labelText:
                                                        langage2=="Francer"? "sans bénéfice":"بدون فائدة",
                                                      ),
                                                      inputFormatters: <
                                                          TextInputFormatter>[
                                                        FilteringTextInputFormatter
                                                            .digitsOnly
                                                      ], // Only numbers can be entered
                                                    ),
                                                  ),
                                                  SizedBox(
                                                    height:
                                                    MediaQuery.of(context)
                                                        .size
                                                        .height *
                                                        0.01,
                                                  ),
                                                  SizedBox(
                                                    width:
                                                    MediaQuery.of(context)
                                                        .size
                                                        .width *
                                                        0.15,
                                                    child: TextFormField(
                                                      controller: text4,
                                                      decoration:
                                                      InputDecoration(
                                                        focusColor:
                                                        Colors.red,
                                                        fillColor: Colors.red,
                                                        icon: const Icon(
                                                          Icons
                                                              .monetization_on_sharp,
                                                        ),
                                                        border:
                                                        const OutlineInputBorder(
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
                                                        langage2=="Francer"? "avec bénéfice":"مع فائدة",
                                                        helperText:
                                                        langage2=="Francer"? "avec bénéfice":"مع فائدة",
                                                        labelText:
                                                        langage2=="Francer"? "avec bénéfice":"مع فائدة",
                                                      ),
                                                      inputFormatters: <
                                                          TextInputFormatter>[
                                                        FilteringTextInputFormatter
                                                            .digitsOnly
                                                      ], // Only numbers can be entered
                                                    ),
                                                  ),
                                                  SizedBox(
                                                    height:
                                                    MediaQuery.of(context)
                                                        .size
                                                        .height *
                                                        0.01,
                                                  ),
                                                ],
                                              ),
                                              actions: [
                                                CupertinoButton(
                                                  onPressed: () {
                                                    focusNode1.requestFocus();
                                                    setState(() {
                                                      addata(valuechose, text31.text, text4.text, (int.parse(text4.text) - int.parse(text31.text)).toString(),"0", "0", "0", "0", "0", "0", "0", "0", "0", "1","0","0").then((value) {
                                                        text5.clear();
                                                        text31.clear();
                                                        text4.clear();
                                                        Navigator.of(context).pop();
                                                      });
                                                      /*addataaa(valuechose, text31.text, text4.text, "0", "0").then((value) {
                                                      text5.clear();
                                                      text31.clear();
                                                      text4.clear();
                                                    });*/
                                                    });
                                                  },
                                                  color: Colors.red,
                                                  child: Text(langage2=="Francer"?"Manuelle":"إضافة يدوية"),
                                                )
                                              ],
                                            ));
                                      });
                                    },
                                    icon: const Icon(Icons.playlist_add)),
                              ),
                              SizedBox(
                                width: MediaQuery.of(context).size.width * 0.02,
                              ),
                            ],
                          ),
                          SizedBox(
                            height: MediaQuery.of(context).size.height * 0.02,
                          ),

                          Container(
                            width: MediaQuery.of(context).size.width * 0.77,
                            height: MediaQuery.of(context).size.height * 0.09,

                            child: Card(
                              color: Color.fromRGBO(reed, greeen, bluee, alphaa),
                              elevation: 10,
                              shape: const RoundedRectangleBorder(
                                  borderRadius: BorderRadius.all(Radius.circular(20))),
                              child: Container(
                                child: Row(
                                  children: [
                                    StreamBuilder(
                                      stream: Stream.fromFuture(Future(() {
                                        return tootal;
                                      })),
                                      builder: (context, snapshot) {
                                        if (!snapshot.hasData) {
                                          return const CircularProgressIndicator();
                                        }
                                        return Container(
                                          decoration: BoxDecoration(
                                            borderRadius:
                                            const BorderRadius.all(Radius.circular(20)),
                                            color:
                                            Color.fromRGBO(reed, greeen, bluee, alphaa),
                                          ),
                                          child: Center(
                                              child: Row(
                                                children: [
                                                  Text(langage2=="Francer"?" Total:${all.toStringAsFixed(2)}DA ":"المجموع ${all.toStringAsFixed(2)} دج" ,
                                                    style: const TextStyle(
                                                        fontSize: 35, color: Colors.white),
                                                  ),
                                                  Text(langage2=="Francer"?"    Crèdit:${crid.toStringAsFixed(2)}DA ":"     الباقي: ${crid.toStringAsFixed(2)}دج ",
                                                    style: const TextStyle(
                                                        fontSize: 35, color: Colors.white),
                                                  ),
                                                ],
                                              )),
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
                    ),
                  )
                ],
              )),
        ),
      ));
}
