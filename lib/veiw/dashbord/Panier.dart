// ═══════════════════════════════════════════════════════════
// Dashbord  (dashveiw.dart)
// ═══════════════════════════════════════════════════════════
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_typeahead/flutter_typeahead.dart';
import 'package:get/get.dart';
import 'package:path/path.dart';
import 'package:quickcounts/all/all/opiration/garantie.dart';
import 'package:quickcounts/controleur/Pdfgerater.dart';
import 'package:quickcounts/controleur/dashbord.dart';
import 'package:quickcounts/controleur/product.dart';
import 'package:quickcounts/inscri/datarecherche.dart';
import 'package:quickcounts/inscri/numiro.dart';
import 'package:quickcounts/veiw/dashbord/Totalcard.dart';
import 'package:quickcounts/veiw/dashbord/bay.dart';
import 'package:quickcounts/veiw/dashbord/chnagesearch.dart';

class Dashbord extends StatelessWidget {
  final ProductController controller = Get.put(ProductController());
  final TextEditingController barcodeController = TextEditingController();
  final FocusNode keyboardFocusNode = FocusNode();

  // ── Design tokens ──────────────────────────────────────────────────────────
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
  static const _surface       = Colors.white;
  static const _bg            = Color(0xFFF4F6FA);
  static const _border        = Color(0xFFE5E7EB);
  static const _textPrimary   = Color(0xFF111928);
  static const _textSecondary = Color(0xFF6B7280);

  // ── Popup ─────────────────────────────────────────────────────────────────
  void showAnonymousProductPopup(BuildContext context) {
    final TextEditingController priceController = TextEditingController();
    final FocusNode priceFocus = FocusNode();

    Get.dialog(
      Dialog(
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
                  decoration: BoxDecoration(color: _purpleLight, borderRadius: BorderRadius.circular(8)),
                  child: const Icon(Icons.add_box_outlined, color: _purple, size: 18),
                ),
                const SizedBox(width: 10),
                const Text("Ajouter Produit Anonyme",
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: _textPrimary)),
              ]),
              const SizedBox(height: 16),
              TextField(
                controller: priceController,
                focusNode: priceFocus,
                keyboardType: TextInputType.number,
                style: const TextStyle(fontSize: 13, color: _textPrimary),
                decoration: InputDecoration(
                  labelText: "Prix (DA)",
                  prefixIcon: const Icon(Icons.attach_money_rounded, size: 18, color: _textSecondary),
                  filled: true, fillColor: _bg,
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide.none),
                  enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: _border)),
                  focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: _primary, width: 1.5)),
                  contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                ),
                onSubmitted: (value) {
                  final price = double.tryParse(value);
                  if (price != null && price > 0) {
                    controller.addAnonymousProduct(price, context);
                    Get.back();
                  }
                },
              ),
              const SizedBox(height: 16),
              Row(children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Get.back(),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: _textSecondary,
                      side: const BorderSide(color: _border),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      padding: const EdgeInsets.symmetric(vertical: 10),
                    ),
                    child: const Text("Fermer"),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      final price = double.tryParse(priceController.text);
                      if (price != null && price > 0) {
                        controller.addAnonymousProduct(price, context);
                        Get.back();
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _primary, foregroundColor: Colors.white,
                      elevation: 0, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      padding: const EdgeInsets.symmetric(vertical: 10),
                    ),
                    child: const Text("Ajouter"),
                  ),
                ),
              ]),
            ],
          ),
        ),
      ),
    );

    Future.delayed(const Duration(milliseconds: 100), () => priceFocus.requestFocus());
  }

  @override
  Widget build(BuildContext context) {
    return RawKeyboardListener(
      focusNode: keyboardFocusNode,
      autofocus: true,
      onKey: (event) {
        if (event is RawKeyDownEvent &&
            (event.logicalKey == LogicalKeyboardKey.numpadAdd ||
                (event.logicalKey == LogicalKeyboardKey.equal && event.isShiftPressed))) {
          if (Get.isDialogOpen != true) showAnonymousProductPopup(context);
        }
        if (event is RawKeyDownEvent && event.logicalKey == LogicalKeyboardKey.f1) {
          final name = controller.clientController.text;
          final paye = double.tryParse(controller.payeController.text) ?? 0.0;
          controller.submitSale(clientName: name, paye: paye, context: context);
        }
        if (event is RawKeyDownEvent && event.logicalKey == LogicalKeyboardKey.f2) {
          final name = controller.clientController.text;
          final paye = double.tryParse(controller.payeController.text) ?? 0.0;
          controller.printPreview(name, paye).then((val) {
            controller.submitSale(clientName: name, paye: paye, context: context);
          });
        }
        if (event is RawKeyDownEvent && event.logicalKey == LogicalKeyboardKey.f3) {
          final name = controller.clientController.text;
          final paye = double.tryParse(controller.payeController.text) ?? 0.0;
          controller.printPreviewA4WithFacture(name, paye);
        }
      },
      child: Scaffold(
        backgroundColor: _bg,
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(56),
          child: Container(
            color: _surface,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: SafeArea(
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(7),
                    decoration: BoxDecoration(color: _primaryLight, borderRadius: BorderRadius.circular(8)),
                    child: const Icon(Icons.point_of_sale_rounded, color: _primary, size: 18),
                  ),
                  const SizedBox(width: 10),
                  Text("Vente de Produits".tr,
                      style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: _textPrimary)),
                  const Spacer(),
                  SearchOption(),
                ],
              ),
            ),
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              // ── Search row ────────────────────────────────────────────────
              Row(
                children: [
                  Expanded(
                    child: _inputField(
                      controller: barcodeController,
                      focusNode: controller.barcodeFocusNode.value,
                      hint: "Entrez le Code-barres".tr,
                      icon: Icons.qr_code_scanner_rounded,
                      accentColor: _primary,
                      onSubmitted: (_) {
                        controller.fetchProductByBarcode(barcodeController.text, context);
                        barcodeController.clear();
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildTypeAheadField(),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Bay(),
              const SizedBox(height: 16),
              // ── Products table ────────────────────────────────────────────
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: _surface,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: _border),
                    boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 8, offset: const Offset(0, 2))],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(14),
                    child: Obx(() => SingleChildScrollView(
                      child: _buildDataTable(context),
                    )),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Totalcard(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTypeAheadField() {
    return TypeAheadField<userr>(
      textFieldConfiguration: TextFieldConfiguration(
        style: const TextStyle(fontSize: 13, color: _textPrimary),
        decoration: InputDecoration(
          hintText: "le Nom du produit".tr,
          hintStyle: const TextStyle(fontSize: 12, color: _textSecondary),
          prefixIcon: const Icon(Icons.search_rounded, size: 18, color: _textSecondary),
          filled: true, fillColor: _bg,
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
              Text("${suggestion.name} / ${suggestion.nomfornuseur} DA",
                  style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: _textPrimary)),
              Text("${suggestion.codebar}", style: const TextStyle(fontSize: 11, color: _textSecondary)),
            ],
          ),
        );
      },
      onSuggestionSelected: (userr? suggestion) {
        if (suggestion != null) {
          controller.fetchProductByBarcode(suggestion.codebar, context as BuildContext);
        }
      },
    );
  }

  Widget _inputField({
    required TextEditingController controller,
    required FocusNode focusNode,
    required String hint,
    required IconData icon,
    required Color accentColor,
    required Function(String) onSubmitted,
  }) {
    return TextField(
      controller: controller,
      focusNode: focusNode,
      inputFormatters: [UpperCaseTextFormatter()],
      style: const TextStyle(fontSize: 13, color: _textPrimary),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(fontSize: 12, color: _textSecondary),
        prefixIcon: Icon(icon, size: 18, color: _textSecondary),
        filled: true, fillColor: _bg,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide.none),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: _border)),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide(color: accentColor, width: 1.5)),
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      ),
      onSubmitted: onSubmitted,
    );
  }

  DataTable _buildDataTable(BuildContext context) {
    const headerStyle = TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: _textSecondary, letterSpacing: 0.5);

    return DataTable(
      headingRowColor: MaterialStateProperty.all(const Color(0xFFF9FAFB)),
      headingRowHeight: 44,
      dataRowMinHeight: 56,
      dataRowMaxHeight: 72,
      columnSpacing: 8,
      dividerThickness: 1,
      horizontalMargin: 16,
      columns: [
        DataColumn(label: Text("PRODUIT".tr, style: headerStyle)),
        DataColumn(label: Text("PRIX".tr, style: headerStyle)),
        DataColumn(label: Text("MODE".tr, style: headerStyle)),
        DataColumn(label: Text("QTÉ".tr, style: headerStyle)),
        DataColumn(label: Text("QTÉ rest".tr, style: headerStyle)),
        DataColumn(label: Text("TOTAL".tr, style: headerStyle)),
        DataColumn(label: Text("ACTIONS".tr, style: headerStyle)),
      ],
      rows: controller.products.map((product) {
        String qtyDisplay;
        String qtyHint;
        double displayTotal;

        if (product.isBoxMode && product.boxQuantity != null) {
          qtyDisplay = "${product.qt}";
          qtyHint = "Carton";
          displayTotal = product.qt * product.boxQuantity! * product.prixt;
        } else {
          qtyDisplay = "${product.qt}";
          qtyHint = "Unité";
          displayTotal = product.qt * product.prixt;
        }

        final modeColor = product.isBoxMode ? _primary : _success;
        final modeBg    = product.isBoxMode ? _primaryLight : _successLight;

        return DataRow(
          color: MaterialStateProperty.resolveWith((states) {
            if (states.contains(MaterialState.hovered)) return const Color(0xFFF0F4FF);
            return Colors.transparent;
          }),
          cells: [
            // Product name
            DataCell(SizedBox(
              width: 120,
              child: Text(product.nomproduit,
                  style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: _textPrimary),
                  overflow: TextOverflow.ellipsis),
            )),
            // Price field
            DataCell(SizedBox(
              width: 90,
              child: TextFormField(
                key: ValueKey('price_${product.codebar}_${product.prixt}_${product.isBoxMode}'),
                initialValue: product.prixt.toStringAsFixed(2),
                keyboardType: TextInputType.number,
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: modeColor),
                decoration: InputDecoration(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                  filled: true, fillColor: modeBg,
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(6), borderSide: BorderSide.none),
                  isDense: true,
                  suffix: Text("DA", style: TextStyle(fontSize: 9, color: modeColor)),
                ),
                onFieldSubmitted: (value) {
                  controller.changePrice(product, double.tryParse(value) ?? product.prixt, context);
                },
              ),
            )),
            // Mode toggle
            DataCell(product.hasBox
                ? InkWell(
              onTap: () => controller.toggleBoxMode(product, context),
              borderRadius: BorderRadius.circular(8),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: modeBg,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: modeColor.withOpacity(0.3)),
                ),
                child: Row(mainAxisSize: MainAxisSize.min, children: [
                  Icon(product.isBoxMode ? Icons.inventory_2_outlined : Icons.shopping_bag_outlined, size: 13, color: modeColor),
                  const SizedBox(width: 4),
                  Text(product.isBoxMode ? "Carton" : "Unité",
                      style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: modeColor)),
                ]),
              ),
            )
                : const Text("-", style: TextStyle(color: _textSecondary))),
            // Qty +/-
            DataCell(Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _qtyBtn(icon: Icons.remove_rounded, onTap: () => controller.decreaseQuantity(product, context)),
                const SizedBox(width: 4),
                SizedBox(
                  width: 70,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      TextFormField(
                        key: ValueKey('qty_${product.codebar}_${product.qt}_${product.isBoxMode}'),
                        initialValue: qtyDisplay,
                        keyboardType: TextInputType.number,
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13, color: _textPrimary),
                        decoration: InputDecoration(
                          contentPadding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
                          filled: true, fillColor: _bg,
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(6), borderSide: BorderSide.none),
                          isDense: true,
                        ),
                        onFieldSubmitted: (value) => controller.updateQuantity(product, value, context),
                        onChanged: (value) {
                          if (value.isNotEmpty) controller.updateQuantity(product, value, context);
                        },
                      ),
                      Text(qtyHint,
                          style: TextStyle(fontSize: 9, color: modeColor, fontWeight: FontWeight.w600)),
                    ],
                  ),
                ),
                const SizedBox(width: 4),
                _qtyBtn(icon: Icons.add_rounded, onTap: () => controller.increaseQuantity(product, context)),
              ],
            )),
            DataCell(SizedBox(
              width: 120,
              child: Text(product.nomproduit,
                  style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: _textPrimary),
                  overflow: TextOverflow.ellipsis),
            )),
            // Total
            DataCell(Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("${displayTotal.toStringAsFixed(2)} DA",
                    style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13, color: _textPrimary)),
                if (product.isBoxMode && product.boxQuantity != null)
                  Text(
                    "(${product.qt} × ${product.boxQuantity!.toInt()} = ${(product.qt * product.boxQuantity!).toInt()} u)",
                    style: const TextStyle(fontSize: 9, color: _textSecondary),
                  ),
              ],
            )),
            // Delete
            DataCell(InkWell(
              onTap: () => controller.removeProduct(product, context),
              borderRadius: BorderRadius.circular(6),
              child: Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(color: const Color(0xFFFDE8E8), borderRadius: BorderRadius.circular(6)),
                child: const Icon(Icons.delete_outline_rounded, size: 15, color: _danger),
              ),
            )),
          ],
        );
      }).toList(),
    );
  }

  Widget _qtyBtn({required IconData icon, required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(6),
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(color: _bg, borderRadius: BorderRadius.circular(6), border: Border.all(color: _border)),
        child: Icon(icon, size: 14, color: _textSecondary),
      ),
    );
  }
}

class UpperCaseTextFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    return newValue.copyWith(text: newValue.text.toUpperCase(), selection: newValue.selection);
  }
}


// ═══════════════════════════════════════════════════════════
// Panier  (bay.dart)
// ═══════════════════════════════════════════════════════════


class Panier extends StatefulWidget {
  const Panier({super.key});

  @override
  State<Panier> createState() => _PanierState();
}

class _PanierState extends State<Panier> {
  final DashController dashController = Get.put(DashController());
  final generatpdf pdfController = Get.put(generatpdf());

  // ── Design tokens ──────────────────────────────────────────────────────────
  static const _primary       = Color(0xFF1A56DB);
  static const _primaryLight  = Color(0xFFEBF2FF);
  static const _success       = Color(0xFF0E9F6E);
  static const _successLight  = Color(0xFFDEF7EC);
  static const _danger        = Color(0xFFE02424);
  static const _dangerLight   = Color(0xFFFDE8E8);
  static const _warning       = Color(0xFFD97706);
  static const _warningLight  = Color(0xFFFFF8E1);
  static const _amber         = Color(0xFFB45309);
  static const _amberLight    = Color(0xFFFEF3C7);
  static const _blue          = Color(0xFF1C64F2);
  static const _blueLight     = Color(0xFFE1EFFE);
  static const _surface       = Colors.white;
  static const _bg            = Color(0xFFF4F6FA);
  static const _border        = Color(0xFFE5E7EB);
  static const _textPrimary   = Color(0xFF111928);
  static const _textSecondary = Color(0xFF6B7280);

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: dashController.data(),
      builder: (BuildContext context, AsyncSnapshot snapshot) {
        return Container(
          width: double.infinity,
          height: MediaQuery.of(context).size.height * 0.55,
          decoration: BoxDecoration(
            color: _surface,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: _border),
            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 8, offset: const Offset(0, 2))],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: SingleChildScrollView(
              child: DataTable(
                headingRowColor: MaterialStateProperty.all(const Color(0xFFF9FAFB)),
                dataRowColor: MaterialStateProperty.resolveWith<Color?>((states) {
                  if (states.contains(MaterialState.selected)) return _successLight;
                  if (states.contains(MaterialState.hovered)) return const Color(0xFFF0F4FF);
                  return null;
                }),
                columnSpacing: 16,
                horizontalMargin: 16,
                headingRowHeight: 44,
                dataRowMinHeight: 56,
                dataRowMaxHeight: 60,
                dividerThickness: 1,
                columns: [
                  _col(dashController.langage2 == "Francer" ? "Produit" : "إسم المنتوج"),
                  _col(dashController.langage2 == "Francer" ? "Prix" : "سعر المنتج"),
                  _col(dashController.langage2 == "Francer" ? "Total" : "الثمن الجملي"),
                  _col(dashController.langage2 == "Francer" ? "Quantité" : "الكمية"),
                  _col(dashController.langage2 == "Francer" ? "Actions" : "عمليات"),
                ],
                rows: List<DataRow>.generate(
                  dashController.nom_de_produit.length,
                      (index) => DataRow(cells: [
                    DataCell(_buildProductNameCell(index)),
                    DataCell(_buildPriceCell(index)),
                    DataCell(_buildTotalPriceCell(index)),
                    DataCell(_buildQuantityControlCell(context, index)),
                    DataCell(_buildActionButtonsCell(context, index)),
                  ]),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  DataColumn _col(String label) {
    return DataColumn(
      label: Text(label.toUpperCase(),
          style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: _textSecondary, letterSpacing: 0.5)),
    );
  }

  Widget _buildProductNameCell(int index) {
    return Text(
      "${index + 1}. ${dashController.nom_de_produit[index]['nomproduit']}",
      style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: _textPrimary),
    );
  }

  Widget _buildPriceCell(int index) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(color: _primaryLight, borderRadius: BorderRadius.circular(6)),
      child: Text(
        "${dashController.nom_de_produit[index]['prixt']} DA",
        style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: _primary),
      ),
    );
  }

  Widget _buildTotalPriceCell(int index) {
    final total = double.parse(dashController.nom_de_produit[index]['prixt']) *
        double.parse(dashController.nom_de_produit[index]['qt']);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(color: _successLight, borderRadius: BorderRadius.circular(6)),
      child: Text(
        "${total.toStringAsFixed(2)} DA",
        style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: _success),
      ),
    );
  }

  Widget _buildQuantityControlCell(BuildContext context, int index) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _circleBtn(icon: Icons.remove_rounded, onTap: () => _decrementQuantity(index)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Text(
            dashController.nom_de_produit[index]['qt'],
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: _textPrimary),
          ),
        ),
        _circleBtn(icon: Icons.add_rounded, onTap: () => _incrementQuantity(index)),
      ],
    );
  }

  Widget _circleBtn({required IconData icon, required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(6),
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(color: _bg, borderRadius: BorderRadius.circular(6), border: Border.all(color: _border)),
        child: Icon(icon, size: 14, color: _textSecondary),
      ),
    );
  }

  Widget _buildActionButtonsCell(BuildContext context, int index) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _actionBtn(icon: CupertinoIcons.money_dollar, color: _success, bg: _successLight,
            tooltip: dashController.langage2 == "Francer" ? "Crédit" : "الديون",
            onTap: () => _showCreditDialog(context, index)),
        const SizedBox(width: 4),
        _actionBtn(icon: CupertinoIcons.pen, color: _warning, bg: _warningLight,
            tooltip: dashController.langage2 == "Francer" ? "Modifier" : "تعديل",
            onTap: () => _showEditDialog(context, index)),
        const SizedBox(width: 4),
        _actionBtn(icon: Icons.verified_outlined, color: _blue, bg: _blueLight,
            tooltip: dashController.langage2 == "Francer" ? "Garantie" : "الضمان",
            onTap: () => _showWarrantyDialog(context, index)),
        const SizedBox(width: 4),
        _actionBtn(icon: Icons.delete_outline_rounded, color: _danger, bg: _dangerLight,
            tooltip: dashController.langage2 == "Francer" ? "Supprimer" : "حذف",
            onTap: () => _deleteItem(index)),
      ],
    );
  }

  Widget _actionBtn({required IconData icon, required Color color, required Color bg, required String tooltip, required VoidCallback onTap}) {
    return Tooltip(
      message: tooltip,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(6),
        child: Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(6)),
          child: Icon(icon, size: 14, color: color),
        ),
      ),
    );
  }

  // ── Logic (unchanged) ──────────────────────────────────────────────────────

  void _incrementQuantity(int index) {
    setState(() {
      dashController.nom_de_produit[index]['qt'] =
          (int.parse(dashController.nom_de_produit[index]['qt']) + 1).toString();
      _requestFocus();
    });
  }

  void _decrementQuantity(int index) {
    setState(() {
      final currentQty = int.parse(dashController.nom_de_produit[index]['qt']);
      final price = int.parse(dashController.nom_de_produit[index]['prixt']);
      dashController.nom_de_produit[index]['qt'] = (currentQty - 1).toString();
      dashController.sub += price;
      dashController.all.value -= price;
      dashController.element[index] -= price;
      if (dashController.all.value <= 0) dashController.all.value = 0;
      if (currentQty - 1 < 1) {
        dashController.nom_de_produit.removeAt(index);
        dashController.element.removeAt(index);
      }
      _requestFocus();
    });
  }

  void _requestFocus() {
    dashController.focusNode2.requestFocus();
    dashController.focusNode1.requestFocus();
  }

  void _showCreditDialog(BuildContext context, int index) {
    dashController.focusNode1.requestFocus();
    dashController.text77.text = dashController.element2[index]["codebar"];
    for (var i = 0; i < dashController.nom_de_produit.length; i++) {
      if (dashController.nom_de_produit[i]["codebar"] == dashController.text77.text) {
        final item = dashController.nom_de_produit[i];
        int prixg = int.parse(item["prixg"]);
        int prixt = int.parse(item["prixt"]);
        int qt = int.parse(item["qt"]);
        dashController.nomproduittt = item["nomproduit"];
        dashController.prixggg = (prixg * qt).toString();
        dashController.priixbiniii = ((prixt * qt) - (prixg * qt)).toString();
        dashController.prixttt = (prixt * qt).toString();
        dashController.text88.text = (prixt * qt).toString();
      }
    }
    dashController.text55.text = dashController.text33.text;
    dashController.text99.text = "0";
    dashController.update();
    showDialog(context: context, builder: (_) => _buildCreditDialog(index));
  }

  AlertDialog _buildCreditDialog(int index) {
    final isFr = dashController.langage2 == "Francer";
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      title: Row(children: [
        Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: _successLight, borderRadius: BorderRadius.circular(8)),
            child: const Icon(CupertinoIcons.money_dollar, color: _success, size: 18)),
        const SizedBox(width: 10),
        Text(isFr ? "Crédit" : "الديون", style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: _textPrimary)),
      ]),
      content: SizedBox(
        width: MediaQuery.of(Get.context!).size.width * 0.3,
        child: Form(
          key: dashController.formkeyyy,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildProductIdField(index),
                const SizedBox(height: 12),
                _buildCustomerSearchField(),
                const SizedBox(height: 12),
                _buildCustomerNameField(),
                const SizedBox(height: 12),
                Row(children: [
                  Expanded(child: _buildTotalPriceField()),
                  const SizedBox(width: 12),
                  Expanded(child: _buildPaymentField()),
                ]),
              ],
            ),
          ),
        ),
      ),
      actions: [
        OutlinedButton(
          onPressed: () {
            dashController.focusNode1.requestFocus();
            _clearCreditFields();
            Navigator.of(Get.context!).pop();
          },
          style: OutlinedButton.styleFrom(foregroundColor: _textSecondary, side: const BorderSide(color: _border), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))),
          child: Text(isFr ? "Annuler" : "إلغاء"),
        ),
        ElevatedButton(
          onPressed: () {
            dashController.focusNode1.requestFocus();
            if (dashController.formkeyyy.currentState!.validate()) {
              setState(() {
                dashController.crid.value += (int.parse(dashController.text88.text) - int.parse(dashController.text99.text));
                dashController.rest.value += int.parse(dashController.text99.text);
                dashController.name = dashController.text33.text;
                dashController.prenom = dashController.text44.text;
                dashController.num = dashController.text55.text;
                if (int.parse(dashController.text99.text) == 0) {
                  dashController.nom_de_produit[index]['cridi'] = dashController.element2[index]['prixt'];
                  dashController.element2[index]['cridi'] = dashController.element2[index]['prixt'];
                }
                if (int.parse(dashController.text99.text) > 0) {
                  dashController.nom_de_produit[index]['verssement'] = dashController.text99.text;
                  dashController.element2[index]['verssement'] = dashController.text99.text;
                }
              });
              _clearCreditFields();
              Navigator.of(Get.context!).pop();
            }
          },
          style: ElevatedButton.styleFrom(backgroundColor: _success, foregroundColor: Colors.white, elevation: 0, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))),
          child: Text(isFr ? "Confirmer" : "دفع"),
        ),
      ],
    );
  }

  Widget _formField({required TextEditingController controller, required String label, required IconData icon, List<TextInputFormatter>? formatters, String? Function(String?)? validator, void Function(String)? onChanged}) {
    return TextFormField(
      controller: controller,
      inputFormatters: formatters,
      validator: validator,
      onChanged: onChanged,
      style: const TextStyle(fontSize: 13, color: _textPrimary),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(fontSize: 12, color: _textSecondary),
        prefixIcon: Icon(icon, size: 16, color: _textSecondary),
        filled: true, fillColor: _bg,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide.none),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: _border)),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: _primary, width: 1.5)),
        errorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: _danger)),
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      ),
    );
  }

  TextFormField _buildProductIdField(int index) {
    return TextFormField(
      controller: dashController.text77,
      style: const TextStyle(fontSize: 13, color: _textPrimary),
      decoration: _fieldDeco(dashController.langage2 == "Francer" ? "ID du produit" : "معرّف المنتج", Icons.paste_rounded),
      onChanged: (val) {
        setState(() {
          for (var i = 0; i <= dashController.testt.length - 1; i++) {
            if (dashController.testt[i]["id"] == dashController.text77.text ||
                dashController.testt[i]["codebar"] == dashController.text77.text) {
              dashController.nomproduittt = dashController.testt[i]["nomproduit"];
              dashController.prixggg = dashController.testt[i]["prixg"];
              dashController.priixbiniii = int.parse(dashController.testt[i]["prixt2"]) - int.parse(dashController.testt[i]["prixg"]);
              dashController.prixttt = dashController.testt[i]["prixt2"];
              dashController.text88.text = dashController.testt[i]["prixt2"];
            }
          }
        });
      },
    );
  }

  InputDecoration _fieldDeco(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      labelStyle: const TextStyle(fontSize: 12, color: _textSecondary),
      prefixIcon: Icon(icon, size: 16, color: _textSecondary),
      filled: true, fillColor: _bg,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide.none),
      enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: _border)),
      focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: _primary, width: 1.5)),
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
    );
  }

  Widget _buildCustomerSearchField() {
    return TypeAheadField<users>(
      textFieldConfiguration: TextFieldConfiguration(
        style: const TextStyle(fontSize: 13),
        decoration: _fieldDeco(dashController.langage2 == "Francer" ? "Nom et prénom" : "الإسم واللقب", Icons.search_rounded),
      ),
      suggestionsCallback: userDatasa.getuser,
      itemBuilder: (context, users? suggestion) {
        final user = suggestion!;
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          child: Text(dashController.langage2 == "Francer" ? "Nom: ${user.name}" : "الإسم: ${user.name}",
              style: const TextStyle(fontSize: 13, color: _textPrimary)),
        );
      },
      onSuggestionSelected: (users? suggestion) {
        final user = suggestion!;
        dashController.text33.text = user.name;
        for (var i = 0; i < dashController.nom_de_produit.length; i++) {
          if (dashController.nom_de_produit[i]["codebar"] == dashController.text77.text) {
            dashController.nomproduittt = dashController.nom_de_produit[i]["nomproduit"];
            int prixg = int.parse(dashController.nom_de_produit[i]["prixg"]);
            int prixt = int.parse(dashController.nom_de_produit[i]["prixt"]);
            int qt = int.parse(dashController.nom_de_produit[i]["qt"]);
            dashController.prixggg = (prixg * qt).toString();
            dashController.priixbiniii = ((prixt * qt) - (prixg * qt)).toString();
            dashController.prixttt = (prixt * qt).toString();
            dashController.text88.text = (prixt * qt).toString();
          }
        }
        dashController.text55.text = dashController.text33.text;
        dashController.text99.text = "0";
        dashController.update();
      },
    );
  }

  TextFormField _buildCustomerNameField() => TextFormField(
    controller: dashController.text33,
    style: const TextStyle(fontSize: 13),
    decoration: _fieldDeco(dashController.langage2 == "Francer" ? "Nom et prénom" : "الإسم واللقب", Icons.person_outline),
    validator: (val) => val!.isEmpty
        ? dashController.langage2 == "Francer" ? "Entrez votre nom complet" : "أدخل الإسم واللقب"
        : null,
  );

  TextFormField _buildTotalPriceField() => TextFormField(
    controller: dashController.text88,
    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
    style: const TextStyle(fontSize: 13),
    decoration: _fieldDeco(dashController.langage2 == "Francer" ? "Prix total" : "الثمن الجملي", Icons.monetization_on_outlined),
    validator: (text) => text == null || text.isEmpty
        ? dashController.langage2 == "Francer" ? 'Champ vide' : "النص فارغ"
        : null,
  );

  TextFormField _buildPaymentField() => TextFormField(
    controller: dashController.text99,
    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
    style: const TextStyle(fontSize: 13),
    decoration: _fieldDeco(dashController.langage2 == "Francer" ? "Versement" : "دفع", Icons.payments_outlined),
    validator: (text) => text == null || text.isEmpty
        ? dashController.langage2 == "Francer" ? 'Champ vide' : "النص فارغ"
        : null,
  );

  void _clearCreditFields() {
    dashController.text44.clear(); dashController.text55.clear();
    dashController.text66.clear(); dashController.text77.clear();
    dashController.text88.clear(); dashController.text99.clear();
  }

  void _showEditDialog(BuildContext context, int index) {
    setState(() {
      dashController.text40.text = (int.parse(dashController.nom_de_produit[index]['prixt2'])).toString();
    });
    final isFr = dashController.langage2 == "Francer";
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
                Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: _warningLight, borderRadius: BorderRadius.circular(8)),
                    child: Icon(CupertinoIcons.pen, color: _warning, size: 18)),
                const SizedBox(width: 10),
                Text(isFr ? "Modifier le prix" : "تعديل السعر",
                    style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: _textPrimary)),
              ]),
              const SizedBox(height: 16),
              Form(
                key: dashController.formkeyy,
                child: TextFormField(
                  controller: dashController.text40,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  style: const TextStyle(fontSize: 13),
                  decoration: _fieldDeco(isFr ? "Prix avec bénéfice" : "السعر مع الفائدة", Icons.monetization_on_outlined),
                  validator: (text) {
                    if (text == null || text.isEmpty ||
                        int.parse(text) < int.parse(dashController.nom_de_produit[index]['prixg'])) {
                      return isFr ? 'Valeur invalide' : "قيمة غير صالحة";
                    }
                    return null;
                  },
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    if (dashController.formkeyy.currentState!.validate()) {
                      setState(() {
                        final rest = dashController.nom_de_produit[index]['prixt'];
                        dashController.nom_de_produit[index]['prixt'] = dashController.text40.text;
                        dashController.nom_de_produit[index]['priixbini'] =
                            (int.parse(dashController.text40.text) - int.parse(dashController.nom_de_produit[index]['prixg'])).toString();
                        dashController.gedata();
                        dashController.element[index] = int.parse(dashController.text40.text) * int.parse(dashController.nom_de_produit[index]['qt']);
                        dashController.all.value -= ((int.parse(rest) * int.parse(dashController.nom_de_produit[index]['qt'])) - (int.parse(dashController.text40.text)) * int.parse(dashController.nom_de_produit[index]['qt']));
                        dashController.text40.clear();
                        Navigator.pop(context);
                      });
                    }
                    _requestFocus();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _warning, foregroundColor: Colors.white,
                    elevation: 0, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    padding: const EdgeInsets.symmetric(vertical: 11),
                  ),
                  child: Text(isFr ? "Modifier" : "تعديل"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showWarrantyDialog(BuildContext context, int index) {
    dashController.focusNode1.requestFocus();
    dashController.focusNode2.requestFocus();
    dashController.numbre();
    final isFr = dashController.langage2 == "Francer";
    setState(() {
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
                  Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: _blueLight, borderRadius: BorderRadius.circular(8)),
                      child: Icon(Icons.verified_outlined, color: _blue, size: 18)),
                  const SizedBox(width: 10),
                  Text(isFr ? "Certificat de Garantie" : "شهادة الضمان",
                      style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: _textPrimary)),
                ]),
                const SizedBox(height: 16),
                TextFormField(
                  controller: dashController.nom_client,
                  style: const TextStyle(fontSize: 13),
                  decoration: _fieldDeco(isFr ? "Nom du client" : "الإسم الكامل", Icons.person_outline),
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: dashController.adrasse_client,
                  style: const TextStyle(fontSize: 13),
                  decoration: _fieldDeco(isFr ? "Adresse du client" : "العنوان", Icons.location_city_outlined),
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: dashController.telephone_client,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  style: const TextStyle(fontSize: 13),
                  decoration: _fieldDeco(isFr ? "Numéro de téléphone" : "رقم الهاتف", Icons.phone_outlined),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Navigator.of(context).pop();
                      showDialog(
                        context: context,
                        builder: (_) => Dialog(
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                          child: AlertDialog(
                            content: garanter(
                              dashController.boutique,
                              dashController.nom_de_produit[index]['nomproduit'],
                              dashController.nom_de_produit[index]['prixt'],
                              (dashController.num1 * 99 * 98 * 09 * 07).toString(),
                              dashController.nom_client.text,
                              dashController.adrasse_client.text,
                              dashController.telephone_client.text,
                            ),
                          ),
                        ),
                      );
                    },
                    icon: const Icon(Icons.print_outlined, size: 16),
                    label: Text(isFr ? "Imprimer" : "طباعة"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _blue, foregroundColor: Colors.white,
                      elevation: 0, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      padding: const EdgeInsets.symmetric(vertical: 11),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    });
  }

  void _deleteItem(int index) {
    dashController.focusNode1.requestFocus();
    dashController.focusNode2.requestFocus();
    setState(() {
      dashController.nom_de_produit.removeAt(index);
      if (dashController.all.value <= 0 || dashController.element.isEmpty) {
        dashController.all.value = 0;
      }
    });
  }
}