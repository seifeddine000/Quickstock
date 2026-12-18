import 'dart:convert';
import 'dart:io';

import 'package:barcode_widget/barcode_widget.dart';
import 'package:firedart/firedart.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_typeahead/flutter_typeahead.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:quickcounts/Model/Category.dart';
import 'package:quickcounts/Model/Invoce.dart';
import 'package:quickcounts/Model/newproduct.dart';
import 'package:quickcounts/Model/product.dart';

import 'package:quickcounts/all/historique/kistfourniseur.dart';

import 'package:http/http.dart' as http;
import 'dart:math';
import 'package:pdf/widgets.dart' as pw;
import 'package:intl/intl.dart';
import 'package:quickcounts/all/satate/DDD.dart';
import 'package:quickcounts/const/Colorconst.dart';
import 'package:quickcounts/controleur/Auth.dart';
import 'package:quickcounts/controleur/Category.dart';
import 'package:quickcounts/controleur/Invoce.dart';
import 'package:quickcounts/controleur/invocenew.dart' as newco;
import 'package:quickcounts/veiw/Add%20newproduct/invocecalculation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:quickcounts/all/satate/test.dart';
import 'package:quickcounts/inscri/enter.dart';

import '../../inscri/datarecherche.dart';

class add extends StatefulWidget {
  const add({Key? key}) : super(key: key);

  @override
  _addState createState() => _addState();
}

class _addState extends State<add> {
  final _formKey = GlobalKey<FormState>();
  final newco.ProductInvoiceController controllerinvoce =
  Get.put(newco.ProductInvoiceController());

  final InvoiceController controller = Get.put(InvoiceController());
  TextEditingController Productname      = TextEditingController();
  TextEditingController Reference        = TextEditingController();
  TextEditingController text2            = TextEditingController();
  TextEditingController prixgros         = TextEditingController();
  TextEditingController Prixtotal        = TextEditingController();
  TextEditingController Barcodtext       = TextEditingController();
  TextEditingController text6            = TextEditingController();
  TextEditingController text7            = TextEditingController();
  TextEditingController text8            = TextEditingController();
  TextEditingController text9            = TextEditingController();
  TextEditingController text10           = TextEditingController();
  TextEditingController Stockunit        = TextEditingController();
  TextEditingController quantite1111     = TextEditingController();
  TextEditingController quantiteParCarton = TextEditingController();
  TextEditingController prixParCarton    = TextEditingController();

  // ── NEW: declared here so Obx() works inside the dialog ─
  final RxBool showPrice = true.obs;
  // ────────────────────────────────────────────────────────

  bool seif = true;
  final _formkey = GlobalKey<FormState>();
  final formkey  = GlobalKey<FormState>();

  final dm = Barcode.dataMatrix();

  late List test = [];
  CategoryController controleurCategory = Get.put(CategoryController());
  var num1;
  var quantite    = 0;
  var quantiterst = 0;
  late List testd = [];
  var mott;
  var telephonee;
  var userb;
  String nomf = "user";
  String numf = "000000";
  late List codebar1        = [];
  late List List_de_produit = [];
  late List les_meme_produit = [];
  var prixM = 0.00;

  getmotdepass() async {
    SharedPreferences mot   = await SharedPreferences.getInstance();
    mott                    = mot.getString("motdepass");
    SharedPreferences mottt = await SharedPreferences.getInstance();
    telephonee              = mottt.getString("ppp");
    SharedPreferences use   = await SharedPreferences.getInstance();
    userb                   = use.getString("user");
  }

  Future gedaata() async {
    var response     = await http.get(Uri.parse("http://localhost/jam3iya/venteh.php"));
    var responsebody = jsonDecode(response.body);
    testd            = responsebody;
    return responsebody;
  }

  Future cri31(nom) async {
    var response = await http.post(
        Uri.parse("http://localhost/jam3iya/suppro.php"),
        body: {"nom": nom});
  }

  List<ProductInInvoice> facture = [];
  var t         = 0;
  var t_facture = 0;

  Future getdatat_produit() async {
    var response     = await http.get(Uri.parse("http://localhost/jam3iya/vented.php"));
    var responsebody = jsonDecode(response.body);
    List_de_produit  = responsebody;
    return responsebody;
  }

  Future calcule_myn() async {
    prixM = 0;
    prixM = (((double.parse(prixgros.text)) / (les_meme_produit.length + 1)));
  }

  Future verifie_code_bar() async {
    for (var i = 0; i <= test.length - 1; i++) {
      codebar1.add(test[i]["codebar"]);
    }
  }

  Random random = Random();
  var num;

  numbre() async {
    num  = await lastelment[0]["MAX(idd)"] + 1;
    num1 = num;
    return num;
  }

  late List lastelment = [];

  Future gedata() async {
    var response     = await http.get(Uri.parse("http://localhost/jam3iya/vessale.php"));
    var responsebody = jsonDecode(response.body);
    test             = responsebody;
    getlast().then((value) {
      numbre();
    });
    return responsebody;
  }

  InputDecoration myInputDecoration(String labelText) {
    return InputDecoration(
      labelText: labelText,
      border: const OutlineInputBorder(),
      enabledBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: Colors.grey)),
      focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colorproject.pemerycolor)),
      errorBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: Colors.red)),
      focusedErrorBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: Colors.red)),
    );
  }

  final FocusNode focus1 = FocusNode();
  final FocusNode focus2 = FocusNode();
  final FocusNode focus3 = FocusNode();
  final FocusNode focus4 = FocusNode();
  final FocusNode focus5 = FocusNode();
  final FocusNode focus6 = FocusNode();
  final FocusNode focus7 = FocusNode();

  @override
  void dispose() {
    Barcodtext.dispose();
    Productname.dispose();
    Reference.dispose();
    Stockunit.dispose();
    prixgros.dispose();
    Prixtotal.dispose();
    text7.dispose();
    quantiteParCarton.dispose();
    prixParCarton.dispose();
    focus1.dispose();
    focus2.dispose();
    focus3.dispose();
    focus4.dispose();
    focus5.dispose();
    focus6.dispose();
    focus7.dispose();
    super.dispose();
  }

  Future getlast() async {
    var response     = await http.get(Uri.parse("http://localhost/jam3iya/lastelment.php"));
    var responsebody = jsonDecode(response.body);
    lastelment       = responsebody;
    return responsebody;
  }

  var ress = 0;

  Future adddataa(id) async {
    var response = await http.post(
        Uri.parse("http://localhost/jam3iya/modproduit.php"),
        body: {
          "id":              id,
          "nomproduit":      Productname.text,
          "prixg":           prixgros.text,
          "prixt":           Prixtotal.text,
          "priixbini":       (double.parse(Prixtotal.text) - double.parse(prixgros.text)).toString(),
          "stock":           (int.parse(Stockunit.text) + quantite).toString(),
          "qte_par_carton":  quantiteParCarton.text.isEmpty ? "0" : quantiteParCarton.text,
          "prix_par_carton": prixParCarton.text.isEmpty ? "0" : prixParCarton.text,
        });
  }

  Future modetat(id) async {
    var response = await http.post(
        Uri.parse("http://localhost/jam3iya/modetat.php"),
        body: {"id": id, "etat": "treu"});
  }

  Future modetatvente(id) async {
    var response = await http.post(
        Uri.parse("http://localhost/jam3iya/modvente.php"),
        body: {"id": id, "etat": "false"});
  }

  final doc = pw.Document();

  Future adddata(prixg) async {
    int randomNumber = random.nextInt(1000);
    var response = await http.post(
        Uri.parse("http://localhost/jam3iya/addclass.php"),
        body: {
          "id":              num.toString(),
          "nomproduit":      Productname.text,
          "prixg":           prixgros.text,
          "Reference":       Reference.text,
          "prixt":           Prixtotal.text,
          "priixbini":       (double.parse(Prixtotal.text) - double.parse(prixgros.text)).toString(),
          "codebar":         Barcodtext.text,
          "stock":           (int.parse(Stockunit.text) + 0).toString(),
          "time":            DateFormat.yMMMEd().format(DateTime.now()),
          "exp":             text6.text,
          "prixt2":          text7.text,
          "fornuseur":       text9.text,
          "numfornuseur":    text10.text,
          "prixg2":          prixg.toString(),
          "qtac":            Stockunit.text,
          "Category":        controleurCategory.selectedCategory.value!.name,
          "priixbini2":      (double.parse(Prixtotal.text) - double.parse(prixg)).toString(),
          "qte_par_carton":  quantiteParCarton.text.isEmpty ? "0" : quantiteParCarton.text,
          "prix_par_carton": prixParCarton.text.isEmpty ? "0" : prixParCarton.text,
        });
  }

  var boutique;

  getboutique() async {
    SharedPreferences boutiquee = await SharedPreferences.getInstance();
    boutique = boutiquee.getString("boutique");
  }

  late List calcule_tout;
  var prix = 0;
  double alphaa = 100;
  var bluee  = 12;
  var greeen = 142;
  var reed   = 240;
  var langage2;

  getall() async {
    SharedPreferences aplpha  = await SharedPreferences.getInstance();
    SharedPreferences langage = await SharedPreferences.getInstance();
    setState(() {
      alphaa   = aplpha.getDouble("alpha")!;
      bluee    = aplpha.getInt("blue")!;
      reed     = aplpha.getInt("red")!;
      greeen   = aplpha.getInt("green")!;
      langage2 = langage.getString("langage");
    });
  }

  Future addstock() async {
    http.post(
        Uri.parse("https://calculate-8e7b0-default-rtdb.firebaseio.com/stock.json"),
        body: json.encode({
          "id":         num.toString(),
          "nomproduit": Productname.text,
          "prixg":      prixgros.text,
          "prixt":      Prixtotal.text,
          "priixbini":  (int.parse(Prixtotal.text) - int.parse(prixgros.text)).toString(),
          "codebar":    Barcodtext.text,
          "stock":      (int.parse(Stockunit.text) + ress).toString(),
          "time":       DateFormat.yMMMEd().format(DateTime.now()),
          "date":       DateFormat("yyyy-MM-dd").format(DateTime.now()),
          'yearr':      '${DateTime.now().year}',
          "mois":       DateFormat("yyyy-MM").format(DateTime.now()),
        }));
  }

  setSearchParam(String caseNumber) {
    List<String> caseSearchList = [];
    String temp = "";
    for (int i = 0; i < caseNumber.length; i++) {
      temp = temp + caseNumber[i];
      caseSearchList.add(temp);
    }
    return caseSearchList;
  }

  cloud() async {
    CollectionReference grocerycollextion =
    Firestore.instance.collection("stock");
    await grocerycollextion.add({
      "id":         num.toString(),
      "nomproduit": Productname.text,
      "prixg":      prixgros.text,
      "prixt":      Prixtotal.text,
      "priixbini":  (int.parse(Prixtotal.text) - int.parse(prixgros.text)).toString(),
      "codebar":    Barcodtext.text,
      "stock":      (int.parse(Stockunit.text) + ress).toString(),
      "time":       DateFormat.yMMMEd().format(DateTime.now()),
      "date":       DateFormat("yyyy-MM-dd").format(DateTime.now()),
      'yearr':      '${DateTime.now().year}',
      "mois":       DateFormat("yyyy-MM").format(DateTime.now()),
      "telephone":  telephonee,
      "user":       boutique,
      "qt":         (int.parse(Stockunit.text) + quantite).toString(),
      "etat":       "true",
      "caseSearch": setSearchParam(Productname.text),
    }).then((value) => () {
      setState(() {});
    });
  }

  var typeboytique;
  var uservende;

  getboutiquelist() async {
    SharedPreferences lit = await SharedPreferences.getInstance();
    typeboytique = lit.getString("typedeboutique")!;
  }

  @override
  void initState() {
    super.initState();
    gedata();
    controleurCategory.fetchCategories();
    numbre();
    getboutique();
    gedaata();
    setState(() {
      getdatat_produit();
      getall();
      getboutiquelist();
    });
    getmotdepass();
    prixParCarton.addListener(_updateUnitPrice);
    quantiteParCarton.addListener(_updateUnitPrice);
  }

  void _updateUnitPrice() {
    if (prixParCarton.text.isNotEmpty && quantiteParCarton.text.isNotEmpty) {
      try {
        double prixBox = double.parse(prixParCarton.text);
        int qteBox     = int.parse(quantiteParCarton.text);
        if (qteBox > 0) {
          prixgros.text = (prixBox / qteBox).toStringAsFixed(2);
        }
      } catch (e) {
        // silent fail
      }
    }
  }

  AuthController auth = Get.put(AuthController());
  double w = 0.01;

  Future<void> fetchProductByBarcode(String barcode) async {
    if (barcode.isEmpty) return;
    try {
      final response = await http.post(
        Uri.parse("http://localhost/jam3iya/getproduct.php"),
        body: {'codebar': barcode},
      );
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data != null && data['codebar'] != null) {
          final product = ProductModel.fromJson(data);
          Productname.text = product.nomproduit ?? '';
          Barcodtext.text  = product.codebar ?? '';
          Reference.text   = product.reference ?? '';
          Stockunit.text   = product.stock.toString() ?? '';
          prixgros.text    = product.prixg.toString() ?? '';
          Prixtotal.text   = product.prixt.toString() ?? '';
          text7.text       = product.prixt2.toString() ?? '';
        } else {
          Get.snackbar("Not Found", "No product found with this barcode");
        }
      } else {
        Get.snackbar("Error", "Failed to fetch product from server");
      }
    } catch (e) {
      Get.snackbar("Error", "Exception occurred: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Card(
              elevation: 20,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        SizedBox(width: MediaQuery.of(context).size.width * 0.005),
                        Text(
                          "Ajouter produit".tr,
                          style: GoogleFonts.oswald(
                              fontSize: MediaQuery.of(context).size.width * 0.021),
                          textAlign: TextAlign.start,
                        ),
                        SizedBox(width: MediaQuery.of(context).size.width * 0.12),
                        Container(
                          width: MediaQuery.of(context).size.width * 0.23,
                          child: Center(
                            child: Card(
                              elevation: 20,
                              shape: const RoundedRectangleBorder(
                                  borderRadius: BorderRadius.all(Radius.circular(10))),
                              child: TextButton(
                                child: Center(
                                  child: StreamBuilder(
                                    stream: Stream.fromFuture(Future(() => num1)),
                                    builder: (context, snapshott) {
                                      if (!snapshott.hasData) {
                                        return Row(
                                          children: [
                                            Text("construie code bar".tr,
                                                style: const TextStyle(fontSize: 17)),
                                            IconButton(
                                              onPressed: () {
                                                setState(() {
                                                  gedata().then((value) {
                                                    setState(() {
                                                      for (var t = 0;
                                                      t <= test.length - 1;
                                                      t++) {
                                                        if (test[t]["numbon"] ==
                                                            (num1 * 1999 * 1998 * 09)
                                                                .toString()) {
                                                          showDialog(
                                                            context: context,
                                                            builder: (_) => AlertDialog(
                                                              content: Text(
                                                                  langage2 == "Francer"
                                                                      ? "le code bar exist deja "
                                                                      : "هذا الرمز متواجد "),
                                                              actions: [
                                                                TextButton(
                                                                  onPressed: () {
                                                                    numbre();
                                                                    Barcodtext.text =
                                                                        (num1 * 1999 * 1998 * 09)
                                                                            .toString();
                                                                    Navigator.of(context).pop();
                                                                  },
                                                                  child: Text(langage2 == "Francer"
                                                                      ? "oki"
                                                                      : "نعم"),
                                                                )
                                                              ],
                                                            ),
                                                          );
                                                        } else {
                                                          Barcodtext.text =
                                                              (num1 * 1999 * 1998 * 09).toString();
                                                          numbre();
                                                        }
                                                      }
                                                    });
                                                  });
                                                });
                                              },
                                              icon: const Icon(Icons.create, color: Colors.red),
                                            )
                                          ],
                                        );
                                      }
                                      return Center(
                                        child: Column(
                                          children: [
                                            Text("construie code bar".tr,
                                                style: const TextStyle(fontSize: 15)),
                                            BarcodeWidget(
                                              barcode: Barcode.code128(),
                                              data: (num1 * 1999 * 1998 * 09).toString(),
                                              width: MediaQuery.of(context).size.width * 0.14,
                                              height: MediaQuery.of(context).size.height * 0.06,
                                            ),
                                          ],
                                        ),
                                      );
                                    },
                                  ),
                                ),
                                onPressed: () {
                                  setState(() {
                                    gedata().then((value) {
                                      setState(() {
                                        for (var t = 0; t <= test.length - 1; t++) {
                                          if (test[t]["numbon"] ==
                                              (num1 * 1999 * 1998 * 09).toString()) {
                                            showDialog(
                                              context: context,
                                              builder: (_) => AlertDialog(
                                                content: Text(langage2 == "Francer"
                                                    ? "le code bar exist deja "
                                                    : "هذا الرمز متواجد "),
                                                actions: [
                                                  TextButton(
                                                    onPressed: () {
                                                      numbre();
                                                      Barcodtext.text =
                                                          (num1 * 1999 * 1998 * 09).toString();
                                                      Navigator.of(context).pop();
                                                    },
                                                    child: Text(langage2 == "Francer"
                                                        ? "oki"
                                                        : "نعم"),
                                                  )
                                                ],
                                              ),
                                            );
                                          } else {
                                            Barcodtext.text =
                                                (num1 * 1999 * 1998 * 09).toString();
                                            numbre();
                                          }
                                        }
                                      });
                                    });
                                  });
                                },
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(width: MediaQuery.of(context).size.width * 0.05),
                        Expanded(
                          child: SizedBox(
                            child: Form(
                              key: _formKey,
                              child: SizedBox(
                                width: MediaQuery.of(context).size.width * 0.3,
                                child: Column(
                                  children: [
                                    const SizedBox(height: 10),

                                    // Codebar + search
                                    Row(children: [
                                      Expanded(
                                        child: TextFormField(
                                          controller: Barcodtext,
                                          focusNode: focus1,
                                          textInputAction: TextInputAction.next,
                                          onFieldSubmitted: (_) {
                                            fetchProductByBarcode(Barcodtext.text);
                                            FocusScope.of(context).requestFocus(focus2);
                                          },
                                          decoration: myInputDecoration('Codebar'.tr),
                                          validator: (value) => value == null || value.isEmpty
                                              ? 'Required'.tr
                                              : null,
                                        ),
                                      ),
                                      const SizedBox(width: 5),
                                      Expanded(
                                        child: SizedBox(
                                          width: MediaQuery.of(context).size.width * 0.22,
                                          child: TypeAheadField<userr>(
                                            textFieldConfiguration: TextFieldConfiguration(
                                              decoration: InputDecoration(
                                                border: const OutlineInputBorder(
                                                    borderRadius:
                                                    BorderRadius.all(Radius.circular(7))),
                                                prefixIcon: const Icon(Icons.search),
                                                hintText: "le Nom  du produit".tr,
                                              ),
                                            ),
                                            suggestionsCallback: userrApi.getuser,
                                            itemBuilder: (context, userr? suggestion) {
                                              final user = suggestion!;
                                              return ListTile(
                                                title: Text(user.name),
                                                subtitle: Row(children: [
                                                  Text(user.codebar),
                                                  const SizedBox(child: Text(" / ")),
                                                  Text(user.datee),
                                                ]),
                                              );
                                            },
                                            onSuggestionSelected: (userr? suggestion) {
                                              final user = suggestion!;
                                              fetchProductByBarcode(user.codebar);
                                            },
                                          ),
                                        ),
                                      ),
                                    ]),

                                    const SizedBox(height: 10),

                                    TextFormField(
                                      controller: Productname,
                                      focusNode: focus2,
                                      textInputAction: TextInputAction.next,
                                      onFieldSubmitted: (_) =>
                                          FocusScope.of(context).requestFocus(focus3),
                                      decoration: myInputDecoration('Product Name'.tr),
                                      validator: (value) => value == null || value.isEmpty
                                          ? 'Required'.tr
                                          : null,
                                    ),

                                    const SizedBox(height: 10),

                                    Obx(() => DropdownButtonFormField<Category>(
                                      value: controleurCategory.selectedCategory.value,
                                      decoration: InputDecoration(
                                        labelText: "Select Category".tr,
                                        contentPadding: const EdgeInsets.symmetric(
                                            horizontal: 12, vertical: 10),
                                        border: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(8)),
                                        enabledBorder: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(8),
                                          borderSide: const BorderSide(
                                              color: Colors.grey, width: 1.0),
                                        ),
                                        focusedBorder: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(8),
                                          borderSide: const BorderSide(
                                              color: Colors.teal, width: 2.0),
                                        ),
                                      ),
                                      items: controleurCategory.categories.map((cat) {
                                        return DropdownMenuItem(
                                            value: cat, child: Text(cat.name));
                                      }).toList(),
                                      onChanged: (val) {
                                        controleurCategory.selectedCategory.value = val!;
                                      },
                                    )),

                                    const SizedBox(height: 10),

                                    Center(
                                      child: TypeAheadField<Fournisseur>(
                                        textFieldConfiguration: TextFieldConfiguration(
                                          decoration: InputDecoration(
                                            border: const OutlineInputBorder(
                                                borderRadius:
                                                BorderRadius.all(Radius.circular(7))),
                                            prefixIcon: const Icon(Icons.search),
                                            hintText: text8.text.isEmpty
                                                ? "le Nom  du fournisseur".tr
                                                : text8.text,
                                          ),
                                        ),
                                        suggestionsCallback: FournisseurApi.getuser,
                                        itemBuilder:
                                            (context, Fournisseur? suggestion) {
                                          final user = suggestion!;
                                          return ListTile(
                                            title: Text(user.nomfornuseur),
                                            subtitle: Row(children: [
                                              Text(user.numfornuseur),
                                              const SizedBox(child: Text(" / ")),
                                              Text(user.numfornuseur),
                                            ]),
                                          );
                                        },
                                        onSuggestionSelected:
                                            (Fournisseur? suggestion) {
                                          final user = suggestion!;
                                          setState(() {
                                            nomf       = user.nomfornuseur;
                                            numf       = user.numfornuseur;
                                            text8.text = user.nomfornuseur;
                                          });
                                        },
                                      ),
                                    ),

                                    const SizedBox(height: 10),

                                    TextFormField(
                                      controller: Reference,
                                      focusNode: focus3,
                                      textInputAction: TextInputAction.next,
                                      onFieldSubmitted: (_) =>
                                          FocusScope.of(context).requestFocus(focus4),
                                      decoration: myInputDecoration('Reference'.tr),
                                      validator: (value) =>
                                      value == null || value.isEmpty ? 'Required' : null,
                                    ),

                                    const SizedBox(height: 10),

                                    TextFormField(
                                      controller: prixParCarton,
                                      keyboardType: TextInputType.number,
                                      textInputAction: TextInputAction.next,
                                      decoration: myInputDecoration('Prix par carton'.tr),
                                      validator: (value) {
                                        if (value == null || value.isEmpty) return 'Required'.tr;
                                        if (double.tryParse(value) == null ||
                                            double.parse(value) < 0)
                                          return 'Enter a valid number'.tr;
                                        return null;
                                      },
                                    ),

                                    const SizedBox(height: 10),

                                    TextFormField(
                                      controller: quantiteParCarton,
                                      keyboardType: TextInputType.number,
                                      textInputAction: TextInputAction.next,
                                      decoration: myInputDecoration('Quantité par carton'.tr),
                                      validator: (value) {
                                        if (value == null || value.isEmpty) return 'Required'.tr;
                                        final q = int.tryParse(value);
                                        if (q == null || q <= 0)
                                          return 'Enter valid quantity'.tr;
                                        return null;
                                      },
                                    ),

                                    const SizedBox(height: 10),

                                    TextFormField(
                                      controller: Stockunit,
                                      focusNode: focus4,
                                      textInputAction: TextInputAction.next,
                                      onFieldSubmitted: (_) =>
                                          FocusScope.of(context).requestFocus(focus5),
                                      decoration: myInputDecoration('Quantity'.tr),
                                      keyboardType: TextInputType.number,
                                      validator: (value) {
                                        if (value == null || value.isEmpty) return 'Required'.tr;
                                        final number = double.tryParse(value);
                                        if (number == null || number < 0)
                                          return 'Enter a valid number'.tr;
                                        return null;
                                      },
                                    ),

                                    const SizedBox(height: 10),

                                    TextFormField(
                                      controller: prixgros,
                                      focusNode: focus5,
                                      textInputAction: TextInputAction.next,
                                      onFieldSubmitted: (_) =>
                                          FocusScope.of(context).requestFocus(focus6),
                                      decoration: myInputDecoration('Wholesale Price'.tr),
                                      keyboardType: TextInputType.number,
                                      validator: (value) {
                                        if (value == null || value.isEmpty) return 'Required'.tr;
                                        final number = double.tryParse(value);
                                        if (number == null || number < 0)
                                          return 'Enter a valid number'.tr;
                                        return null;
                                      },
                                    ),

                                    const SizedBox(height: 10),

                                    TextFormField(
                                      controller: Prixtotal,
                                      focusNode: focus6,
                                      textInputAction: TextInputAction.next,
                                      onFieldSubmitted: (_) =>
                                          FocusScope.of(context).requestFocus(focus7),
                                      decoration: myInputDecoration('Retail Price'.tr),
                                      keyboardType: TextInputType.number,
                                      validator: (value) {
                                        if (value == null || value.isEmpty) return 'Required'.tr;
                                        final retail     = double.tryParse(value);
                                        final wholesale  = double.tryParse(prixgros.text);
                                        if (retail == null) return 'Enter a valid number'.tr;
                                        if (wholesale != null && retail < wholesale)
                                          return 'Retail must be >= wholesale'.tr;
                                        return null;
                                      },
                                    ),

                                    const SizedBox(height: 10),

                                    TextFormField(
                                      controller: text7,
                                      focusNode: focus7,
                                      textInputAction: TextInputAction.done,
                                      decoration: myInputDecoration('Discount Price'.tr),
                                      keyboardType: TextInputType.number,
                                      validator: (value) {
                                        if (value == null || value.isEmpty) return 'Required'.tr;
                                        final discount  = double.tryParse(value);
                                        final wholesale = double.tryParse(prixgros.text);
                                        if (discount == null) return 'Enter a valid number'.tr;
                                        if (wholesale != null && discount < wholesale)
                                          return 'Discount must be >= wholesale'.tr;
                                        return null;
                                      },
                                    ),

                                    const SizedBox(height: 20),

                                    Row(children: [
                                      SizedBox(
                                          width: MediaQuery.of(context).size.width * 0.005),
                                      ElevatedButton(
                                        onPressed: () {
                                          setState(() {
                                            controller.createInvoice(Invoice(
                                              fournisseurId:   int.parse(numf),
                                              fournisseurname: nomf,
                                              dateFacture:
                                              DateFormat.yMMMEd().format(DateTime.now()),
                                              note:        "",
                                              totalAmount:
                                              controllerinvoce.prix_totale_seul_factur.value,
                                              products: facture,
                                            ));
                                            controllerinvoce.fetchProductsInInvoices();
                                            controllerinvoce.prix_totale_seul_factur.value = 0.0;
                                            facture.clear();
                                          });
                                        },
                                        child: Text("autre Facture".tr),
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor:
                                          Color.fromRGBO(reed, greeen, bluee, alphaa),
                                          elevation: 0,
                                        ),
                                      ),
                                      SizedBox(
                                          width: MediaQuery.of(context).size.width * 0.005),

                                      // ── AJOUTER button ──────────────────────────
                                      ElevatedButton(
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor:
                                          Color.fromRGBO(reed, greeen, bluee, alphaa),
                                          elevation: 0,
                                        ),
                                        onPressed: () {
                                          if (_formKey.currentState!.validate()) {
                                            // ─────────────────────────────────────
                                            // SINGLE dialog — quantity + price toggle
                                            // (removed the duplicate nested dialog)
                                            // ─────────────────────────────────────
                                            showDialog(
                                              context: context,
                                              builder: (_) => AlertDialog(
                                                title: Text(
                                                    "Choisissez la quantité à imprimer".tr),
                                                content: Column(
                                                  mainAxisSize: MainAxisSize.min,
                                                  children: [
                                                    // Quantity field
                                                    TextFormField(
                                                      textInputAction: TextInputAction.next,
                                                      decoration: InputDecoration(
                                                        icon: const Icon(Icons.paste_rounded),
                                                        border: const OutlineInputBorder(
                                                            borderRadius: BorderRadius.all(
                                                                Radius.circular(7))),
                                                        hintText:  "La quantité à imprimer".tr,
                                                        labelText: "La quantité à imprimer".tr,
                                                      ),
                                                      controller: quantite1111,
                                                      keyboardType: TextInputType.number,
                                                      inputFormatters: [
                                                        FilteringTextInputFormatter.digitsOnly
                                                      ],
                                                    ),

                                                    const SizedBox(height: 16),

                                                    // ── Price visibility toggle ──────────
                                                    Obx(() => Row(children: [
                                                      const Icon(Icons.price_check,
                                                          size: 18, color: Colors.grey),
                                                      const SizedBox(width: 10),
                                                      Expanded(
                                                        child: Text(
                                                          "Afficher le prix".tr,
                                                          style: const TextStyle(
                                                              fontSize: 14),
                                                        ),
                                                      ),
                                                      Switch(
                                                        value: showPrice.value,
                                                        onChanged: (v) =>
                                                        showPrice.value = v,
                                                        activeColor: Colors.deepPurple,
                                                      ),
                                                    ])),
                                                    // ── END toggle ───────────────────────
                                                  ],
                                                ),
                                                actions: [
                                                  CupertinoButton(
                                                    child: Text("oui".tr),
                                                    onPressed: () {
                                                      Navigator.of(context).pop();
                                                      // Step 2: printer preview
                                                      showDialog(
                                                        context: context,
                                                        builder: (_) => AlertDialog(
                                                          content: CodebareprinterSmall(
                                                            Barcodtext.text,
                                                            // ── empty = price hidden ──
                                                            showPrice.value
                                                                ? Prixtotal.text
                                                                : "",
                                                            Productname.text,
                                                            int.parse(Stockunit.text),
                                                            int.parse(quantite1111.text),
                                                            typeboytique == "Cosmitique"
                                                                ? "exp: ${text6.text}"
                                                                : "",
                                                          ),
                                                          actions: [
                                                            CupertinoButton(
                                                              color: Colors.deepPurple,
                                                              onPressed: () async {
                                                                facture.add(ProductInInvoice(
                                                                  productName: Productname.text,
                                                                  codebar:    Barcodtext.text,
                                                                  quantity:   (int.parse(Stockunit.text) + 0),
                                                                  unitPrice:  double.parse(prixgros.text),
                                                                  totalPrice: double.parse(Prixtotal.text),
                                                                  exp:        text6.text,
                                                                ));

                                                                if (seif == true) {
                                                                  controllerinvoce
                                                                      .fetchProductsInInvoices();
                                                                  setState(() {
                                                                    ress = 0;
                                                                    adddata(prixgros.text)
                                                                        .then((value) {
                                                                      controllerinvoce
                                                                          .prix_totale_seul_factur
                                                                          .value =
                                                                          controllerinvoce
                                                                              .prix_totale_seul_factur
                                                                              .value +
                                                                              (double.parse(prixgros.text) *
                                                                                  double.parse(
                                                                                      Stockunit
                                                                                          .text));
                                                                      controllerinvoce
                                                                          .prix_totale_factur
                                                                          .value =
                                                                          controllerinvoce
                                                                              .prix_totale_factur
                                                                              .value +
                                                                              (double.parse(prixgros.text) *
                                                                                  double.parse(
                                                                                      Stockunit
                                                                                          .text));

                                                                      Productname.clear();
                                                                      text2.clear();
                                                                      Reference.clear();
                                                                      prixgros.clear();
                                                                      Prixtotal.clear();
                                                                      Barcodtext.clear();
                                                                      text6.clear();
                                                                      text7.clear();
                                                                      Stockunit.clear();
                                                                      quantiteParCarton.clear();
                                                                      prixParCarton.clear();
                                                                      les_meme_produit.clear();

                                                                      setState(() {
                                                                        gedata().then((value) {
                                                                          List_de_produit.clear();
                                                                          getdatat_produit();
                                                                          numbre();
                                                                          Navigator.of(context)
                                                                              .pop();
                                                                        });
                                                                      });
                                                                    });
                                                                  });
                                                                } else {
                                                                  // ... (rest of your else logic remains unchanged)
                                                                }
                                                              },
                                                              child: Text("ajouter".tr),
                                                            ),
                                                          ],
                                                        ),
                                                      );
                                                    },
                                                  ),
                                                ],
                                              ),
                                            );
                                          }
                                        },
                                        child: Text("ajouter".tr,
                                            style: const TextStyle(fontSize: 20)),
                                      ),
                                      // ────────────────────────────────────────────
                                    ]),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),

                        // Stats cards
                        Expanded(
                          child: SizedBox(
                            child: Wrap(
                              crossAxisAlignment: WrapCrossAlignment.start,
                              children: [
                                SizedBox(width: MediaQuery.of(context).size.width * 0.01),
                                auth.Role.value.role == "sdb"
                                    ? _buildStatCard(
                                    "Total".tr,
                                    "${controllerinvoce.prix_totale_factur.value}",
                                    Icons.monetization_on,
                                    Colors.green)
                                    : const SizedBox.shrink(),
                                SizedBox(width: MediaQuery.of(context).size.width * 0.01),
                                auth.Role.value.role == "sdb"
                                    ? _buildStatCard(
                                    "Total Invoce".tr,
                                    "${controllerinvoce.prix_totale_seul_factur.value}",
                                    Icons.monetization_on,
                                    Colors.red)
                                    : const SizedBox.shrink(),
                                SizedBox(width: MediaQuery.of(context).size.width * 0.01),
                                auth.Role.value.role == "sdb"
                                    ? _buildStatCard(
                                    "product nembre".tr,
                                    "${facture.length}",
                                    Icons.account_box,
                                    Colors.purple)
                                    : const SizedBox.shrink(),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: MediaQuery.of(context).size.height * 0.01),

                    ListTile(
                      title: Text("📄 Factures des Fournisseurs".tr,
                          style: const TextStyle(fontSize: 25)),
                    ),

                    Container(
                      height: MediaQuery.of(context).size.height * 0.5,
                      width: MediaQuery.of(context).size.width,
                      child: ProductInvoiceView(),
                    ),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(
      String title, String value, IconData icon, Color color) {
    return Container(
      width: 180,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
              color: Colors.black12, blurRadius: 4, offset: const Offset(0, 2)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                  color: color.withOpacity(0.2), shape: BoxShape.circle),
              child: Icon(icon, size: 16, color: color),
            ),
            const Spacer(),
          ]),
          const SizedBox(height: 8),
          Text(title, style: TextStyle(fontSize: 12, color: Colors.grey[600])),
          const SizedBox(height: 4),
          Text(value,
              style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey[800])),
        ],
      ),
    );
  }
}