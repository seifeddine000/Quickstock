import 'dart:convert';
import 'dart:io';
import 'dart:math';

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

class _addState extends State<add> with TickerProviderStateMixin {
  // ── Design tokens ──────────────────────────────────────────────────────────
  static const _bg            = Color(0xFFF4F6FA);
  static const _surface       = Colors.white;
  static const _primary       = Color(0xFF1A56DB);
  static const _primaryLight  = Color(0xFFEBF2FF);
  static const _success       = Color(0xFF0E9F6E);
  static const _successLight  = Color(0xFFDEF7EC);
  static const _danger        = Color(0xFFE02424);
  static const _dangerLight   = Color(0xFFFDE8E8);
  static const _warning       = Color(0xFFD97706);
  static const _warningLight  = Color(0xFFFFF8E1);
  static const _purple        = Color(0xFF7E3AF2);
  static const _purpleLight   = Color(0xFFEDEBFE);
  static const _amber         = Color(0xFFB45309);
  static const _amberLight    = Color(0xFFFEF3C7);
  static const _border        = Color(0xFFE5E7EB);
  static const _textPrimary   = Color(0xFF111928);
  static const _textSecondary = Color(0xFF6B7280);

  // ── Controllers ────────────────────────────────────────────────────────────
  final _formKey = GlobalKey<FormState>();
  final newco.ProductInvoiceController controllerinvoce = Get.put(newco.ProductInvoiceController());
  final InvoiceController controller = Get.put(InvoiceController());

  TextEditingController Productname  = TextEditingController();
  TextEditingController Reference    = TextEditingController();
  TextEditingController text2        = TextEditingController();
  TextEditingController prixgros     = TextEditingController();
  TextEditingController Prixtotal    = TextEditingController();
  TextEditingController Barcodtext   = TextEditingController();
  TextEditingController text6        = TextEditingController();
  TextEditingController text7        = TextEditingController();
  TextEditingController text8        = TextEditingController();
  TextEditingController text9        = TextEditingController();
  TextEditingController text10       = TextEditingController();
  TextEditingController Stockunit    = TextEditingController();
  TextEditingController quantite1111 = TextEditingController();
  TextEditingController BoxQuantity  = TextEditingController();
  TextEditingController BoxPrice     = TextEditingController();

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
  var mott, telephonee, userb;
  String nomf = "user";
  String numf  = "000000";
  late List codebar1         = [];
  late List List_de_produit  = [];
  late List les_meme_produit = [];
  var prixM = 0.00;

  // Focus nodes
  final FocusNode focus1 = FocusNode();
  final FocusNode focus2 = FocusNode();
  final FocusNode focus3 = FocusNode();
  final FocusNode focus4 = FocusNode();
  final FocusNode focus5 = FocusNode();
  final FocusNode focus6 = FocusNode();
  final FocusNode focus7 = FocusNode();
  final FocusNode focus8 = FocusNode();
  final FocusNode focus9 = FocusNode();

  // Animation
  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;

  // ── Logic (unchanged) ──────────────────────────────────────────────────────

  getmotdepass() async {
    SharedPreferences mot = await SharedPreferences.getInstance();
    mott = mot.getString("motdepass");
    SharedPreferences mottt = await SharedPreferences.getInstance();
    telephonee = mottt.getString("ppp");
    SharedPreferences use = await SharedPreferences.getInstance();
    userb = use.getString("user");
  }

  Future gedaata() async {
    var response = await http.get(Uri.parse("http://localhost/jam3iya/venteh.php"));
    var responsebody = jsonDecode(response.body);
    testd = responsebody;
    return responsebody;
  }

  Future cri31(nom) async {
    await http.post(Uri.parse("http://localhost/jam3iya/suppro.php"), body: {"nom": nom});
  }

  List<ProductInInvoice> facture = [];
  var t = 0;
  var t_facture = 0;

  Future getdatat_produit() async {
    var response = await http.get(Uri.parse("http://localhost/jam3iya/vented.php"));
    var responsebody = jsonDecode(response.body);
    List_de_produit = responsebody;
    return responsebody;
  }

  Future calcule_myn() async {
    prixM = 0;
    prixM = (((prix + double.parse(prixgros.text)) / (les_meme_produit.length + 1)));
  }

  Future verifie_code_bar() async {
    for (var i = 0; i <= test.length - 1; i++) {
      codebar1.add(test[i]["codebar"]);
    }
  }

  Random random = Random();
  var num;

  numbre() async {
    num = await lastelment[0]["MAX(idd)"] + 1;
    num1 = num;
    return num;
  }

  late List lastelment = [];

  Future gedata() async {
    var response = await http.get(Uri.parse("http://localhost/jam3iya/vessale.php"));
    var responsebody = jsonDecode(response.body);
    test = responsebody;
    getlast().then((value) { numbre(); });
    return responsebody;
  }

  Future getlast() async {
    var response = await http.get(Uri.parse("http://localhost/jam3iya/lastelment.php"));
    var responsebody = jsonDecode(response.body);
    lastelment = responsebody;
    return responsebody;
  }

  var ress = 0;

  Future adddataa(id) async {
    await http.post(Uri.parse("http://localhost/jam3iya/modproduit.php"), body: {
      "id": id,
      "nomproduit": Productname.text,
      "prixg": prixgros.text,
      "prixt": Prixtotal.text,
      "priixbini": (double.parse(Prixtotal.text) - double.parse(prixgros.text)).toString(),
      "stock": (int.parse(Stockunit.text) + quantite).toString(),
    });
  }

  Future modetat(id) async {
    await http.post(Uri.parse("http://localhost/jam3iya/modetat.php"), body: {"id": id, "etat": "treu"});
  }

  Future modetatvente(id) async {
    await http.post(Uri.parse("http://localhost/jam3iya/modvente.php"), body: {"id": id, "etat": "false"});
  }

  final doc = pw.Document();

  Future adddata(prixg) async {
    int randomNumber = random.nextInt(1000);
    await http.post(Uri.parse("http://localhost/jam3iya/addclass.php"), body: {
      "id": num.toString(),
      "nomproduit": Productname.text,
      "prixg": prixgros.text,
      "Reference": Reference.text,
      "prixt": Prixtotal.text,
      "priixbini": (double.parse(Prixtotal.text) - double.parse(prixgros.text)).toString(),
      "codebar": Barcodtext.text,
      "stock": (int.parse(Stockunit.text) + 0).toString(),
      "time": DateFormat.yMMMEd().format(DateTime.now()),
      "exp": text6.text,
      "prixt2": text7.text,
      "fornuseur": text9.text,
      "numfornuseur": text10.text,
      "prixg2": prixg.toString(),
      "qtac": Stockunit.text,
      "Category": controleurCategory.selectedCategory.value!.name,
      "priixbini2": (double.parse(Prixtotal.text) - double.parse(prixg)).toString(),
      "boxQuantity": BoxQuantity.text,
      "boxPrice": BoxPrice.text,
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
  var bluee = 12, greeen = 142, reed = 240, langage2;

  getall() async {
    SharedPreferences aplpha = await SharedPreferences.getInstance();
    SharedPreferences langage = await SharedPreferences.getInstance();
    // Use postFrameCallback to avoid setState during build
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        setState(() {
          alphaa  = aplpha.getDouble("alpha")!;
          bluee   = aplpha.getInt("blue")!;
          reed    = aplpha.getInt("red")!;
          greeen  = aplpha.getInt("green")!;
          langage2 = langage.getString("langage");
        });
      }
    });
  }

  Future addstock() async {
    http.post(
      Uri.parse("https://calculate-8e7b0-default-rtdb.firebaseio.com/stock.json"),
      body: json.encode({
        "id": num.toString(), "nomproduit": Productname.text,
        "prixg": prixgros.text, "prixt": Prixtotal.text,
        "priixbini": (int.parse(Prixtotal.text) - int.parse(prixgros.text)).toString(),
        "codebar": Barcodtext.text, "stock": (int.parse(Stockunit.text) + ress).toString(),
        "time": DateFormat.yMMMEd().format(DateTime.now()),
        "date": DateFormat("yyyy-MM-dd").format(DateTime.now()),
        'yearr': '${DateTime.now().year}', "mois": DateFormat("yyyy-MM").format(DateTime.now()),
      }),
    );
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
    CollectionReference grocerycollextion = Firestore.instance.collection("stock");
    await grocerycollextion.add({
      "id": num.toString(), "nomproduit": Productname.text,
      "prixg": prixgros.text, "prixt": Prixtotal.text,
      "priixbini": (int.parse(Prixtotal.text) - int.parse(prixgros.text)).toString(),
      "codebar": Barcodtext.text, "stock": (int.parse(Stockunit.text) + ress).toString(),
      "time": DateFormat.yMMMEd().format(DateTime.now()),
      "date": DateFormat("yyyy-MM-dd").format(DateTime.now()),
      'yearr': '${DateTime.now().year}', "mois": DateFormat("yyyy-MM").format(DateTime.now()),
      "telephone": telephonee, "user": boutique,
      "qt": (int.parse(Stockunit.text) + quantite).toString(),
      "etat": "true", "caseSearch": setSearchParam(Productname.text),
    }).then((value) => () {
      if (mounted) setState(() {});
    });
  }

  var typeboytique, uservende;

  getboutiquelist() async {
    SharedPreferences lit = await SharedPreferences.getInstance();
    typeboytique = lit.getString("typedeboutique")!;
  }

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(vsync: this, duration: const Duration(milliseconds: 400));
    _fadeAnimation = CurvedAnimation(parent: _fadeController, curve: Curves.easeOut);
    _fadeController.forward();

    gedata();
    controleurCategory.fetchCategories();
    numbre();
    getboutique();
    gedaata();
    // Defer side-effect inits to after first frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      getdatat_produit();
      getall();
      getboutiquelist();
    });
    getmotdepass();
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
          BoxQuantity.text = product.boxQuantity?.toString() ?? '';
          BoxPrice.text    = product.boxPrice?.toString() ?? '';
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
  void dispose() {
    _fadeController.dispose();
    Barcodtext.dispose(); Productname.dispose(); Reference.dispose();
    Stockunit.dispose(); prixgros.dispose(); Prixtotal.dispose();
    text7.dispose(); BoxQuantity.dispose(); BoxPrice.dispose();
    focus1.dispose(); focus2.dispose(); focus3.dispose();
    focus4.dispose(); focus5.dispose(); focus6.dispose();
    focus7.dispose(); focus8.dispose(); focus9.dispose();
    super.dispose();
  }

  // ── HELPERS ────────────────────────────────────────────────────────────────

  InputDecoration _inputDeco(String label, {IconData? icon, Color accentColor = _primary}) {
    return InputDecoration(
      labelText: label,
      labelStyle: const TextStyle(fontSize: 12, color: _textSecondary),
      prefixIcon: icon != null ? Icon(icon, size: 16, color: _textSecondary) : null,
      filled: true, fillColor: _bg,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide.none),
      enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: _border)),
      focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide(color: accentColor, width: 1.5)),
      errorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: _danger)),
      focusedErrorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: _danger, width: 1.5)),
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
    );
  }

  Widget _sectionLabel(String text, IconData icon, Color color, Color bg) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8, top: 4),
      child: Row(children: [
        Container(
          padding: const EdgeInsets.all(5),
          decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(6)),
          child: Icon(icon, size: 13, color: color),
        ),
        const SizedBox(width: 7),
        Text(text, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: color, letterSpacing: 0.3)),
      ]),
    );
  }

  Widget _card({required Widget child, EdgeInsets? padding}) {
    return Container(
      padding: padding ?? const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _surface, borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _border),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 8, offset: const Offset(0, 2))],
      ),
      child: child,
    );
  }

  // ── safe setState: only calls setState if widget is still mounted ──────────
  void _safeSetState(VoidCallback fn) {
    if (mounted) setState(fn);
  }

  // ── BUILD ──────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bg,
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── Page header ─────────────────────────────────────────────
              _card(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
                child: Row(children: [
                  Container(
                    padding: const EdgeInsets.all(9),
                    decoration: BoxDecoration(color: _primaryLight, borderRadius: BorderRadius.circular(10)),
                    child: const Icon(Icons.add_shopping_cart_outlined, color: _primary, size: 20),
                  ),
                  const SizedBox(width: 12),
                  Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text("Ajouter produit".tr,
                        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: _textPrimary, letterSpacing: -0.3)),
                    Text("Gestion du stock & catalogue".tr,
                        style: const TextStyle(fontSize: 11, color: _textSecondary)),
                  ]),
                  const Spacer(),
                  _buildBarcodeCard(),
                ]),
              ),

              const SizedBox(height: 16),

              // ── Body: form + stats ───────────────────────────────────────
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ── Left: form ──────────────────────────────────────────
                  Expanded(
                    flex: 3,
                    child: _card(
                      child: Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [

                            // ── Identification ─────────────────────────
                            _sectionLabel("Identification", Icons.qr_code_2_rounded, _primary, _primaryLight),
                            Row(children: [
                              Expanded(
                                child: TextFormField(
                                  controller: Barcodtext, focusNode: focus1,
                                  textInputAction: TextInputAction.next,
                                  style: const TextStyle(fontSize: 13, color: _textPrimary),
                                  onFieldSubmitted: (_) {
                                    fetchProductByBarcode(Barcodtext.text);
                                    FocusScope.of(context).requestFocus(focus2);
                                  },
                                  decoration: _inputDeco('Codebar'.tr, icon: Icons.qr_code_scanner_rounded),
                                  validator: (v) => v == null || v.isEmpty ? 'Required'.tr : null,
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(child: _buildProductTypeAhead()),
                            ]),

                            const SizedBox(height: 14),

                            // ── Product info ───────────────────────────
                            _sectionLabel("Informations du produit", Icons.inventory_2_outlined, _success, _successLight),
                            TextFormField(
                              controller: Productname, focusNode: focus2,
                              textInputAction: TextInputAction.next,
                              style: const TextStyle(fontSize: 13, color: _textPrimary),
                              onFieldSubmitted: (_) => FocusScope.of(context).requestFocus(focus3),
                              decoration: _inputDeco('Product Name'.tr, icon: Icons.label_outline_rounded, accentColor: _success),
                              validator: (v) => v == null || v.isEmpty ? 'Required'.tr : null,
                            ),
                            const SizedBox(height: 10),

                            Obx(() => DropdownButtonFormField<Category>(
                              value: controleurCategory.selectedCategory.value,
                              style: const TextStyle(fontSize: 13, color: _textPrimary),
                              decoration: _inputDeco("Select Category".tr, icon: Icons.category_outlined, accentColor: _success),
                              items: controleurCategory.categories.map((cat) =>
                                  DropdownMenuItem(value: cat, child: Text(cat.name))).toList(),
                              onChanged: (val) {
                                controleurCategory.selectedCategory.value = val!;
                              },
                            )),
                            const SizedBox(height: 10),

                            _buildFournisseurTypeAhead(),
                            const SizedBox(height: 10),

                            TextFormField(
                              controller: Reference, focusNode: focus3,
                              textInputAction: TextInputAction.next,
                              style: const TextStyle(fontSize: 13, color: _textPrimary),
                              onFieldSubmitted: (_) => FocusScope.of(context).requestFocus(focus4),
                              decoration: _inputDeco('Reference'.tr, icon: Icons.tag_rounded, accentColor: _success),
                              validator: (v) => v == null || v.isEmpty ? 'Required' : null,
                            ),

                            const SizedBox(height: 16),

                            // ── Prix & Stock ───────────────────────────
                            _sectionLabel("Prix & Stock", Icons.monetization_on_outlined, _purple, _purpleLight),
                            TextFormField(
                              controller: Stockunit, focusNode: focus4,
                              textInputAction: TextInputAction.next,
                              keyboardType: TextInputType.number,
                              style: const TextStyle(fontSize: 13, color: _textPrimary),
                              onFieldSubmitted: (_) => FocusScope.of(context).requestFocus(focus5),
                              decoration: _inputDeco('Quantity'.tr, icon: Icons.warehouse_outlined, accentColor: _purple),
                              validator: (v) {
                                if (v == null || v.isEmpty) return 'Required'.tr;
                                if (double.tryParse(v) == null || double.parse(v) < 0) return 'Nombre invalide'.tr;
                                return null;
                              },
                            ),
                            const SizedBox(height: 10),

                            Row(children: [
                              Expanded(
                                child: TextFormField(
                                  controller: prixgros, focusNode: focus5,
                                  textInputAction: TextInputAction.next,
                                  keyboardType: TextInputType.number,
                                  style: const TextStyle(fontSize: 13, color: _textPrimary),
                                  onFieldSubmitted: (_) => FocusScope.of(context).requestFocus(focus6),
                                  decoration: _inputDeco('Wholesale Price'.tr, icon: Icons.store_outlined, accentColor: _purple),
                                  validator: (v) {
                                    if (v == null || v.isEmpty) return 'Required'.tr;
                                    if (double.tryParse(v) == null || double.parse(v) < 0) return 'Nombre invalide'.tr;
                                    return null;
                                  },
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: TextFormField(
                                  controller: Prixtotal, focusNode: focus6,
                                  textInputAction: TextInputAction.next,
                                  keyboardType: TextInputType.number,
                                  style: const TextStyle(fontSize: 13, color: _textPrimary),
                                  onFieldSubmitted: (_) => FocusScope.of(context).requestFocus(focus7),
                                  decoration: _inputDeco('Retail Price'.tr, icon: Icons.sell_outlined, accentColor: _purple),
                                  validator: (v) {
                                    if (v == null || v.isEmpty) return 'Required'.tr;
                                    final retail = double.tryParse(v);
                                    final wholesale = double.tryParse(prixgros.text);
                                    if (retail == null) return 'Nombre invalide'.tr;
                                    if (wholesale != null && retail < wholesale) return 'Retail ≥ wholesale'.tr;
                                    return null;
                                  },
                                ),
                              ),
                            ]),
                            const SizedBox(height: 10),

                            TextFormField(
                              controller: text7, focusNode: focus7,
                              textInputAction: TextInputAction.next,
                              keyboardType: TextInputType.number,
                              style: const TextStyle(fontSize: 13, color: _textPrimary),
                              onFieldSubmitted: (_) => FocusScope.of(context).requestFocus(focus8),
                              decoration: _inputDeco('Discount Price'.tr, icon: Icons.discount_outlined, accentColor: _purple),
                              validator: (v) {
                                if (v == null || v.isEmpty) return 'Required'.tr;
                                final discount = double.tryParse(v);
                                final wholesale = double.tryParse(prixgros.text);
                                if (discount == null) return 'Nombre invalide'.tr;
                                if (wholesale != null && discount < wholesale) return 'Discount ≥ wholesale'.tr;
                                return null;
                              },
                            ),

                            const SizedBox(height: 16),

                            // ── Box / Carton (optional) ────────────────
                            _sectionLabel("Informations Carton (optionnel)", Icons.inventory_outlined, _warning, _warningLight),
                            Row(children: [
                              Expanded(
                                child: TextFormField(
                                  controller: BoxQuantity, focusNode: focus8,
                                  textInputAction: TextInputAction.next,
                                  keyboardType: TextInputType.number,
                                  style: const TextStyle(fontSize: 13, color: _textPrimary),
                                  onFieldSubmitted: (_) => FocusScope.of(context).requestFocus(focus9),
                                  decoration: _inputDeco('Box Quantity'.tr, icon: Icons.format_list_numbered_rounded, accentColor: _warning),
                                  validator: (v) {
                                    if (v == null || v.isEmpty) return null;
                                    if (double.tryParse(v) == null || double.parse(v) < 0) return 'Nombre invalide'.tr;
                                    return null;
                                  },
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: TextFormField(
                                  controller: BoxPrice, focusNode: focus9,
                                  textInputAction: TextInputAction.done,
                                  keyboardType: TextInputType.number,
                                  style: const TextStyle(fontSize: 13, color: _textPrimary),
                                  decoration: _inputDeco('Box Price'.tr, icon: Icons.attach_money_rounded, accentColor: _warning),
                                  validator: (v) {
                                    if (v == null || v.isEmpty) return null;
                                    if (double.tryParse(v) == null || double.parse(v) < 0) return 'Nombre invalide'.tr;
                                    return null;
                                  },
                                ),
                              ),
                            ]),

                            const SizedBox(height: 20),

                            // ── Action buttons ─────────────────────────
                            Row(children: [
                              OutlinedButton.icon(
                                onPressed: () {
                                  _safeSetState(() {
                                    print("this is length ${facture.length}");
                                    controller.createInvoice(Invoice(
                                      fournisseurId: int.parse(numf),
                                      fournisseurname: nomf,
                                      dateFacture: DateFormat.yMMMEd().format(DateTime.now()),
                                      note: "",
                                      totalAmount: controllerinvoce.prix_totale_seul_factur.value,
                                      products: facture,
                                    ));
                                    controllerinvoce.fetchProductsInInvoices();
                                    controllerinvoce.prix_totale_seul_factur.value = 0.0;
                                    facture.clear();
                                  });
                                },
                                icon: const Icon(Icons.receipt_long_outlined, size: 16),
                                label: Text("autre Facture".tr),
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: _primary, side: const BorderSide(color: _primary),
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 11),
                                ),
                              ),
                              const SizedBox(width: 10),
                              ElevatedButton.icon(
                                onPressed: () {
                                  if (_formKey.currentState!.validate()) {
                                    _showPrintQuantityDialog();
                                  }
                                },
                                icon: const Icon(Icons.add_rounded, size: 16),
                                label: Text("ajouter".tr, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: _primary, foregroundColor: Colors.white,
                                  elevation: 0, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                                ),
                              ),
                            ]),
                          ],
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 16),

                  // ── Right: stats ─────────────────────────────────────────
                  Expanded(
                    flex: 2,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (auth.Role.value.role == "sdb") ...[
                          Obx(() => _buildStatCard(
                            label: "Total".tr,
                            value: "${controllerinvoce.prix_totale_factur.value.toStringAsFixed(2)} DA",
                            icon: Icons.account_balance_wallet_outlined,
                            color: _success, bg: _successLight,
                          )),
                          const SizedBox(height: 10),
                          Obx(() => _buildStatCard(
                            label: "Total Facture".tr,
                            value: "${controllerinvoce.prix_totale_seul_factur.value.toStringAsFixed(2)} DA",
                            icon: Icons.receipt_outlined,
                            color: _danger, bg: _dangerLight,
                          )),
                          const SizedBox(height: 10),
                          _buildStatCard(
                            label: "Produits".tr,
                            value: "${facture.length}",
                            icon: Icons.inventory_2_outlined,
                            color: _purple, bg: _purpleLight,
                          ),
                          const SizedBox(height: 16),
                        ],
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // ── Invoices section ─────────────────────────────────────────
              _card(
                padding: EdgeInsets.zero,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
                      child: Row(children: [
                        Container(
                          padding: const EdgeInsets.all(7),
                          decoration: BoxDecoration(color: _primaryLight, borderRadius: BorderRadius.circular(8)),
                          child: const Icon(Icons.receipt_long_outlined, color: _primary, size: 17),
                        ),
                        const SizedBox(width: 10),
                        Text("Factures des Fournisseurs".tr,
                            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: _textPrimary)),
                      ]),
                    ),
                    const Divider(height: 1, color: _border),
                    SizedBox(
                      height: MediaQuery.of(context).size.height * 0.5,
                      width: double.infinity,
                      child: ProductInvoiceView(),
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

  // ── BARCODE CARD ──────────────────────────────────────────────────────────

  Widget _buildBarcodeCard() {
    return _card(
      padding: const EdgeInsets.all(12),
      child: TextButton(
        onPressed: () {
          gedata().then((value) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              _safeSetState(() {
                for (var t = 0; t <= test.length - 1; t++) {
                  if (test[t]["numbon"] == (num1 * 1999 * 1998 * 09).toString()) {
                    _showBarcodeExistsDialog();
                  } else {
                    Barcodtext.text = (num1 * 1999 * 1998 * 09).toString();
                    numbre();
                  }
                }
              });
            });
          });
        },
        style: TextButton.styleFrom(padding: EdgeInsets.zero),
        child: StreamBuilder(
          stream: Stream.fromFuture(Future(() => num1)),
          builder: (context, snapshott) {
            if (!snapshott.hasData) {
              return Row(mainAxisSize: MainAxisSize.min, children: [
                const Icon(Icons.qr_code_2_rounded, color: _primary, size: 18),
                const SizedBox(width: 6),
                Text("Générer Barcode".tr,
                    style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: _primary)),
                const SizedBox(width: 6),
                InkWell(
                  onTap: () {
                    gedata().then((value) {
                      WidgetsBinding.instance.addPostFrameCallback((_) {
                        _safeSetState(() {
                          for (var t = 0; t <= test.length - 1; t++) {
                            if (test[t]["numbon"] == (num1 * 1999 * 1998 * 09).toString()) {
                              _showBarcodeExistsDialog();
                            } else {
                              Barcodtext.text = (num1 * 1999 * 1998 * 09).toString();
                              numbre();
                            }
                          }
                        });
                      });
                    });
                  },
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(color: _dangerLight, borderRadius: BorderRadius.circular(6)),
                    child: const Icon(Icons.refresh_rounded, color: _danger, size: 14),
                  ),
                ),
              ]);
            }
            return Column(mainAxisSize: MainAxisSize.min, children: [
              Row(mainAxisSize: MainAxisSize.min, children: [
                const Icon(Icons.qr_code_2_rounded, color: _primary, size: 14),
                const SizedBox(width: 4),
                Text("Barcode généré".tr,
                    style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: _primary)),
              ]),
              const SizedBox(height: 6),
              BarcodeWidget(
                barcode: Barcode.code128(),
                data: (num1 * 1999 * 1998 * 09).toString(),
                width: MediaQuery.of(context).size.width * 0.14,
                height: MediaQuery.of(context).size.height * 0.05,
              ),
            ]);
          },
        ),
      ),
    );
  }

  void _showBarcodeExistsDialog() {
    showDialog(
      context: context,
      builder: (_) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(color: _warningLight, borderRadius: BorderRadius.circular(10)),
              child: const Icon(Icons.warning_amber_rounded, color: _warning, size: 24),
            ),
            const SizedBox(height: 12),
            Text(
              langage2 == "Francer" ? "Le code bar existe déjà" : "هذا الرمز متواجد",
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: _textPrimary),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  numbre();
                  Barcodtext.text = (num1 * 1999 * 1998 * 09).toString();
                  Navigator.of(context).pop();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: _primary, foregroundColor: Colors.white,
                  elevation: 0, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
                child: Text(langage2 == "Francer" ? "Régénérer" : "إعادة توليد"),
              ),
            ),
          ]),
        ),
      ),
    );
  }

  // ── TYPEAHEAD WIDGETS ─────────────────────────────────────────────────────

  Widget _buildProductTypeAhead() {
    return TypeAheadField<userr>(
      textFieldConfiguration: TextFieldConfiguration(
        style: const TextStyle(fontSize: 13, color: _textPrimary),
        decoration: _inputDeco("le Nom du produit".tr, icon: Icons.search_rounded),
      ),
      suggestionsCallback: userrApi.getuser,
      itemBuilder: (context, userr? suggestion) {
        final user = suggestion!;
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: _border))),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(user.name,
                style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: _textPrimary)),
            Text("${user.codebar} / ${user.datee}",
                style: const TextStyle(fontSize: 11, color: _textSecondary)),
          ]),
        );
      },
      onSuggestionSelected: (userr? suggestion) {
        fetchProductByBarcode(suggestion!.codebar);
      },
    );
  }

  Widget _buildFournisseurTypeAhead() {
    return TypeAheadField<Fournisseur>(
      textFieldConfiguration: TextFieldConfiguration(
        style: const TextStyle(fontSize: 13, color: _textPrimary),
        decoration: _inputDeco(
          text8.text.isEmpty ? "Fournisseur".tr : text8.text,
          icon: Icons.business_outlined, accentColor: _success,
        ),
      ),
      suggestionsCallback: FournisseurApi.getuser,
      itemBuilder: (context, Fournisseur? suggestion) {
        final user = suggestion!;
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: _border))),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(user.nomfornuseur,
                style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: _textPrimary)),
            Text(user.numfornuseur,
                style: const TextStyle(fontSize: 11, color: _textSecondary)),
          ]),
        );
      },
      onSuggestionSelected: (Fournisseur? suggestion) {
        final user = suggestion!;
        _safeSetState(() {
          nomf = user.nomfornuseur;
          numf = user.numfornuseur;
          text8.text = user.nomfornuseur;
        });
      },
    );
  }

  // ── STAT CARD ─────────────────────────────────────────────────────────────

  Widget _buildStatCard({
    required String label,
    required String value,
    required IconData icon,
    required Color color,
    required Color bg,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: _surface, borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _border),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 8, offset: const Offset(0, 2))],
      ),
      child: Row(children: [
        Container(
          padding: const EdgeInsets.all(9),
          decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(10)),
          child: Icon(icon, size: 18, color: color),
        ),
        const SizedBox(width: 12),
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(label, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: _textSecondary)),
          const SizedBox(height: 2),
          Text(value, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: _textPrimary)),
        ]),
      ]),
    );
  }

  // ── PRINT DIALOG ──────────────────────────────────────────────────────────

  // ── ADD this with your other state variables (near quantite1111) ──────────
// final RxBool showPrice = true.obs;
// ──────────────────────────────────────────────────────────────────────────
  final RxBool showPrice = true.obs;
  void _showPrintQuantityDialog() {
    showDialog(
      context: context,
      builder: (_) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                      color: _primaryLight,
                      borderRadius: BorderRadius.circular(8)),
                  child: const Icon(Icons.print_outlined,
                      color: _primary, size: 18),
                ),
                const SizedBox(width: 10),
                Text("Quantité à imprimer".tr,
                    style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: _textPrimary)),
              ]),

              const SizedBox(height: 16),

              // Quantity field — unchanged
              TextFormField(
                controller: quantite1111,
                keyboardType: TextInputType.number,
                textInputAction: TextInputAction.next,
                style: const TextStyle(fontSize: 13),
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                decoration: _inputDeco("La quantité à imprimer".tr,
                    icon: Icons.numbers_rounded),
              ),

              const SizedBox(height: 14),

              // ── NEW: price visibility toggle ──────────────────────
              Obx(() => Row(children: [
                const Icon(Icons.price_check, size: 18, color: Colors.grey),
                const SizedBox(width: 10),
                Expanded(
                  child: Text("Afficher le prix".tr,
                      style: const TextStyle(fontSize: 13)),
                ),
                Switch(
                  value: showPrice.value,
                  onChanged: (v) => showPrice.value = v,
                  activeColor: Colors.deepPurple,
                ),
              ])),
              // ── END NEW ───────────────────────────────────────────

              CupertinoButton(
                child: Text("oui".tr),
                onPressed: () {
                  Navigator.of(context).pop();
                  showDialog(
                    context: context,
                    builder: (_) => AlertDialog(
                      content: CodebareprinterSmall(
                        Barcodtext.text,
                        showPrice.value ? Prixtotal.text : "", // ← NEW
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
                              controllerinvoce.fetchProductsInInvoices();
                              setState(() {
                                ress = 0;
                                adddata(prixgros.text).then((value) {
                                  controllerinvoce.prix_totale_seul_factur.value =
                                      controllerinvoce.prix_totale_seul_factur.value +
                                          (double.parse(prixgros.text) *
                                              double.parse(Stockunit.text));
                                  controllerinvoce.prix_totale_factur.value =
                                      controllerinvoce.prix_totale_factur.value +
                                          (double.parse(prixgros.text) *
                                              double.parse(Stockunit.text));

                                  Productname.clear();
                                  text2.clear();
                                  Reference.clear();
                                  prixgros.clear();
                                  Prixtotal.clear();
                                  Barcodtext.clear();
                                  text6.clear();
                                  text7.clear();
                                  Reference.clear();
                                  Stockunit.clear();
                                  BoxQuantity.clear();
                                  BoxPrice.clear();
                                  les_meme_produit.clear();

                                  setState(() {
                                    gedata().then((value) {
                                      setState(() {
                                        List_de_produit.clear();
                                        getdatat_produit();
                                        numbre();
                                        Navigator.of(context).pop();
                                      });
                                    });
                                  });
                                });
                              });
                            } else {
                              controllerinvoce.fetchProductsInInvoices();
                              modetat(Barcodtext.text).then((value) {
                                modetatvente(Barcodtext.text).then((value) {
                                  calcule_myn().then((value) {
                                    adddata(prixM.toString()).then((value) {
                                      controllerinvoce
                                          .prix_totale_seul_factur.value =
                                          controllerinvoce
                                              .prix_totale_seul_factur.value +
                                              (double.parse(prixgros.text) *
                                                  double.parse(Stockunit.text));
                                      controllerinvoce.prix_totale_factur.value =
                                          controllerinvoce
                                              .prix_totale_factur.value +
                                              (double.parse(prixgros.text) *
                                                  double.parse(Stockunit.text));

                                      cloud();

                                      Productname.clear();
                                      text2.clear();
                                      prixgros.clear();
                                      Prixtotal.clear();
                                      Barcodtext.clear();
                                      text7.clear();
                                      Reference.clear();
                                      Stockunit.clear();
                                      BoxQuantity.clear();
                                      BoxPrice.clear();
                                      seif        = true;
                                      quantiterst = 0;
                                      quantite    = 0;
                                      quantite    = 0;
                                      quantiterst = 0;
                                      ress        = 0;

                                      print("///////////////");
                                      print("$ress");
                                      print("///////////////");
                                      print(Productname.text);
                                      print(text2.text);
                                      print(prixgros.text);
                                      print(Prixtotal.text);
                                      print(Barcodtext.text);
                                      print(text6.text);
                                      print(text7.text);
                                      print(Stockunit.text);

                                      les_meme_produit.clear();

                                      setState(() {
                                        gedata().then((value) {
                                          List_de_produit.clear();
                                          getdatat_produit();
                                          setState(() {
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
                                                            Navigator.of(context)
                                                                .pop();
                                                          },
                                                          child: Text(
                                                              langage2 == "Francer"
                                                                  ? "oki"
                                                                  : "نعم"),
                                                        )
                                                      ],
                                                    ),
                                                  );
                                                } else {
                                                  numbre();
                                                }
                                              }
                                            });
                                            Navigator.of(context).pop();
                                          });
                                        });
                                      });
                                    });
                                  });
                                });
                              });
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
        ),
      ),
    );
  }
}