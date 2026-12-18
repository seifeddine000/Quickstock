import 'package:flutter/material.dart';
import 'package:flutter_typeahead/flutter_typeahead.dart';
import 'package:get/get.dart';
import 'package:quickcounts/controleur/dashbord.dart';
import 'package:quickcounts/inscri/datarecherche.dart';

class Codebrlucteur extends StatefulWidget {
  const Codebrlucteur({super.key});

  @override
  State<Codebrlucteur> createState() => _CodebrlucteurState();
}

class _CodebrlucteurState extends State<Codebrlucteur> {
  final DashController dash = Get.put(DashController());

  // ── Design tokens ──────────────────────────────────────────────────────────
  static const _primary       = Color(0xFF1A56DB);
  static const _primaryLight  = Color(0xFFEBF2FF);
  static const _success       = Color(0xFF0E9F6E);
  static const _successLight  = Color(0xFFDEF7EC);
  static const _surface       = Colors.white;
  static const _border        = Color(0xFFE5E7EB);
  static const _textPrimary   = Color(0xFF111928);
  static const _textSecondary = Color(0xFF6B7280);
  static const _bg            = Color(0xFFF4F6FA);

  bool get isFrench => dash.langage2 == "Francer";

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _border),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // ── Barcode scanner field ─────────────────────────────────────────
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(children: [
                  Container(
                    padding: const EdgeInsets.all(5),
                    decoration: BoxDecoration(color: _primaryLight, borderRadius: BorderRadius.circular(6)),
                    child: const Icon(Icons.qr_code_scanner_rounded, size: 13, color: _primary),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    isFrench ? "Scanner Code Bar" : "مسح الباركود",
                    style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: _textSecondary),
                  ),
                ]),
                const SizedBox(height: 8),
                TextFormField(
                  focusNode: dash.focusNode1,
                  controller: dash.text00,
                  style: const TextStyle(fontSize: 13, color: _textPrimary),
                  decoration: InputDecoration(
                    hintText: isFrench ? "Entrez le Code Bar du Produit" : "أدخل الرمز الشريطي",
                    hintStyle: const TextStyle(fontSize: 12, color: _textSecondary),
                    helperText: isFrench ? "ex: 25025115272752" : "مثال: 25025115272752",
                    helperStyle: const TextStyle(fontSize: 10, color: _textSecondary),
                    prefixIcon: const Icon(Icons.qr_code_2_rounded, size: 18, color: _textSecondary),
                    filled: true,
                    fillColor: _bg,
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide.none),
                    enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: _border)),
                    focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: _primary, width: 1.5)),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  ),
                  validator: (val) {
                    if (val == null || val.isEmpty) {
                      return isFrench ? "Entrez le Code Bar du Produit" : "أدخل الرمز الشريطي";
                    }
                    return null;
                  },
                  textInputAction: TextInputAction.none,
                  maxLength: 250,
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          // ── Manual search field ───────────────────────────────────────────
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(children: [
                  Container(
                    padding: const EdgeInsets.all(5),
                    decoration: BoxDecoration(color: _successLight, borderRadius: BorderRadius.circular(6)),
                    child: const Icon(Icons.search_rounded, size: 13, color: _success),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    isFrench ? "Recherche Manuelle" : "بحث يدوي",
                    style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: _textSecondary),
                  ),
                ]),
                const SizedBox(height: 8),
                Form(
                  key: dash.formkey,
                  child: TypeAheadField<userr>(
                    textFieldConfiguration: TextFieldConfiguration(
                      style: const TextStyle(fontSize: 13, color: _textPrimary),
                      decoration: InputDecoration(
                        hintText: isFrench ? "Nom du produit" : "اسم المنتج",
                        hintStyle: const TextStyle(fontSize: 12, color: _textSecondary),
                        helperText: isFrench ? "Tapez pour rechercher" : "اكتب للبحث",
                        helperStyle: const TextStyle(fontSize: 10, color: _textSecondary),
                        prefixIcon: const Icon(Icons.search_rounded, size: 18, color: _textSecondary),
                        filled: true,
                        fillColor: _bg,
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide.none),
                        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: _border)),
                        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: _success, width: 1.5)),
                        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                      ),
                    ),
                    suggestionsCallback: userrApi.getuser,
                    itemBuilder: (context, userr? suggestion) {
                      if (suggestion == null) return const SizedBox.shrink();
                      return Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                        decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: _border))),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              isFrench
                                  ? "${suggestion.name} / prix: ${suggestion.nomfornuseur} DA"
                                  : "${suggestion.name} / ${suggestion.nomfornuseur}السعر",
                              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: _textPrimary),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              "${suggestion.codebar} / ${suggestion.datee}",
                              style: const TextStyle(fontSize: 11, color: _textSecondary),
                            ),
                            Text(
                              isFrench ? "Référence: ${suggestion.Reference}" : "المرجع: ${suggestion.Reference}",
                              style: const TextStyle(fontSize: 11, color: _textSecondary),
                            ),
                          ],
                        ),
                      );
                    },
                    onSuggestionSelected: (userr? suggestion) {
                      if (suggestion == null) return;
                      handleProductSelection(suggestion);
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void handleProductSelection(userr product) {
    dash.focusNode1.requestFocus();
    dash.testbuton = "true";
    dash.ent = false;
    dash.num1 = DateTime.now().millisecondsSinceEpoch;

    for (final item in dash.test) {
      if (item["codebar"] == product.codebar) {
        for (final vente in dash.datavente) {
          if (vente["codebar"] == product.codebar && vente["etat"] == "treu") {
            dash.sommestockkk++;
          }
        }
        if (dash.sommestockkk == int.parse(item["stock"]) - 1) {
          showStockWarning();
        }
        dash.sommestockkk = 0;
      }
    }

    final foundItem = dash.test.firstWhere(
          (e) => e["codebar"] == product.codebar,
      orElse: () => null,
    );
    if (foundItem != null) {
      addOrUpdateProduct(foundItem);
    }

    dash.text00.clear();
  }

  void showStockWarning() {
    showDialog(
      context: context,
      builder: (_) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF3E0),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.warning_amber_rounded, color: Color(0xFFD97706), size: 28),
              ),
              const SizedBox(height: 16),
              Text(
                isFrench ? "Remarque !!" : "ملاحظات",
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Color(0xFF111928)),
              ),
              const SizedBox(height: 8),
              Text(
                isFrench ? "Il reste qu'une seule pièce" : "بقي قطعة واحدة فقط",
                style: const TextStyle(fontSize: 13, color: Color(0xFF6B7280)),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFD97706),
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    padding: const EdgeInsets.symmetric(vertical: 10),
                  ),
                  child: Text(isFrench ? "Ok" : "نعم"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void addOrUpdateProduct(Map item) {
    final exists = dash.nom_de_produit.any((e) => e["codebar"] == item["codebar"]);

    if (!exists) {
      item["qt"] = "1";
      item["versement"] = "0";
      item["cridi"] = "0";
      dash.nom_de_produit.add(item);
      dash.element.add(int.parse(item["prixt"]));
    } else {
      final index = dash.nom_de_produit.indexWhere((e) => e["codebar"] == item["codebar"]);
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
                  Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: _primaryLight, borderRadius: BorderRadius.circular(8)),
                      child: const Icon(Icons.add_shopping_cart_outlined, color: _primary, size: 18)),
                  const SizedBox(width: 10),
                  Text(isFrench ? "Quantité" : "الكمية",
                      style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: _textPrimary)),
                ]),
                const SizedBox(height: 16),
                TextFormField(
                  controller: dash.textqt,
                  keyboardType: TextInputType.number,
                  style: const TextStyle(fontSize: 13, color: _textPrimary),
                  decoration: InputDecoration(
                    labelText: isFrench ? "Quantité à ajouter" : "أدخل الكمية المتبقية",
                    hintText: isFrench ? "ex: 2" : "مثال: 2",
                    filled: true, fillColor: _bg,
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide.none),
                    enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: _border)),
                    focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: _primary, width: 1.5)),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      final addedQty = int.parse(dash.textqt.text);
                      dash.nom_de_produit[index]["qt"] =
                          (int.parse(dash.nom_de_produit[index]["qt"]) + addedQty).toString();
                      dash.element[index] += addedQty * int.parse(dash.nom_de_produit[index]["prixt"]);
                      dash.focusNode2.requestFocus();
                      dash.focusNode1.requestFocus();
                      dash.textqt.clear();
                      Navigator.pop(context);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _primary, foregroundColor: Colors.white,
                      elevation: 0, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      padding: const EdgeInsets.symmetric(vertical: 11),
                    ),
                    child: Text(isFrench ? "Confirmer" : "تأكيد"),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    if (dash.typeboytique == "vetement") {
      dash.focusNode2.requestFocus();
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
                  Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: _primaryLight, borderRadius: BorderRadius.circular(8)),
                      child: const Icon(Icons.straighten_outlined, color: _primary, size: 18)),
                  const SizedBox(width: 10),
                  Text(isFrench ? "Taille" : "المقاس",
                      style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: _textPrimary)),
                ]),
                const SizedBox(height: 16),
                TextFormField(
                  controller: dash.taille,
                  focusNode: dash.focusNode2,
                  style: const TextStyle(fontSize: 13),
                  decoration: InputDecoration(
                    labelText: isFrench ? "Taille du produit" : "حجم المنتج",
                    filled: true, fillColor: _bg,
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide.none),
                    enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: _border)),
                    focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: _primary, width: 1.5)),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  ),
                ),
                const SizedBox(height: 16),
                Center(
                  child: SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        final last = dash.nom_de_produit.length - 1;
                        dash.nom_de_produit[last]["taille"] = dash.taille.text;
                        dash.taille.clear();
                        dash.focusNode1.requestFocus();
                        Navigator.pop(context);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _primary, foregroundColor: Colors.white,
                        elevation: 0, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                        padding: const EdgeInsets.symmetric(vertical: 11),
                      ),
                      child: const Text("Ok"),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }
  }
}