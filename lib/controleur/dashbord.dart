import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:firedart/firestore/firestore.dart';
import 'package:firedart/firestore/models.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';


class DashController extends GetxController {
  // ==================== Variables ====================
  var random = Random();
  var valuechose;
  String? selectedid;
  var telephone, telephonee, userb, mott;
  var codebar;
  var existe = "yes";
  var boutique;
  var verssement = 0;
  var cridit = 0;
  var sommestockkk = 0;
  var rest = 0.0.obs;
  var crid = 0.0.obs;
  var all = 0.0.obs;
  var tootal;
  var responsebody;
  late List test =[] ;
  late List testt;
  late Future result;
  late List element2;
  late List element = [];

  var somme;
  var nom = "client";


  var prixggg, prixttt, nomproduittt, priixbiniii, codebarrr;
  var r = 0, r1 = 0, r2 = 0;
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

  late List choix = [];

  var typeboytique;
  var uservende;

  int val_radio = 1;
  var val_switch1 = true;
  var val_switch2 = false;
  var val_switch3 = false;
  var nembre_de_produit = 0;
  // ==================== Lists ====================
  List listitem = [];
  List cridilist = [];
  List Clinet = [];
  List venteau = [];
  List list_att = [];
  List nom_de_produit = [];

  List ventelist2 = [];
  List datavente = [];
  List listbone = [];


  // ==================== Controllers ====================


  // ==================== Init ====================
  @override
  void onInit() {
    super.onInit();
    getmotdepass();
    focusNode1.requestFocus();
    focusNode2.requestFocus();





    getall();
    gedata();
    crididata();
    getdataclient();
    gedataaa();
    getlistcridi();
    gedata2();
    getventee();


    getboutique();
    getmotdepass();


    tootal = 0.0;

    fil = venteau;

      getmotdepass();

    // TODO: implement initState
    Timer.periodic(const Duration(seconds: 1), (temer) {
      if (_timeday.minute != TimeOfDay.now().minute) {

        _timeday = TimeOfDay.now();

      }
    });
  }

  // ==================== SharedPreferences ====================
  Future getmotdepass() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    mott = prefs.getString("motdepass");
    telephone = prefs.getString("telephone");
    telephonee = prefs.getString("ppp");
    userb = prefs.getString("user");
    print("mon telephone $telephone");
  }

  // ==================== API Calls ====================
  Future<List> getlistcridi() async {
    var response = await http.get(Uri.parse("http://localhost/jam3iya/crid1.php"));
    cridilist = jsonDecode(response.body);
    return cridilist;
  }

  Future<List> getdataclient() async {
    var response = await http.get(Uri.parse("http://localhost/jam3iya/getclient.php"));
    Clinet = jsonDecode(response.body);
    return Clinet;
  }

  Future<List> getdata() async {
    var response = await http.get(Uri.parse("http://localhost/jam3iya/vent.php"));
    venteau = jsonDecode(response.body);
    return venteau;
  }

  Future<List> crididata() async {
    var response = await http.get(Uri.parse("http://localhost/jam3iya/vessale.php"));
    testt = jsonDecode(response.body);
    return testt;
  }

  Future<List> gedata() async {
    var response = await http.get(Uri.parse("http://localhost/jam3iya/vessale.php"));
    testt = jsonDecode(response.body);
    return testt;
  }

  Future<List> gedataaa() async {
    var response = await http.get(Uri.parse("http://localhost/jam3iya/crid1.php"));
    testt = jsonDecode(response.body);
    return testt;
  }

  Future<List> gedata2() async {
    var response = await http.get(Uri.parse("http://localhost/jam3iya/venteh.php"));
    ventelist2 = jsonDecode(response.body);
    return ventelist2;
  }

  // ==================== Firestore ====================


  // ==================== Sale Logic ====================
  Future verification_de_produit_vente(int i) async {
    for (var ti = 0; ti < nom_de_produit.length; ti++) {
      if (nom_de_produit[ti]["codebar"] == testt[i]["codebar"]) {
        existe = "no";
        return;
      }
    }
    existe = "yes";
  }

  Future data() async {
    all.value = 0;
    for (var item in nom_de_produit) {
      all.value += int.parse(item["prixt"]) * int.parse(item["qt"]);
    }
    return nom_de_produit;
  }

  Future lire() async {
    codebar = text00.text;
  }

  Future adddata() async {
    int randomNumber = random.nextInt(1000);
    await http.post(Uri.parse("http://localhost/jam3iya/vented.php"), body: {
      "id": text00.text,
    });
  }

  Future<String> addata(codebar) async {
    final response = await http.post(
      Uri.parse("http://localhost/jam3iya/advente.php"),
      body: {
        "codebar": codebar,
      },
    );

    if (response.statusCode == 200) {
      if (response.body.contains("not exist")) {
        Get.snackbar(
          "Product Not Found",
          "This product ID was not found in vente table.",
          backgroundColor: const Color(0xFFE57373),
          colorText: const Color(0xFFFFFFFF),
          snackPosition: SnackPosition.BOTTOM,
          duration: const Duration(seconds: 3),
        );    return "Product not found in vente";
      } else {
        Get.snackbar(
          "Success",
          response.body,
          backgroundColor: const Color(0xFF81C784),
          colorText: const Color(0xFFFFFFFF),
          snackPosition: SnackPosition.BOTTOM,
          duration: const Duration(seconds: 3),
        );
        return response.body;
      }
    } else {
      return "Server error: ${response.statusCode}";
    }
  }

  Future addataaa(var text1, text2, text3, text5, text6) async {
    await http.post(Uri.parse("http://localhost/jam3iya/advente.php"), body: {
      "id": text5,
      "nomproduit": text1,
      "prixg": text2,
      "prixt": text3,
      "priixbini": (int.parse(text4.text) - int.parse(text31.text)).toString(),
      "codebar": text6,
      "time": DateFormat.yMMMEd().format(DateTime.now()),
    });
  }

  Future addataa(var text1, text2, text3, text4, text5, text6, text7) async {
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

  Future addataclient(var text1, text2, text3, text4, text5, text6, text7, text8) async {
    await http.post(Uri.parse("http://localhost/jam3iya/addventeclient.php"), body: {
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

  Future addretour(var text1, text2, text3, text4) async {
    await http.post(Uri.parse("http://localhost/jam3iya/retourstock.php"), body: {
      "nomproduit": text1,
      "codebar": text2,
      "prixg": text3,
      "nomfornuseur": text4,
    });
  }

  Future cri(nom, prenom, prixt, cridi, numbon) async {
    await http.post(Uri.parse("http://localhost/jam3iya/cridi.php"), body: {
      "nom": nom,
      "prenom": prenom,
      "prixt": prixt,
      "cridi": cridi,
      "numbon": numbon,
    });
  }

  Future list_ricupe_date(text1) async {
    listbone.clear();
    for (var item in datavente) {
      if (item["numbon"] == text1) {
        listbone.add(item);
      }
    }
  }
  var logd;

  int date = 0;
  var stock_total;
  var NIF;
  var SIF;
  var adrasse;
  var RCN;
  var langage2;
  getboutique() async {
    SharedPreferences boutiquee = await SharedPreferences.getInstance();
    boutique = boutiquee.getString("boutique");
    SharedPreferences stock_to = await SharedPreferences.getInstance();
    stock_total = stock_to.getInt("stock");

    SharedPreferences logo = await SharedPreferences.getInstance();
    logd = logo.getString("logo");

    SharedPreferences langage = await SharedPreferences.getInstance();
    langage2 = langage.getString("langage");

    SharedPreferences datee = await SharedPreferences.getInstance();
    date = datee.getInt("date") as int;
    SharedPreferences SI = await SharedPreferences.getInstance();
    SIF = SI.getString("SIF");
    SharedPreferences FI = await SharedPreferences.getInstance();
    NIF = FI.getString("NIF");
    SharedPreferences adr = await SharedPreferences.getInstance();
    adrasse = adr.getString("adrasse");
    SharedPreferences RC = await SharedPreferences.getInstance();
    RCN = RC.getString("RCN");
  }

  double alphaa = 100;
  var bluee = 12;
  var greeen = 142;
  var reed = 240;

  Future<void> getventee() async {
    try {
      var response = await http.get(Uri.parse("http://localhost/jam3iya/venteh.php"));

      if (response.statusCode == 200) {
        var responsebody = jsonDecode(response.body);
        datavente = responsebody;


      } else {
        // Handle HTTP error status codes here if needed
        print("HTTP Error: ${response.statusCode}");
      }
    } catch (e) {
      // Handle other exceptions that may occur
      print("Error while fetching data: $e");
    }
  }

  late List reste = [];
  late List reste2 = [];
  var ress = 0;
  var tour = 0;
  var sommestockk = 0;

  Future cal2() async {
    for (int j = 0; j <= test.length - 1; j++) {
      if ((int.parse("${DateFormat("MM").format(DateTime.now())}") + date) >
          12) {
        date =
            (int.parse("${DateFormat("MM").format(DateTime.now())}") + date) -
                12;
        if (test[j]["exp"] ==
            '${int.parse(DateFormat("yyyy").format(DateTime.now())) + 1}-${date}-${DateFormat("dd").format(DateTime.now())}') {
          reste2.add(test[j]);
        }
      } else {
        if (test[j]["exp"] ==
            '${DateFormat("yyyy").format(DateTime.now())}-${int.parse("${DateFormat("MM").format(DateTime.now())}") + date}-${DateFormat("dd").format(DateTime.now())}') {
          reste2.add(test[j]);
        }
      }
    }
  }

  Future calcule() async {
    for (int j = 0; j <= test.length - 1; j++) {
      // print("je suis test"+(test[j]).toString());
      for (int i = 0; i <= datavente.length - 1; i++) {
        //print("je suis vente"+(datavente[i]).toString());
        if (datavente[i]["codebar"] == test[j]["codebar"]&& test[j]["codebar"]=="treu" ) {
          sommestockk = sommestockk + 1;
        }
      }
      if (sommestockk <= (int.parse(test[j]["stock"]) - stock_total)) {

          reste.add(test[j]);

      }

      sommestockk = 0;
    }
  }

  getall() async {
    SharedPreferences aplpha = await SharedPreferences.getInstance();
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('type_de_recherche', 'nom');

      alphaa = aplpha.getDouble("alpha")!;

      bluee = aplpha.getInt("blue")!;

      reed = aplpha.getInt("red")!;

      greeen = aplpha.getInt("green")!;


  }

  var _timeday = TimeOfDay.now();
  var testcnx = "ok";



  FocusNode focusNode1 = FocusNode();
  FocusNode focusNode2 = FocusNode();

  String itemselected2 = "nomproduit";
  late List fil = [];
  Future filter_list(val) async {
    late List resalt = [];
    if (val.isEmpty) {
      resalt = venteau;
      print("i here 1");
    } else {
      print("i here 2");
      resalt = venteau
          .where((user) =>
          user["$itemselected2"].toLowerCase().contains(val.toLowerCase()))
          .toList();
    }

      fil = resalt;

  }


  @override


  late List listnomenvoi = [];
  var num1 = 0;




  Future numbre() async {
    num1 = (int.parse("${DateTime.now().year}") *
        int.parse("${DateTime.now().month}") *
        int.parse("${DateTime.now().day}") *
        int.parse("${DateTime.now().minute}") *
        int.parse('${DateTime.now().second}') *
        int.parse('${DateTime.now().hour}'));
  }

  int j = 0;

  var sub = 0.obs;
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

  late List qtprod = [];
  late List qtprod2 = [];





  late StreamSubscription _connectivitySubscription;

  TextEditingController text0000 = TextEditingController();
  TextEditingController NIF1 = TextEditingController();
  TextEditingController SIF1 = TextEditingController();
  TextEditingController adrasse1 = TextEditingController();
  TextEditingController RCN1 = TextEditingController();
  TextEditingController text3300 = TextEditingController();
  TextEditingController text4400 = TextEditingController();
  TextEditingController ventedetale = TextEditingController();
  final formkey00 = GlobalKey<FormState>();

  Future adddataaclient() async {
    var response = await http
        .post(Uri.parse("http://localhost/jam3iya/addclient.php"), body: {
      "nom": text0000.text,
      "telephone": text3300.text,
      "NIF": NIF1.text,
      "NIS": SIF1.text,
      "RCN": RCN1.text,
      "adrasse": adrasse1.text,
    });
    print(adrasse1);
  }

  late List recupiration = [];
  var all2 = 0.0;
  var cridi2 = 0.0;

  Future recupe(text1) async {
    gedata2();

    for (var i = 0; i <= ventelist2.length - 1; i++) {
      try {
        if (ventelist2[i]["numbon"] == text1) {
          all2 = (double.parse(ventelist2[i]["prixt"]) *
              double.parse(ventelist2[i]["qt"])) +
              all2;
          recupiration.add(ventelist2[i]);
        }
      } on Exception catch (e) {}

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
      } on Exception catch (e) {}

      //;
    }
  }

  var ent = false;

  dnx() async {
    SharedPreferences mot = await SharedPreferences.getInstance();
    mot.setString("motdepass", "no");
  }

  double somme_fact = 0.0;
  double credit_somme = 0.0;
  double verssment_somme = 0.0;
  var num_bon;
  Future print_facture(num_facture) async {
    somme_fact = 0.0;
    credit_somme = 0.0;
    verssment_somme = 0.0;
    list_att.clear();
    for (var i = 0; i <= venteau.length - 1; i++) {
      num_bon = num_facture;
      if (venteau[i]["numbon"] == num_facture) {
        list_att.add(venteau[i]);
        somme_fact = somme_fact + double.parse(venteau[i]["prixt"]);
        credit_somme = credit_somme + double.parse(venteau[i]["cridi"]);
        verssment_somme =
            verssment_somme + double.parse(venteau[i]["verssement"]);
      }
    }
  }

  validetaile() {
    if (typeboytique == "vetement") {

        element2[element2.length - 1]["taille"] = taille.text;
        taille.clear();
        Get.back();

    }
  }
  var ventetest = 0;
  getboutiquelist() async {
    SharedPreferences lit = await SharedPreferences.getInstance();
    typeboytique = lit.getString("typedeboutique")!;
    print("");
  }
  var testbuton = "true";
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
      "telephone": telephone,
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

    });
  }
  Future cri2(nom) async {
    var response = await http
        .post(Uri.parse("http://localhost/jam3iya/retour.php"), body: {
      "nom": nom,
    });
  }
  var u = 0;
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

    });
  }
  void openNewWindow() {
    final path = Uri.directory(
        'C:/Users/lyamine/StudioProjects/sdb_getion/lib/all/enter.dart')
        .toFilePath();
    final exePath = Platform.resolvedExecutable;
    final arg = '--enable-experiment=ffi';
    Process.run(exePath, [arg, path]);
  }
}
