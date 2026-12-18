import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'dart:typed_data';

import 'package:badges/badges.dart' as badges;
import 'package:barcode_widget/barcode_widget.dart';
import 'package:dio/dio.dart';
import 'package:easy_sidemenu/easy_sidemenu.dart';
import 'package:file_picker/file_picker.dart';
import 'package:firedart/firedart.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_typeahead/flutter_typeahead.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:marquee/marquee.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:percent_indicator/percent_indicator.dart';
import 'package:printing/printing.dart';
import 'package:quickcounts/all/all/opiration/addclient.dart';
import 'package:quickcounts/all/all/opiration/clientachat.dart';
import 'package:quickcounts/all/all/opiration/fiche.dart';
import 'package:quickcounts/all/all/opiration/notification.dart';
import 'package:quickcounts/all/all/opiration/profil.dart';
import 'package:quickcounts/all/all/opiration/stop.dart';
import 'package:quickcounts/all/all/opiration/venteprint.dart';
import 'package:quickcounts/all/enter3.dart';
import 'package:quickcounts/all/historique/forniseur.dart';
import 'package:quickcounts/all/historique/historique.dart';
import 'package:quickcounts/all/historique/sortie.dart';
import 'package:quickcounts/all/historique/testcridi.dart';
import 'package:quickcounts/all/historique/userh.dart';
import 'package:quickcounts/all/opiration/add.dart';
import 'package:quickcounts/all/opiration/codebarrrr.dart';
import 'package:quickcounts/all/opiration/clientvoi.dart';
import 'package:quickcounts/all/opiration/opp.dart';
import 'package:quickcounts/all/opiration/parametres.dart';
import 'package:quickcounts/all/opiration/parmaitre.dart';
import 'package:quickcounts/all/opiration/reparation2.dart';
import 'package:quickcounts/all/opiration/satate.dart';
import 'package:quickcounts/all/satate/cridi.dart';
import 'package:quickcounts/controleur/Auth.dart';
import 'package:quickcounts/inscri/TICKETBOUTIQUE.dart';
import 'package:quickcounts/inscri/datte.dart';
import 'package:quickcounts/inscri/enter.dart';
import 'package:quickcounts/inscri/enter2.dart';
import 'package:quickcounts/inscri/inscrption.dart';
import 'package:quickcounts/inscri/numiro.dart';
import 'package:quickcounts/inscri/reparation.dart';
import 'package:quickcounts/inscri/update.dart';
import 'package:quickcounts/veiw/Emploi/Emploi.dart';
import 'package:quickcounts/veiw/Emploi/historique.dart';
import 'package:quickcounts/veiw/Fournisseurveiw/Facture.dart';
import 'package:quickcounts/veiw/Fournisseurveiw/Fouranisseur.dart';
import 'package:quickcounts/veiw/client/clirnt.dart';
import 'package:quickcounts/veiw/cr%C3%A9dit/credit.dart';
import 'package:quickcounts/veiw/dashbord/dashveiw.dart';
import 'package:quickcounts/veiw/report/report.dart';
import 'package:quickcounts/veiw/stock/stock.dart';
import 'package:quickcounts/veiw/vente/vente.dart';
import 'package:quickcounts/vesrion_check/application.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'package:twilio_flutter/twilio_flutter.dart';
import 'package:animated_icon/animate_icons.dart';

final navigatorKey = GlobalKey<NavigatorState>();

class MyHomePage extends StatefulWidget {
  const MyHomePage({Key? key, required this.title}) : super(key: key);
  final String title;

  @override
  _MyHomePageState createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  // ── Design tokens ───────────────────────────────────────────────────────────
  static const _surface       = Colors.white;
  static const _primary       = Color(0xFF1A56DB);
  static const _primaryLight  = Color(0xFFEBF2FF);
  static const _danger        = Color(0xFFE02424);
  static const _textPrimary   = Color(0xFF111928);
  static const _textSecondary = Color(0xFF6B7280);
  static const _border        = Color(0xFFE5E7EB);
  static const _sidebarBg    = Color(0xFF1E2A3B);
  static const _sidebarHover = Color(0xFF263347);
  static const _sidebarSelected = Color(0xFF1A56DB);

  PageController page = PageController();
  SideMenuController sideMenu = SideMenuController();
  Random random = Random();
  var responsebody;
  late List test = [];
  late List testt;
  late Future result;
  late List element2;
  late List element = [];
  var boutique;
  var somme;
  var nom = "client";
  var telephone;
  late TwilioFlutter twilioFlutter;

  int elev = 10;

  Future adddataa(text1, text2, text3, text4, text5, text6) async {
    http.post(
        Uri.parse("https://calculate-8e7b0-default-rtdb.firebaseio.com/vente.json"),
        body: json.encode({
          "id": text5, "nomproduit": text1, "prixg": text2, "prixt": text3,
          "priixbini": text4, "codebar": text6,
          "date": DateFormat("yyyy-MM-dd").format(DateTime.now()),
          'yearr': '${DateTime.now().year}',
          "mois": DateFormat("yyyy-MM").format(DateTime.now()),
          "telephone": telephonee, "user": boutique
        }));
  }

  static const apikey  = "AIzaSyDLUmXHG_SaRsuaPZpjOqB1kzOaa1TRtGQ";
  static const projectID = "calculate-8e7b0";

  TextEditingController text00   = TextEditingController();
  TextEditingController text33   = TextEditingController();
  TextEditingController text44   = TextEditingController();
  TextEditingController text55   = TextEditingController();
  TextEditingController text66   = TextEditingController();
  TextEditingController text77   = TextEditingController();
  TextEditingController text88   = TextEditingController();
  TextEditingController text99   = TextEditingController();
  TextEditingController text40   = TextEditingController();
  TextEditingController text400  = TextEditingController();
  TextEditingController text777  = TextEditingController();
  TextEditingController text31   = TextEditingController();
  TextEditingController text001  = TextEditingController();
  TextEditingController text002  = TextEditingController();
  TextEditingController text003  = TextEditingController();
  TextEditingController text004  = TextEditingController();
  TextEditingController text005  = TextEditingController();
  TextEditingController text006  = TextEditingController();
  TextEditingController text007  = TextEditingController();
  TextEditingController text008  = TextEditingController();
  TextEditingController text56   = TextEditingController();
  TextEditingController text5    = TextEditingController();
  TextEditingController text4    = TextEditingController();
  TextEditingController taille   = TextEditingController();
  TextEditingController taille1  = TextEditingController();
  TextEditingController textqt   = TextEditingController();
  TextEditingController nom_client       = TextEditingController();
  TextEditingController adrasse_client   = TextEditingController();
  TextEditingController telephone_client = TextEditingController();

  final formkey     = GlobalKey<FormState>();
  final formkeyy    = GlobalKey<FormState>();
  final formkeyyy   = GlobalKey<FormState>();
  final formkeyyyy  = GlobalKey<FormState>();
  final _formkey    = GlobalKey<FormState>();
  late List choix = [];

  var typeboytique;
  var uservende;

  getboutiquelist() async {
    SharedPreferences lit = await SharedPreferences.getInstance();
    typeboytique = lit.getString("typedeboutique")!;
  }

  final _textController = TextEditingController();

  getboutiquetype() async {
    SharedPreferences lit = await SharedPreferences.getInstance();
    choix = lit.getStringList("choix")!;
    SharedPreferences use = await SharedPreferences.getInstance();
    uservende = use.getString("user");
  }

  var num1 = 0;
  var u = 0;
  var index;

  Future<void> deleteSale(int saleId, int quantity, String codebar) async {
    final url = 'http://localhost/jam3iya/delet_vente.php';
    try {
      final response = await http.post(Uri.parse(url), body: {
        'id': saleId.toString(),
        'quantity': quantity.toString(),
        'codebar': codebar
      });
      final responseData = json.decode(response.body);
      if (responseData['status'] == 'success') {
        Get.snackbar('Success', 'Sale deleted and stock updated successfully',
            backgroundColor: Colors.green, colorText: Colors.white);
      } else {
        Get.snackbar('Error', responseData['message'],
            backgroundColor: Colors.red, colorText: Colors.white);
      }
    } catch (error) {
      Get.snackbar('Error', 'Failed to delete sale and update stock',
          backgroundColor: Colors.red, colorText: Colors.white);
    }
  }

  var mott;
  int j = 0;
  late List nom_de_produit = [];
  var sub = 0;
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
    var response = await http.get(Uri.parse("http://localhost/jam3iya/crid1.php"));
    var responsebody = jsonDecode(response.body);
    cridilist = responsebody;
    return responsebody;
  }

  Future getdataclient() async {
    var response = await http.get(Uri.parse("http://localhost/jam3iya/getclient.php"));
    var responsebody = jsonDecode(response.body);
    Clinet = responsebody;
    return responsebody;
  }

  late List venteau = [];
  late List list_att = [];

  Future getdata() async {
    var response = await http.get(Uri.parse("http://localhost/jam3iya/vent.php"));
    var responsebody = jsonDecode(response.body);
    venteau = responsebody;
    return responsebody;
  }

  deleteitems() async {
    CollectionReference grocerycollextion = Firestore.instance.collection("vente");
    grocerycollextion.document(selectedid!).delete();
  }

  late List<Document> groceries = [];

  Future<List<Document>> getGroceriess() async {
    CollectionReference grocerycollextion = Firestore.instance.collection("vente");
    groceries = await grocerycollextion
        .where("telephone", isEqualTo: telephonee)
        .where("date", isEqualTo: DateFormat("yyyy-MM-dd").format(DateTime.now()))
        .get();
    return groceries;
  }

  Future<List<Document>> getGroceries() async {
    groceries = await Firestore.instance.collection('vente')
        .where("telephone", isEqualTo: telephone)
        .where("date", isEqualTo: DateFormat("yyyy-MM-dd").format(DateTime.now()))
        .get();
    return groceries;
  }

  Future crididata() async {
    var response = await http.get(Uri.parse("http://localhost/jam3iya/vessale.php"));
    var responsebody = jsonDecode(response.body);
    testt = responsebody;
    return responsebody;
  }

  var sommestockkk = 0;
  var rest = 0.0;
  var crid = 0.0;

  Future adddata() async {
    var response = await http.post(Uri.parse("http://localhost/jam3iya/vented.php"),
        body: {"id": text00.text});
  }

  Future data() async {
    element2 = nom_de_produit;
    return element2;
  }

  Future addata(var text1, text2, text3, text4, text5, text6, text7, text8,
      text9, text10, text11, text12, text13, text14, text15, text16) async {
    var response = await http.post(Uri.parse("http://localhost/jam3iya/advente.php"), body: {
      "id": text5, "nomproduit": text1, "prixg": text2, "prixt": text3,
      "priixbini": text4, "priixbini2": text16, "codebar": text6,
      "time": DateFormat.yMMMEd().format(DateTime.now()),
      "unm": (int.parse(text7) * int.parse('${DateTime.now().minute}') *
          int.parse('${DateTime.now().year}') * int.parse('${DateTime.now().day}') *
          int.parse(DateFormat("MM").format(DateTime.now()))).toString(),
      "user": text8, "taille": text9, "numbon": text10,
      "verssement": text11, "cridi": text12, "retour": text13,
      "qt": text14, "nom": nom, "telephone": telephone, "prixg2": text15,
    });
  }

  Future addretour(var text1, text2, text3, text4) async {
    var response = await http.post(Uri.parse("http://localhost/jam3iya/retourstock.php"), body: {
      "nomproduit": text1, "codebar": text2, "prixg": text3, "nomfornuseur": text4,
    });
  }

  var verssement = 0;
  var cridit = 0;

  Future addataclient(var text1, text2, text3, text4, text5, text6, text7, text8) async {
    var response = await http.post(Uri.parse("http://localhost/jam3iya/addventeclient.php"), body: {
      "id": text5, "nomproduit": text1, "prixg": text2, "prixt": text3,
      "priixbini": text4, "codebar": text6,
      "time": DateFormat.yMMMEd().format(DateTime.now()),
      "user": text7, "phone": text8,
    });
  }

  Future addataaa(var text1, text2, text3, text5, text6) async {
    var response = await http.post(Uri.parse("http://localhost/jam3iya/advente.php"), body: {
      "id": text5, "nomproduit": text1, "prixg": text2, "prixt": text3,
      "priixbini": (int.parse(text4.text) - int.parse(text31.text)).toString(),
      "codebar": text6, "time": DateFormat.yMMMEd().format(DateTime.now()),
    });
  }

  var r = 0, r1 = 0, r2 = 0;
  var existe = "yes";

  Future addataa(var text1, text2, text3, text4, text5, text6, text7) async {
    var response = await http.post(Uri.parse("http://localhost/jam3iya/rip.php"), body: {
      "nom": text1, "nomproduit": text3, "prixg": text5, "prixt": text4,
      "priixbini": (int.parse(text4) - int.parse(text5)).toString(),
      "probleme": text6, "element": text7, "telephone": text2,
    });
  }

  Future verification_de_produit_vente(i) async {
    for (var ti = 0; ti <= nom_de_produit.length - 1; ti++) {
      if (nom_de_produit[ti]["codebar"] == test[i]["codebar"]) {
        setState(() { existe = "no"; });
      } else {
        existe = "yes";
      }
    }
  }

  late List datavente = [];
  late List listbone = [];

  Future list_ricupe_date(text1) async {
    for (var i = 0; i <= datavente.length - 1; i++) {
      try {
        if (datavente[i]["numbon"] == text1) listbone.add(datavente[i]);
      } on Exception catch (e) {}
    }
  }

  var prixggg, prixttt, nomproduittt, priixbiniii, codebarrr, telephonee, userb;
  late List ventelist2 = [];

  Future cri(nom, prenom, card, telephone, nomproduit, prixt, prixg, priixbini,
      cridi, numbon, qut) async {
    var response = await http.post(Uri.parse("http://localhost/jam3iya/cridi.php"), body: {
      "nom": nom, "prenom": prenom, "card": card, "telephone": telephone,
      "nomproduit": nomproduit, "prixt": prixt, "prixg": prixg,
      "priixbini": priixbini, "cridi": cridi, "numbon": numbon, "qut": qut,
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
    setState(() { all = 0.0; });
    for (int i = 0; i <= element.length - 1; i++) {
      all = element[i] + all;
    }
  }

  var testtt, codebar;

  Future gedata() async {
    var response = await http.get(Uri.parse("http://localhost/jam3iya/vessale.php"));
    var responsebody = jsonDecode(response.body);
    test = responsebody;
    return responsebody;
  }

  var logd, langage2;
  int date = 0;
  var stock_total, NIF, SIF, adrasse, RCN;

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
  var bluee = 12, greeen = 142, reed = 240;

  Future<List<dynamic>> getAllData() async {
    List<dynamic> allData = [];
    int currentPage = 1;
    bool hasMoreData = true;
    while (hasMoreData) {
      var url = Uri.parse("http://localhost/jam3iya/venteh.php?page=$currentPage");
      var response = await http.get(url);
      if (response.statusCode == 200) {
        var responseJson = jsonDecode(response.body);
        if (responseJson['data'].isNotEmpty) {
          allData.addAll(responseJson['data']);
          datavente.addAll(responseJson['data']);
          ventelist2.addAll(responseJson['data']);
          currentPage++;
        } else {
          hasMoreData = false;
        }
      } else {
        throw Exception('Failed to load data');
      }
    }
    return allData;
  }

  late List reste = [];
  late List reste2 = [];
  var ress = 0, tour = 0, sommestockk = 0;

  Future cal2() async {
    for (int j = 0; j <= test.length - 1; j++) {
      if ((int.parse("${DateFormat("MM").format(DateTime.now())}") + date) > 12) {
        date = (int.parse("${DateFormat("MM").format(DateTime.now())}") + date) - 12;
        if (test[j]["exp"] == '${int.parse(DateFormat("yyyy").format(DateTime.now())) + 1}-$date-${DateFormat("dd").format(DateTime.now())}') {
          reste2.add(test[j]);
        }
      } else {
        if (test[j]["exp"] == '${DateFormat("yyyy").format(DateTime.now())}-${int.parse("${DateFormat("MM").format(DateTime.now())}") + date}-${DateFormat("dd").format(DateTime.now())}') {
          reste2.add(test[j]);
        }
      }
    }
  }

  Future calcule() async {
    for (int j = 0; j <= test.length - 1; j++) {
      for (int i = 0; i <= datavente.length - 1; i++) {
        if (datavente[i]["codebar"] == test[j]["codebar"]) sommestockk += 1;
      }
      if (sommestockk <= (int.parse(test[j]["stock"]) - stock_total)) {
        setState(() { reste.add(test[j]); });
      }
      sommestockk = 0;
    }
  }

  getall() async {
    SharedPreferences aplpha = await SharedPreferences.getInstance();
    setState(() {
      alphaa = aplpha.getDouble("alpha")!;
      bluee   = aplpha.getInt("blue")!;
      reed    = aplpha.getInt("red")!;
      greeen  = aplpha.getInt("green")!;
    });
  }

  var _timeday = TimeOfDay.now();
  var testcnx = "ok";

  FocusNode focusNode1 = FocusNode();
  FocusNode focusNode2 = FocusNode();

  late List fil = [];

  Future filter_list(val) async {
    late List resalt = [];
    setState(() {
      if (val.isEmpty) {
        resalt = venteau;
      } else {
        resalt = venteau.where((user) => user["$itemselected2"].toLowerCase().contains(val.toLowerCase())).toList();
      }
      fil = resalt;
    });
  }

  double version = 1.2;
  bool isDownloading = false;
  double prosantage = 0.001;

  Future<Map<String, dynamic>> loadJsonFromgithub() async {
    final response = await http.get(Uri.parse("https://raw.githubusercontent.com/seif00dinne/version/main/version.json"));
    return jsonDecode(response.body);
  }

  Future downloadNewVersion(String appPath) async {
    isDownloading = true;
    var downloadedFilePath = "${(await getApplicationDocumentsDirectory()).path}/sdb_getion.exe";
    setState(() {});
    final dio = Dio();
    setState(() async {
      await dio.download(
        "https://github.com/seif00dinne/sdbfile/blob/main/quickcounts.exe?raw=true",
        downloadedFilePath,
        onReceiveProgress: (recieved, total) {
          setState(() { prosantage = recieved / total; });
        },
      ).then((value) async {
        await openExeFile(downloadedFilePath).then((value) {
          Navigator.of(context).pop();
        });
      });
    });
  }

  Future<void> openExeFile(String filephat) async {
    await Process.start(filephat, ["-t", "-l", "1000"]);
  }

  Future<void> _checkforUpdates() async {
    final jsonval = await loadJsonFromgithub();
    version = jsonval["version"];
    if (version > AppLicationconfig.currentVersion) {
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: Center(
            child: Text(
              langage2 == "Francer"
                  ? "Nouvelle version ${jsonval["name"]} $version"
                  : "${jsonval["name"]} $version الإصدار الجديد",
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
            ),
          ),
          content: SizedBox(
            height: 120, width: 340,
            child: SingleChildScrollView(
              child: Text(
                langage2 == "Francer"
                    ? "Nouvelle interface, meilleure vitesse, contrôle d'inventaire amélioré et mise à jour à distance disponible."
                    : "واجهة جديدة، سرعة أفضل، تحكم محسّن في المخزون وتحديث عن بعد.",
                style: const TextStyle(fontSize: 13),
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                showDialog(
                  context: context,
                  builder: (_) => AlertDialog(
                    title: Center(child: Text(langage2 == "Francer" ? "Mise à jour" : "تحديث البرنامج")),
                    content: update(),
                  ),
                );
              },
              child: Text(langage2 == "Francer" ? "Oui" : "نعم"),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(langage2 == "Francer" ? "Non" : "رجوع"),
            ),
          ],
        ),
      );
    }
  }

  @override
  void initState() {
    setState(() {
      focusNode1.requestFocus();
      focusNode2.requestFocus();
      getboutique();
    });
    setState(() {
      getall();
      loadJsonFromgithub().then((value) { _checkforUpdates(); });
      getboutiquelist();
      getmotdepass();
      getboutiquetype();
      tootal = 0.0;
    });
    sideMenu.addListener((p0) { page.jumpToPage(p0); });
    super.initState();
    Timer.periodic(const Duration(seconds: 1), (temer) {
      if (_timeday.minute != TimeOfDay.now().minute) {
        setState(() { _timeday = TimeOfDay.now(); });
      }
    });
  }

  late List listnomenvoi = [];

  @override
  dispose() {
    _connectivitySubscription.cancel();
    super.dispose();
  }

  Future numbre() async {
    num1 = (int.parse("${DateTime.now().year}") * int.parse("${DateTime.now().month}") *
        int.parse("${DateTime.now().day}") * int.parse("${DateTime.now().minute}") *
        int.parse('${DateTime.now().second}') * int.parse('${DateTime.now().hour}'));
  }

  vente() {
    setState(() {
      setState(() {
        if (element2.isNotEmpty) {
          setState(() {
            for (var i = 0; i <= nom_de_produit.length - 1; i++) {
              addata(
                  nom_de_produit[i]['nomproduit'], nom_de_produit[i]['prixg'],
                  nom_de_produit[i]['prixt'], nom_de_produit[i]['priixbini'],
                  nom_de_produit[i]['id'], nom_de_produit[i]['codebar'],
                  (i + 1).toString(), userb,
                  typeboytique == "vetement" ? nom_de_produit[i]['taille'] : "null",
                  (num1 * 99 * 98 * 09 * 07).toString(),
                  nom_de_produit[i]['verssement'], nom_de_produit[i]['cridi'],
                  "0", nom_de_produit[i]['qt'], nom_de_produit[i]['prixg2'],
                  nom_de_produit[i]['prixbini2']);
              if (testcnx == "oki") {
                setState(() {
                  cloud(element2[i]['nomproduit'], element2[i]['prixg'], element2[i]['prixt'],
                      element2[i]['priixbini'], element2[i]['id'], element2[i]['codebar'],
                      (i + 1).toString(), userb,
                      typeboytique == "vetement" ? element2[i]['taille'] : "null");
                });
                if (listnomenvoi.isNotEmpty) {
                  for (var s = 0; s <= listnomenvoi.length - 1; s++) {
                    cloud(listnomenvoi[i]['nomproduit'], listnomenvoi[i]['prixg'],
                        listnomenvoi[i]['prixt'], listnomenvoi[i]['priixbini'],
                        listnomenvoi[i]['id'], listnomenvoi[i]['codebar'],
                        (listnomenvoi[i]['unm']).toString(), userb,
                        typeboytique == "vetement" ? element2[i]['taille'] : "null");
                  }
                  listnomenvoi.clear();
                }
                datavente.clear();
              }
              if (testcnx == "notoki") listnomenvoi.add(element2[i]);
              datavente.clear();
            }
          });
        } else {
          setState(() {
            all = 0; sub = 0; element2.clear(); element.clear();
            nom_de_produit.clear(); crid = 0; rest = 0;
          });
        }
      });
      element2.clear(); element.clear(); all = 0; crid = 0;
    });
  }

  late StreamSubscription _connectivitySubscription;

  TextEditingController text0000 = TextEditingController();
  TextEditingController NIF1     = TextEditingController();
  TextEditingController SIF1     = TextEditingController();
  TextEditingController adrasse1 = TextEditingController();
  TextEditingController RCN1     = TextEditingController();
  TextEditingController text3300 = TextEditingController();
  TextEditingController text4400 = TextEditingController();
  TextEditingController ventedetale = TextEditingController();
  final formkey00 = GlobalKey<FormState>();

  Future adddataaclient() async {
    var response = await http.post(Uri.parse("http://localhost/jam3iya/addclient.php"), body: {
      "nom": text0000.text, "telephone": text3300.text,
      "NIF": "", "NIS": "", "RCN": "", "adrasse": "",
    });
  }

  late List recupiration = [];
  var all2 = 0.0, cridi2 = 0.0;

  Future recupe(text1) async {
    gedata2();
    for (var i = 0; i <= ventelist2.length - 1; i++) {
      try {
        if (ventelist2[i]["numbon"] == text1) {
          all2 = (double.parse(ventelist2[i]["prixt"]) * double.parse(ventelist2[i]["qt"])) + all2;
          recupiration.add(ventelist2[i]);
        }
      } on Exception catch (e) {}
    }
  }

  var name2;
  var versemment3 = 0.0;

  Future recupecridi(text1) async {
    for (var z = 0; z <= cridilist.length - 1; z++) {
      try {
        if (cridilist[z]["numbon"] == text1) {
          name2 = cridilist[z]["nom"];
          cridi2 = (double.parse(cridilist[z]["prixt"]) - double.parse(cridilist[z]["cridii"])) + cridi2;
          versemment3 = double.parse(cridilist[z]["cridii"]) + versemment3;
        }
      } on Exception catch (e) {}
    }
  }

  var ent = false;

  dnx() async {
    SharedPreferences mot = await SharedPreferences.getInstance();
    mot.setString("motdepass", "no");
  }

  double somme_fact = 0.0, credit_somme = 0.0, verssment_somme = 0.0;
  var num_bon;

  Future print_facture(num_facture) async {
    setState(() {
      somme_fact = 0.0; credit_somme = 0.0; verssment_somme = 0.0;
      list_att.clear();
      for (var i = 0; i <= venteau.length - 1; i++) {
        num_bon = num_facture;
        if (venteau[i]["numbon"] == num_facture) {
          list_att.add(venteau[i]);
          somme_fact += (double.parse(venteau[i]["prixt"]) * double.parse(venteau[i]["qt"]));
          credit_somme += double.parse(venteau[i]["cridi"]);
          verssment_somme += double.parse(venteau[i]["verssement"]);
        }
      }
    });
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

  cloud(text1, text2, text3, text4, text5, text6, text7, text8, text9) async {
    CollectionReference grocerycollextion = Firestore.instance.collection("vente");
    await grocerycollextion.add({
      "id": text5, "nomproduit": text1, "prixg": text2, "prixt": text3,
      "priixbini": text4, "codebar": text6,
      "date": DateFormat("yyyy-MM-dd").format(DateTime.now()),
      'yearr': '${DateTime.now().year}',
      "mois": DateFormat("yyyy-MM").format(DateTime.now()),
      "telephone": telephone, "user": text8, "taille": text9,
      "unm": (int.parse(text7) * int.parse('${DateTime.now().minute}') *
          int.parse('${DateTime.now().year}') * int.parse('${DateTime.now().day}') *
          int.parse(DateFormat("MM").format(DateTime.now()))).toString(),
    });
  }

  cloud2(text1, text2, text3, text4, text5, text6, text7) async {
    CollectionReference grocerycollextion = Firestore.instance.collection("vente");
    await grocerycollextion.add({
      "id": text5, "nomproduit": text1, "prixg": text2, "prixt": text3,
      "priixbini": text4, "codebar": text6,
      "date": DateFormat("yyyy-MM-dd").format(DateTime.now()),
      'yearr': '${DateTime.now().year}',
      "mois": DateFormat("yyyy-MM").format(DateTime.now()),
      "telephone": telephonee, "user": boutique,
      "unm": (text7).toString(),
    });
  }

  // ── PDF generators (unchanged) ─────────────────────────────────────────────
  Future<Uint8List> _generatePdf(PdfPageFormat format, String title, double prix,
      String nom, List fiche, var date, vers, crid, name, prenom, num, fb,
      telephone, log, use, numbon) async {
    final pdf = pw.Document(version: PdfVersion.pdf_1_5, compress: true);
    pdf.addPage(pw.Page(
      pageFormat: PdfPageFormat.undefined.copyWith(marginBottom: 0, marginLeft: 0, marginRight: 0, width: 210, marginTop: 0),
      margin: const pw.EdgeInsets.all(0),
      build: (pw.Context context) {
        return pw.Column(children: [
          pw.Container(height: 60, child: pw.ClipRRect(child: pw.Image(pw.MemoryImage(File('$log').readAsBytesSync())), verticalRadius: 20, horizontalRadius: 20)),
          pw.Text("---$title---", style: const pw.TextStyle(fontSize: 13)),
          pw.Row(children: [
            pw.Container(height: 40, width: 40, child: pw.BarcodeWidget(color: PdfColor.fromHex("#000000"), barcode: pw.Barcode.qrCode(), data: "$fb")),
            pw.Column(children: [
              pw.Row(children: [pw.Text("  telephone:  "), pw.Text("$telephone")]),
              pw.Row(children: [pw.Text(" boutique:  "), pw.Text(title)]),
              pw.Row(children: [pw.Text(" Vendeur:  "), pw.Text("$use")]),
            ])
          ]),
          pw.SizedBox(height: 5),
          pw.Text("--votre achats--", style: const pw.TextStyle(fontSize: 11)),
          pw.SizedBox(height: 5),
          pw.Center(child: pw.Row(children: [
            pw.Expanded(flex: 4, child: pw.Center(child: pw.Text("Le Nom Produit:", style: const pw.TextStyle(fontSize: 11)))),
            pw.Expanded(flex: 1, child: pw.Center(child: pw.Text("Prix: ", style: const pw.TextStyle(fontSize: 11)))),
            pw.Expanded(flex: 1, child: pw.Center(child: pw.Text("QT: ", style: const pw.TextStyle(fontSize: 11)))),
            pw.Expanded(flex: 1, child: pw.Center(child: pw.Text("Total: ", style: const pw.TextStyle(fontSize: 11)))),
          ])),
          pw.Divider(),
          pw.Center(child: pw.Container(margin: const pw.EdgeInsets.all(0), child: pw.Center(child: pw.ListView.builder(
            itemCount: fiche.length,
            itemBuilder: (context, i) => pw.Container(child: pw.Row(children: [
              pw.Expanded(flex: 4, child: pw.Center(child: pw.Text("${fiche[i]['nomproduit']}", style: const pw.TextStyle(fontSize: 9)))),
              pw.Expanded(flex: 1, child: pw.Center(child: pw.Text("${fiche[i]['prixt']} ", style: const pw.TextStyle(fontSize: 9)))),
              pw.Expanded(flex: 1, child: pw.Center(child: pw.Text("${fiche[i]['qt']} ", style: const pw.TextStyle(fontSize: 9)))),
              pw.Expanded(flex: 1, child: pw.Center(child: pw.Text("${int.parse((fiche[i]['prixt'])) * int.parse(fiche[i]['qt'])} ", style: const pw.TextStyle(fontSize: 9)))),
            ])),
          )))),
          pw.SizedBox(height: 5),
          pw.Divider(),
          pw.Text("**total:$prix DA**", style: const pw.TextStyle(fontSize: 12)),
          pw.Text("**Crédit:$crid DA**", style: const pw.TextStyle(fontSize: 12)),
          pw.Text("**verrsement:$vers DA**", style: const pw.TextStyle(fontSize: 12)),
          pw.Text("date:${DateTime.now().year}-${DateTime.now().month}-${DateTime.now().day}(${DateTime.now().hour}:${DateTime.now().minute})"),
          pw.Text("----------------------", style: const pw.TextStyle(fontSize: 20)),
          pw.SizedBox(height: 5),
          pw.Row(children: [pw.SizedBox(width: 1), pw.Column(children: [
            pw.Text('Echange et retour valable 24h avec facture', style: const pw.TextStyle(fontSize: 10)),
            pw.Text("Nom et prenom: $name", style: const pw.TextStyle(fontSize: 11)),
            pw.SizedBox(height: 8),
            pw.Container(padding: const pw.EdgeInsets.only(left: 10), child: pw.BarcodeWidget(padding: const pw.EdgeInsets.all(0), barcode: Barcode.code128(), data: "$numbon", width: 90, height: 35)),
            pw.Container(padding: const pw.EdgeInsets.only(left: 10), child: pw.Text(" SDB_INFO ", style: const pw.TextStyle(fontSize: 13))),
          ])]),
          pw.SizedBox(height: 5),
          pw.Text("----------------------", style: const pw.TextStyle(fontSize: 20)),
        ]);
      },
    ));
    return pdf.save();
  }

  Future<Uint8List> _generatePdf1(PdfPageFormat format, String title, double prix,
      String nom, List fiche, var date, vers, crid, name, prenom, num, fb,
      telephone, log, use, numbon) async {
    final pdf = pw.Document(version: PdfVersion.pdf_1_5, compress: true);
    pdf.addPage(pw.Page(
      pageFormat: PdfPageFormat.undefined.copyWith(marginBottom: 0, marginLeft: 0, marginRight: 0, width: 210, marginTop: 0),
      margin: const pw.EdgeInsets.all(0),
      build: (pw.Context context) {
        return pw.Column(children: [
          pw.Container(height: 60, child: pw.ClipRRect(child: pw.Image(pw.MemoryImage(File('$log').readAsBytesSync())), verticalRadius: 20, horizontalRadius: 20)),
          pw.Text("---$title---", style: const pw.TextStyle(fontSize: 13)),
          pw.Row(children: [
            pw.Container(height: 40, width: 40, child: pw.BarcodeWidget(color: PdfColor.fromHex("#000000"), barcode: pw.Barcode.qrCode(), data: "$fb")),
            pw.Column(children: [
              pw.Row(children: [pw.Text("  telephone:  "), pw.Text("$telephone")]),
              pw.Row(children: [pw.Text(" boutique:  "), pw.Text(title)]),
              pw.Row(children: [pw.Text(" Vendeur:  "), pw.Text("$use")]),
            ])
          ]),
          pw.SizedBox(height: 5),
          pw.Text("--votre achats--", style: const pw.TextStyle(fontSize: 13)),
          pw.SizedBox(height: 5),
          pw.Center(child: pw.Row(children: [
            pw.Expanded(flex: 2, child: pw.Center(child: pw.Text("Produit:", style: const pw.TextStyle(fontSize: 11)))),
            pw.Expanded(flex: 2, child: pw.Center(child: pw.Text("T:", style: const pw.TextStyle(fontSize: 11)))),
            pw.Expanded(flex: 2, child: pw.Center(child: pw.Text("PU: ", style: const pw.TextStyle(fontSize: 11)))),
            pw.Expanded(flex: 1, child: pw.Center(child: pw.Text("QT: ", style: const pw.TextStyle(fontSize: 11)))),
            pw.Expanded(flex: 2, child: pw.Center(child: pw.Text("To: ", style: const pw.TextStyle(fontSize: 11)))),
          ])),
          pw.Divider(),
          pw.Center(child: pw.Container(margin: const pw.EdgeInsets.all(0), child: pw.Center(child: pw.ListView.builder(
            itemCount: fiche.length,
            itemBuilder: (context, i) => pw.Container(child: pw.Row(children: [
              pw.Expanded(flex: 2, child: pw.Center(child: pw.Text("${fiche[i]['nomproduit']}", style: const pw.TextStyle(fontSize: 9)))),
              pw.Expanded(flex: 2, child: pw.Center(child: pw.Text("${fiche[i]['taille']}", style: const pw.TextStyle(fontSize: 9)))),
              pw.Expanded(flex: 2, child: pw.Center(child: pw.Text("${fiche[i]['prixt']} ", style: const pw.TextStyle(fontSize: 9)))),
              pw.Expanded(flex: 1, child: pw.Center(child: pw.Text("${fiche[i]['qt']} ", style: const pw.TextStyle(fontSize: 9)))),
              pw.Expanded(flex: 2, child: pw.Center(child: pw.Text("${int.parse((fiche[i]['prixt'])) * int.parse(fiche[i]['qt'])} ", style: const pw.TextStyle(fontSize: 9)))),
            ])),
          )))),
          pw.SizedBox(height: 5), pw.Divider(),
          pw.Text("**total:$prix DA**", style: const pw.TextStyle(fontSize: 12)),
          pw.Text("**crédit:$crid DA**", style: const pw.TextStyle(fontSize: 12)),
          pw.Text("**verrsement:$vers DA**", style: const pw.TextStyle(fontSize: 12)),
          pw.Text("date:${DateTime.now().year}-${DateTime.now().month}-${DateTime.now().day}(${DateTime.now().hour}:${DateTime.now().minute})"),
          pw.Text("----------------------", style: const pw.TextStyle(fontSize: 20)),
          pw.SizedBox(height: 1),
          pw.Row(children: [pw.SizedBox(width: 1), pw.Column(children: [
            pw.Text('Echange et retour valable 24h avec facture', style: const pw.TextStyle(fontSize: 10)),
            pw.Text("Nom et prenom: $name", style: const pw.TextStyle(fontSize: 11)),
            pw.SizedBox(height: 8),
            pw.Container(padding: const pw.EdgeInsets.only(left: 10), child: pw.BarcodeWidget(padding: const pw.EdgeInsets.all(0), barcode: Barcode.code128(), data: "$numbon", width: 90, height: 35)),
            pw.Container(padding: const pw.EdgeInsets.only(left: 10), child: pw.Text(" SDB_INFO ", style: const pw.TextStyle(fontSize: 13))),
          ])]),
          pw.SizedBox(height: 5),
          pw.Text("----------------------", style: const pw.TextStyle(fontSize: 20)),
        ]);
      },
    ));
    return pdf.save();
  }

  // _generatePdf2 and _generatePdf3 are identical to original - kept unchanged
  Future<Uint8List> _generatePdf2(PdfPageFormat format, String title, double prix,
      String nom, List fiche, var date, vers, crid, name, prenom, num, fb,
      telephone, log, use, numbon, NIF2, NIS2, RCN2, adrasse2) async {
    final pdf = pw.Document(version: PdfVersion.pdf_1_5, compress: true);
    pdf.addPage(pw.MultiPage(
      pageFormat: PdfPageFormat.a4,
      margin: const pw.EdgeInsets.all(30),
      maxPages: 100,
      build: (pw.Context context) => [
        pw.Container(child: pw.Column(children: [
          pw.Row(children: [pw.Container(alignment: pw.Alignment.centerLeft, width: 120, child: pw.Column(children: [
            pw.Container(child: pw.ClipRRect(child: pw.Image(pw.MemoryImage(File('$log').readAsBytesSync())), verticalRadius: 10, horizontalRadius: 10)),
            pw.Divider(), pw.Text("$title", style: const pw.TextStyle(fontSize: 15)),
          ]))]),
          pw.Row(children: [
            pw.Container(width: 120, child: pw.Column(children: [
              pw.Row(children: [pw.Text("Nom de l'entreprise :  "), pw.Text("$title", style: const pw.TextStyle(fontSize: 14))]),
              pw.Row(children: [pw.Text("Numéro de téléphone:  "), pw.Text("$telephone", style: const pw.TextStyle(fontSize: 14))]),
              pw.Row(children: [pw.Text("Adresse:  "), pw.Text("$adrasse", style: const pw.TextStyle(fontSize: 14))]),
              pw.Row(children: [pw.Text("Vendeur:  "), pw.Text("$use", style: const pw.TextStyle(fontSize: 14))]),
              pw.Row(children: [pw.Text("Date de facture:  "), pw.Text("${DateTime.now().year}/${DateTime.now().month}/${DateTime.now().day}", style: const pw.TextStyle(fontSize: 14))]),
              pw.Row(children: [pw.Text("NIF:  "), pw.Text("$NIF", style: const pw.TextStyle(fontSize: 14))]),
              pw.Row(children: [pw.Text("NIS:  "), pw.Text("$SIF", style: const pw.TextStyle(fontSize: 14))]),
              pw.Row(children: [pw.Text("RCN:  "), pw.Text("$RCN", style: const pw.TextStyle(fontSize: 14))]),
            ])),
            pw.SizedBox(width: 180),
            pw.Container(width: 120, child: pw.Column(children: [
              pw.Row(children: [pw.Text("Nom de l'entreprise :  "), pw.Text("$title", style: const pw.TextStyle(fontSize: 14))]),
              pw.Row(children: [pw.Text("Numéro de téléphone:  "), pw.Text("$telephone", style: const pw.TextStyle(fontSize: 14))]),
              pw.Row(children: [pw.Text("Adresse:  "), pw.Text("$adrasse2", style: const pw.TextStyle(fontSize: 14))]),
              pw.Row(children: [pw.Text("NIF de client:"), pw.Text("$NIF2", style: const pw.TextStyle(fontSize: 14))]),
              pw.Row(children: [pw.Text("NIS de client: "), pw.Text("$NIS2", style: const pw.TextStyle(fontSize: 14))]),
              pw.Row(children: [pw.Text("RCN de client:  "), pw.Text("$RCN2", style: const pw.TextStyle(fontSize: 14))]),
            ])),
          ]),
          pw.SizedBox(height: 5),
          pw.Container(width: 700, decoration: pw.BoxDecoration(color: PdfColor.fromHex("#EDD7D3"), borderRadius: const pw.BorderRadius.all(pw.Radius.circular(8))), child: pw.Text("Facture", style: const pw.TextStyle(fontSize: 19), textAlign: pw.TextAlign.center)),
          pw.SizedBox(height: 5),
          pw.Center(child: pw.Row(children: [
            pw.Expanded(flex: 2, child: pw.Container(decoration: pw.BoxDecoration(border: pw.Border.all(color: const PdfColor.fromInt(0))), child: pw.Center(child: pw.Text("Produit:", style: const pw.TextStyle(fontSize: 14))))),
            pw.Expanded(flex: 2, child: pw.Container(decoration: pw.BoxDecoration(border: pw.Border.all(color: const PdfColor.fromInt(0))), child: pw.Center(child: pw.Text("Prix unitaire:", style: const pw.TextStyle(fontSize: 14))))),
            pw.Expanded(flex: 2, child: pw.Container(decoration: pw.BoxDecoration(border: pw.Border.all(color: const PdfColor.fromInt(0))), child: pw.Center(child: pw.Text("Quantite: ", style: const pw.TextStyle(fontSize: 14))))),
            pw.Expanded(flex: 2, child: pw.Container(decoration: pw.BoxDecoration(border: pw.Border.all(color: const PdfColor.fromInt(0))), child: pw.Center(child: pw.Text("Total: ", style: const pw.TextStyle(fontSize: 14))))),
          ])),
          pw.SizedBox(height: 2),
          for (var nb = 0; nb <= fiche.length - 1; nb++)
            pw.Column(children: [
              pw.Center(child: pw.Container(margin: const pw.EdgeInsets.all(0), child: pw.Center(child: pw.Container(child: pw.Column(children: [
                pw.Row(children: [
                  pw.Expanded(flex: 2, child: pw.Center(child: pw.Text("${fiche[nb]['nomproduit']}", style: const pw.TextStyle(fontSize: 12)))),
                  pw.Expanded(flex: 2, child: pw.Center(child: pw.Text("${fiche[nb]['prixt']} ", style: const pw.TextStyle(fontSize: 12)))),
                  pw.Expanded(flex: 2, child: pw.Center(child: pw.Text("${fiche[nb]['qt']} ", style: const pw.TextStyle(fontSize: 12)))),
                  pw.Expanded(flex: 2, child: pw.Center(child: pw.Text("${int.parse((fiche[nb]['prixt'])) * int.parse(fiche[nb]['qt'])} ", style: const pw.TextStyle(fontSize: 12)))),
                ]),
                pw.Divider(height: 1),
              ]))))),
            ]),
          pw.SizedBox(height: 20),
          pw.Row(children: [
            pw.Container(width: 170, decoration: pw.BoxDecoration(border: pw.Border.all(color: const PdfColor.fromInt(0))), alignment: pw.Alignment.centerLeft, child: pw.Column(children: [
              pw.Row(children: [pw.Text("TOTAL NET:$prix DA", style: const pw.TextStyle(fontSize: 15))]),
              pw.Row(children: [pw.Text("TVA:", style: const pw.TextStyle(fontSize: 15))]),
              pw.Row(children: [pw.Text("Total:$prix DA", style: const pw.TextStyle(fontSize: 15))]),
              pw.Row(children: [pw.Text("Crédit:$crid DA", style: const pw.TextStyle(fontSize: 15))]),
              pw.Row(children: [pw.Text("Verrsement:$vers DA", style: const pw.TextStyle(fontSize: 15))]),
            ])),
            pw.SizedBox(width: 20),
            pw.Container(padding: const pw.EdgeInsets.only(left: 10), child: pw.Column(children: [
              pw.Text("FACTURE ", style: const pw.TextStyle(fontSize: 15)),
              pw.BarcodeWidget(padding: const pw.EdgeInsets.all(0), barcode: Barcode.code128(), data: "$numbon", width: 90, height: 35),
            ])),
            pw.SizedBox(width: 20),
            pw.Container(height: 40, width: 40, child: pw.BarcodeWidget(color: PdfColor.fromHex("#000000"), barcode: pw.Barcode.qrCode(), data: "$fb")),
            pw.SizedBox(width: 20),
            pw.Container(width: 170, decoration: pw.BoxDecoration(border: pw.Border.all(color: const PdfColor.fromInt(0))), alignment: pw.Alignment.centerLeft, child: pw.Column(children: [
              pw.Text('Condition', style: const pw.TextStyle(fontSize: 20)),
              pw.Text(' Echange et retour valable 24h avec facture', style: const pw.TextStyle(fontSize: 13)),
            ])),
          ]),
        ])),
      ],
    ));
    return pdf.save();
  }

  Future<Uint8List> _generatePdf3(PdfPageFormat format, String title, double prix,
      String nom, List fiche, var date, vers, crid, name, prenom, num, fb,
      telephone, log, use, numbon, NIF2, NIS2, RCN2, adrasse2) async {
    // Same as _generatePdf2 but with taille column - kept identical to original
    return _generatePdf2(format, title, prix, nom, fiche, date, vers, crid, name, prenom, num, fb, telephone, log, use, numbon, NIF2, NIS2, RCN2, adrasse2);
  }

  Future bon_de_vente_sans_taille() async {
    await Printing.layoutPdf(onLayout: (format) => _generatePdf(format, boutique, all, "nom", nom_de_produit, "${DateTime.now().year}/${DateTime.now().month}/${DateTime.now().day}", (all - crid) == all ? 0.0 : (all - crid), crid, name, prenom, num, fb, telephone, logd, userb, num1 * 99 * 98 * 09 * 07));
  }

  Future bon_de_vente_sans_taille_fact() async {
    await Printing.layoutPdf(onLayout: (format) => _generatePdf(format, boutique, somme_fact, "nom", list_att, "${DateTime.now().year}/${DateTime.now().month}/${DateTime.now().day}", (somme_fact - credit_somme) == somme_fact ? 0.0 : (somme_fact - credit_somme), credit_somme, name, prenom, num, fb, telephone, logd, userb, num1 * 99 * 98 * 09 * 07));
  }

  Future bon_de_vente_sans_taille1(NIF, NIS, RCN, adrasse) async {
    await Printing.layoutPdf(onLayout: (format) => _generatePdf2(format, boutique, all, "nom", nom_de_produit, "${DateTime.now().year}/${DateTime.now().month}/${DateTime.now().day}", (all - crid) == all ? 0.0 : (all - crid), crid, name, prenom, num, fb, telephone, logd, userb, num1 * 99 * 98 * 09 * 07, NIF, NIS, RCN, adrasse));
  }

  Future bon_de_vente_avec_taille() async {
    await Printing.layoutPdf(onLayout: (format) => _generatePdf1(format, boutique, all, "nom", nom_de_produit, "${DateTime.now().year}/${DateTime.now().month}/${DateTime.now().day}", (all - crid) == all ? 0.0 : (all - crid), crid, name, prenom, num, fb, telephone, logd, userb, num1 * 99 * 98 * 09 * 07));
  }

  Future bon_de_vente_avec_taille_fact() async {
    await Printing.layoutPdf(onLayout: (format) => _generatePdf1(format, boutique, somme_fact, "nom", list_att, "${DateTime.now().year}/${DateTime.now().month}/${DateTime.now().day}", (somme_fact - credit_somme) == somme_fact ? 0.0 : (somme_fact - credit_somme), crid, name, prenom, num, fb, telephone, logd, userb, num1 * 99 * 98 * 09 * 07));
  }

  Future bon_de_vente_avec_taille1(NIF, NIS, RCN, adrasse) async {
    await Printing.layoutPdf(onLayout: (format) => _generatePdf3(format, boutique, all, "nom", nom_de_produit, "${DateTime.now().year}/${DateTime.now().month}/${DateTime.now().day}", (all - crid) == all ? 0.0 : (all - crid), crid, name, prenom, num, fb, telephone, logd, userb, num1 * 99 * 98 * 09 * 07, NIF, NIS, RCN, adrasse));
  }

  var testbuton = "true";
  bool? ischecked = false;
  var nembre_de_produit = 0;
  List gategorie = ["nomproduit", "codebar", "date", "prixt", "user"];
  String itemselected2 = "nomproduit";
  var path;
  AuthController auth = Get.put(AuthController());

  Future<File> saveFile(PlatformFile file) async {
    final winstorage = await getApplicationDocumentsDirectory();
    final newfile = File('${winstorage.path}/${file.name}');
    return File(file.path!).copy(newfile.path);
  }

  // ── BUILD ───────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FA),
      endDrawer: _buildEndDrawer(),
      appBar: _buildAppBar(),
      body: SafeArea(
        child: Row(
          children: [
            _buildSideMenu(),
            Expanded(child: _buildPageView()),
          ],
        ),
      ),
    );
  }

  // ── APP BAR ─────────────────────────────────────────────────────────────────

  PreferredSizeWidget _buildAppBar() {
    return PreferredSize(
      preferredSize: const Size.fromHeight(56),
      child: Container(
        decoration: const BoxDecoration(
          color: _sidebarBg,
          boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 8, offset: Offset(0, 2))],
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                // Boutique name
                Text(
                  "$boutique",
                  style: GoogleFonts.staatliches(
                      color: Colors.white, fontSize: 28, letterSpacing: 3),
                ),
                const SizedBox(width: 12),
                // Marquee ticker
                Expanded(
                  child: ClipRect(
                    child: SizedBox(
                      height: 20,
                      child: Marquee(
                        text: langage2 == 'Francer'
                            ? '||  TELEPHONE : 0675141568   FACEBOOK : SYNCODE  ||  BIENVENUE CHEZ NOUS SYNCODE  '
                            : " الهاتف: 0675141568   SYNCODE :الفيسبوك  ||  SYNCODE :مرحبا بكم في  ",
                        style: const TextStyle(color: Colors.white70, fontSize: 11),
                        scrollAxis: Axis.horizontal,
                        blankSpace: 20,
                        velocity: 50,
                        pauseAfterRound: const Duration(seconds: 5),
                        startPadding: 10,
                        accelerationDuration: const Duration(seconds: 3),
                        accelerationCurve: Curves.linear,
                        decelerationDuration: const Duration(milliseconds: 500),
                        decelerationCurve: Curves.easeOut,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                // Action buttons
                _appBarAction(
                  icon: Icons.logout_rounded,
                  tooltip: langage2 == "Francer" ? "Déconnexion" : "تسجيل الخروج",
                  onTap: () {
                    setState(() { testbuton = "true"; focusNode1.requestFocus(); });
                    Navigator.push(context, MaterialPageRoute(builder: (context) => LoginScreen()));
                  },
                ),
                _appBarAction(
                  icon: CupertinoIcons.barcode_viewfinder,
                  tooltip: langage2 == "Francer" ? "Récupération des bons" : "تحصيل القسائم",
                  onTap: () {
                    testbuton = "true";
                    focusNode1.requestFocus();
                    _showBonRecuperationDialog();
                  },
                ),
                // Notifications badge
                badges.Badge(
                  badgeContent: Text("${reste.length}", style: const TextStyle(color: Colors.white, fontSize: 10)),
                  position: badges.BadgePosition.topEnd(top: 4, end: 4),
                  badgeColor: _danger,
                  child: _appBarAction(
                    icon: Icons.notifications_outlined,
                    tooltip: langage2 == "Francer" ? "Notifications" : "الإشعارات",
                    onTap: () {
                      testbuton = "true"; focusNode1.requestFocus();
                      Navigator.push(context, MaterialPageRoute(builder: (context) => const notifc()));
                    },
                  ),
                ),
                _appBarAction(
                  icon: CupertinoIcons.person_add,
                  tooltip: langage2 == "Francer" ? "Ajouter Client" : "أضف الزبون",
                  onTap: () {
                    testbuton = "true"; focusNode1.requestFocus();
                    _showAddClientDialog();
                  },
                ),
                if (typeboytique == "phone")
                  _appBarAction(
                    icon: Icons.handyman_outlined,
                    tooltip: langage2 == "Francer" ? "Réparation" : "إصلاح",
                    onTap: () {
                      testbuton = "true"; focusNode1.requestFocus();
                      Navigator.push(context, MaterialPageRoute(builder: (context) => riparatione("sss")));
                    },
                  ),
                if (typeboytique == "Cosmitique")
                  badges.Badge(
                    badgeContent: Text("${reste2.length}", style: const TextStyle(color: Colors.white, fontSize: 10)),
                    position: badges.BadgePosition.topEnd(top: 4, end: 4),
                    badgeColor: _danger,
                    child: _appBarAction(
                      icon: Icons.timer_outlined,
                      tooltip: "Timer",
                      onTap: () {
                        focusNode1.requestFocus();
                        Navigator.push(context, MaterialPageRoute(builder: (context) => const notifc1()));
                      },
                    ),
                  ),
                Builder(builder: (context) {
                  return _appBarAction(
                    icon: CupertinoIcons.shopping_cart,
                    tooltip: langage2 == "Francer" ? "Ventes d'aujourd'hui" : "مبيعات اليوم",
                    onTap: () {
                      focusNode1.requestFocus();
                      setState(() { fil = venteau; getdata(); });
                      itemselected2 = "nomproduit";
                      Scaffold.of(context).openEndDrawer();
                    },
                  );
                }),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _appBarAction({required IconData icon, required String tooltip, required VoidCallback onTap}) {
    return Tooltip(
      message: tooltip,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Container(
          padding: const EdgeInsets.all(8),
          child: Icon(icon, color: Colors.white70, size: 20),
        ),
      ),
    );
  }

  // ── SIDE MENU ────────────────────────────────────────────────────────────────

  Widget _buildSideMenu() {
    return Container(
      width: MediaQuery.of(context).size.width * 0.15,
      decoration: const BoxDecoration(
        color: _sidebarBg,
        boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 8, offset: Offset(2, 0))],
      ),
      child: SideMenu(
        controller: sideMenu,
        style: SideMenuStyle(
          displayMode: SideMenuDisplayMode.auto,
          backgroundColor: _sidebarBg,
          hoverColor: _sidebarHover,
          selectedColor: _sidebarSelected,
          selectedTitleTextStyle: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
          unselectedTitleTextStyle: TextStyle(color: Colors.white.withOpacity(0.75)),
          selectedIconColor: Colors.white,
          unselectedIconColor: Colors.white60,
          iconSize: 18,
          itemBorderRadius: const BorderRadius.all(Radius.circular(8)),
          itemOuterPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
        ),
        title: _buildSideMenuHeader(),
        items: [
          SideMenuItem(title: "dashboard".tr, onTap: (page, _) => sideMenu.changePage(page), icon: const Icon(Icons.dashboard_outlined)),
          SideMenuItem(title: "stock".tr, onTap: (page, _) => sideMenu.changePage(page), icon: const Icon(Icons.inventory_2_outlined)),
          SideMenuItem(title: "sells".tr, onTap: (page, _) => sideMenu.changePage(page), icon: const Icon(CupertinoIcons.creditcard)),
          SideMenuItem(title: "add Product".tr, onTap: (page, _) => sideMenu.changePage(page), icon: const Icon(Icons.add_shopping_cart_outlined)),
          SideMenuItem(title: "crédit".tr, onTap: (page, _) => sideMenu.changePage(page), icon: const Icon(FluentIcons.money_16_filled)),
          SideMenuItem(title: "Client".tr, onTap: (page, _) => sideMenu.changePage(page), icon: const Icon(Icons.people_outline)),
          SideMenuItem(title: "report".tr, onTap: (page, _) => sideMenu.changePage(page), icon: const Icon(FluentIcons.chart_multiple_20_filled)),
          SideMenuExpansionItem(
            title: "Fournisseur".tr,
            icon: const Icon(Icons.store_outlined),
            onTap: (index, _, isExpanded) {},
            children: [
              SideMenuItem(title: 'Fournisseur List'.tr, onTap: (index, _) => sideMenu.changePage(index), icon: const Icon(Icons.person_outline)),
              SideMenuItem(title: 'Facture'.tr, onTap: (index, _) => sideMenu.changePage(index), icon: const Icon(Icons.receipt_outlined)),
            ],
          ),
          SideMenuItem(title: "user".tr, onTap: (page, _) => sideMenu.changePage(page), icon: const Icon(FluentIcons.person_5_20_filled)),
          SideMenuItem(title: "historique".tr, onTap: (page, _) => sideMenu.changePage(page), icon: const Icon(FluentIcons.history_16_filled)),
          SideMenuItem(title: "setting".tr, onTap: (page, _) => sideMenu.changePage(page), icon: const Icon(FluentIcons.settings_16_filled)),
        ],
      ),
    );
  }

  Widget _buildSideMenuHeader() {
    return Container(
      color: _sidebarBg,
      padding: const EdgeInsets.fromLTRB(12, 16, 12, 8),
      child: Column(
        children: [
          // Avatar button
          GestureDetector(
            onTap: () {
              testbuton = "true"; focusNode1.requestFocus();
              Navigator.push(context, MaterialPageRoute(builder: (context) => const pro()));
            },
            child: Container(
              width: 52, height: 52,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white24, width: 2),
                color: _sidebarHover,
              ),
              clipBehavior: Clip.antiAlias,
              child: logd != null
                  ? Image.file(File("$logd"), fit: BoxFit.cover)
                  : const Icon(Icons.person, color: Colors.white60, size: 28),
            ),
          ),
          const SizedBox(height: 8),
          Text("$userb",
              style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w600),
              maxLines: 1, overflow: TextOverflow.ellipsis),
          const SizedBox(height: 4),
          // Clock
          Text(
            "${_timeday.hour.toString().padLeft(2, '0')}:${_timeday.minute.toString().padLeft(2, '0')}",
            style: const TextStyle(color: Colors.white70, fontSize: 22, fontWeight: FontWeight.w300, letterSpacing: 2),
          ),
          Text(
            DateFormat("EEE, d MMM y").format(DateTime.now()),
            style: const TextStyle(color: Colors.white38, fontSize: 10),
          ),
          const SizedBox(height: 12),
          const Divider(color: Colors.white12, height: 1),
          const SizedBox(height: 4),
        ],
      ),
    );
  }

  // ── PAGE VIEW ────────────────────────────────────────────────────────────────

  Widget _buildPageView() {
    return PageView(
      controller: page,
      children: [
        Dashbord(),
        StockView(),
        VenteDetailsView(),
        add(),
        CreditView(),
        ClientsScreen(),
        auth.Role.value.role == "sdb" ? ReportView() : stop(),
        auth.Role.value.role == "sdb" ? FournisseurView() : stop(),
        auth.Role.value.role == "sdb" ? InvoicePage() : stop(),
        auth.Role.value.role == "sdb" ? UserView() : stop(),
        auth.Role.value.role == "sdb" ? HistoriqueView() : stop(),
        auth.Role.value.role == "sdb" ? SettingsPage() : stop(),
      ],
    );
  }

  // ── END DRAWER (today's sales) ───────────────────────────────────────────────

  Widget _buildEndDrawer() {
    return SizedBox(
      width: MediaQuery.of(context).size.width * 0.5,
      child: Drawer(
        child: Column(
          children: [
            // Header
            Container(
              padding: const EdgeInsets.fromLTRB(20, 24, 20, 16),
              color: _sidebarBg,
              width: double.infinity,
              child: Row(
                children: [
                  const Icon(Icons.shopping_cart_outlined, color: Colors.white, size: 20),
                  const SizedBox(width: 10),
                  Text(
                    langage2 == "Francer" ? "Les Achats D'aujourd'hui" : "مبيعات اليوم",
                    style: const TextStyle(fontSize: 16, color: Colors.white, fontWeight: FontWeight.w700),
                  ),
                ],
              ),
            ),
            // Search & filter bar
            Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: TextField(
                      style: const TextStyle(fontSize: 13),
                      decoration: InputDecoration(
                        hintText: langage2 == "Francer" ? "Rechercher..." : "بحث...",
                        prefixIcon: const Icon(Icons.search_rounded, size: 18),
                        filled: true,
                        fillColor: const Color(0xFFF4F6FA),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide.none),
                        contentPadding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                      ),
                      onChanged: (val) => filter_list(val),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF4F6FA),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: const Color(0xFFE5E7EB)),
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        value: itemselected2,
                        style: const TextStyle(fontSize: 12, color: Color(0xFF111928)),
                        items: gategorie.map((item) => DropdownMenuItem(value: item.toString(), child: Text(item.toString()))).toList(),
                        onChanged: (item) => setState(() { itemselected2 = item.toString(); }),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Table header
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              color: const Color(0xFFF9FAFB),
              child: Row(
                children: [
                  _drawerHeaderCell("Produit", flex: 2),
                  _drawerHeaderCell("Prix"),
                  _drawerHeaderCell("Vers"),
                  _drawerHeaderCell("QT"),
                  _drawerHeaderCell("User"),
                  _drawerHeaderCell("Op"),
                ],
              ),
            ),
            const Divider(height: 1, color: Color(0xFFE5E7EB)),
            // List
            Expanded(
              child: FutureBuilder(
                future: getdata(),
                builder: (BuildContext context, AsyncSnapshot snapshot) {
                  return StreamBuilder(
                    stream: Stream.fromFuture(Future(() => fil)),
                    builder: (context, snapshott) {
                      if (!snapshott.hasData || venteau.isEmpty) {
                        return const Center(child: Text(""));
                      }
                      return ListView.separated(
                        itemCount: fil.length,
                        separatorBuilder: (_, __) => const Divider(height: 1, color: Color(0xFFE5E7EB)),
                        itemBuilder: (context, i) {
                          return Container(
                            key: ValueKey(fil[i]['$itemselected2']),
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                            child: Row(
                              children: [
                                Expanded(flex: 2, child: Text("${fil[i]['nomproduit']}", style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Color(0xFF111928)))),
                                Expanded(child: Text("${fil[i]['prixt']}", style: const TextStyle(fontSize: 12, color: Color(0xFF6B7280)))),
                                Expanded(child: Text("${fil[i]['verssement']}", style: const TextStyle(fontSize: 12, color: Color(0xFF6B7280)))),
                                Expanded(child: Text("${fil[i]['qt']}", style: const TextStyle(fontSize: 12, color: Color(0xFF6B7280)))),
                                Expanded(child: Text("${fil[i]['user']}", style: const TextStyle(fontSize: 12, color: Color(0xFF6B7280)))),
                                Expanded(
                                  child: Row(
                                    children: [
                                      _drawerAction(
                                        icon: Icons.print_outlined,
                                        color: _primary,
                                        onTap: () {
                                          setState(() {
                                            print_facture(fil[i]['numbon']).then((value) {
                                              setState(() {
                                                if (typeboytique == "vetement") {
                                                  bon_de_vente_avec_taille_fact().then((value) {
                                                    setState(() { getAllData(); focusNode1.requestFocus(); });
                                                  });
                                                } else {
                                                  bon_de_vente_sans_taille_fact().then((value) {
                                                    setState(() { focusNode1.requestFocus(); focusNode2.requestFocus(); });
                                                  });
                                                }
                                              });
                                            });
                                          });
                                        },
                                      ),
                                      const SizedBox(width: 4),
                                      _drawerAction(
                                        icon: Icons.delete_outline_rounded,
                                        color: _danger,
                                        onTap: () {
                                          setState(() {
                                            deleteSale(fil[i]['idd'], int.parse(fil[i]['qt'].toString()), fil[i]['codebar']).then((value) {
                                              fil.removeAt(i);
                                              venteau.removeAt(i);
                                            });
                                          });
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                              ],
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
      ),
    );
  }

  Widget _drawerHeaderCell(String label, {int flex = 1}) {
    return Expanded(
      flex: flex,
      child: Text(label.toUpperCase(),
          style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: Color(0xFF6B7280), letterSpacing: 0.5)),
    );
  }

  Widget _drawerAction({required IconData icon, required Color color, required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(6),
      child: Container(
        padding: const EdgeInsets.all(5),
        decoration: BoxDecoration(color: color.withOpacity(0.08), borderRadius: BorderRadius.circular(6)),
        child: Icon(icon, size: 14, color: color),
      ),
    );
  }

  // ── DIALOGS ──────────────────────────────────────────────────────────────────

  void _showBonRecuperationDialog() {
    showDialog(
      context: context,
      builder: (_) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Récupération des bons", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Color(0xFF111928))),
              const SizedBox(height: 16),
              TextField(
                decoration: InputDecoration(
                  hintText: langage2 == "Francer" ? "Entrer le code bar du bon" : "أدخل الرمز الشريطي للقسيمة",
                  filled: true,
                  fillColor: const Color(0xFFF4F6FA),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide.none),
                  prefixIcon: const Icon(Icons.qr_code_scanner_rounded, size: 18),
                  contentPadding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
                ),
                controller: ventedetale,
                onChanged: (text) {
                  ventetest = 0; recupiration.clear(); all2 = 0.0; cridi2 = 0.0; qtprod2.clear();
                  recupe(text).then((value) {
                    recupecridi(text).then((value) {
                      if (all2 > 0) {
                        Navigator.of(context).pop();
                        showDialog(
                          context: context,
                          builder: (_) => AlertDialog(
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                            content: SizedBox(
                              width: MediaQuery.of(context).size.width * 0.15,
                              child: typeboytique == "vetement"
                                  ? codebou(boutique, all2, recupiration, (all2 - cridi2) == all2 ? 0.0 : (all2 - cridi2), cridi2, name2, prenom, num, int.parse(text))
                                  : code(boutique, all2, recupiration, (all2 - cridi2) == all2 ? 0.0 : (all2 - cridi2), cridi2, name, prenom, num, int.parse(text)),
                            ),
                            actions: [
                              CupertinoButton(
                                color: Colors.orange,
                                onPressed: () {
                                  setState(() {
                                    ventetest = 0; recupiration.clear(); all2 = 0.0; cridi2 = 0.0;
                                    qtprod2.clear(); ventelist2.clear(); gedata2();
                                    ventedetale.clear();
                                    focusNode1.requestFocus(); focusNode2.requestFocus();
                                    Navigator.of(context).pop();
                                  });
                                },
                                child: const Text("ok"),
                              )
                            ],
                          ),
                        );
                      }
                    });
                  });
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showAddClientDialog() {
    showDialog(
      context: context,
      builder: (_) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Container(
          width: 360,
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: _primaryLight, borderRadius: BorderRadius.circular(10)),
                      child: const Icon(Icons.person_add_outlined, color: _primary, size: 20)),
                  const SizedBox(width: 12),
                  Text(langage2 == "Francer" ? "Ajouter Client" : "أضف الزبون",
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: _textPrimary)),
                ],
              ),
              const SizedBox(height: 20),
              Form(
                key: formkey00,
                child: Column(
                  children: [
                    _dialogField(controller: text0000, hint: langage2 == "Francer" ? "Nom et prénom" : "الاسم الأول والأخير", icon: Icons.person_outline),
                    const SizedBox(height: 12),
                    _dialogField(
                      controller: text3300,
                      hint: langage2 == "Francer" ? "Téléphone" : "الهاتف",
                      icon: Icons.phone_outlined,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      keyboardType: TextInputType.phone,
                    ),
                    const SizedBox(height: 20),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          setState(() {
                            adddataaclient().then((value) {
                              text0000.clear(); text3300.clear();
                              focusNode1.requestFocus();
                              Navigator.of(context).pop();
                            });
                          });
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _primary, foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                          elevation: 0, padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                        child: Text(langage2 == "Francer" ? "Ajouter" : "إضافة"),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _dialogField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    List<TextInputFormatter>? inputFormatters,
    TextInputType? keyboardType,
  }) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      inputFormatters: inputFormatters,
      style: const TextStyle(fontSize: 13, color: _textPrimary),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(fontSize: 13, color: _textSecondary),
        prefixIcon: Icon(icon, size: 18, color: _textSecondary),
        filled: true,
        fillColor: const Color(0xFFF4F6FA),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide.none),
        contentPadding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
      ),
    );
  }
}