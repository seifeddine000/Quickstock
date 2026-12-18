import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_typeahead/flutter_typeahead.dart';
import 'package:get/get.dart';
import 'package:quickcounts/all/opiration/clientvoi.dart';
import 'package:quickcounts/all/opiration/codebarrrr.dart';
import 'package:quickcounts/all/opiration/reparation2.dart';
import 'package:quickcounts/controleur/Pdfgerater.dart';
import 'package:quickcounts/controleur/cridiControleur.dart';
import 'package:quickcounts/controleur/dashbord.dart';
import 'package:quickcounts/controleur/product.dart';
import 'package:quickcounts/inscri/TICKETBOUTIQUE.dart';
import 'package:quickcounts/inscri/datarecherche.dart';
import 'package:quickcounts/inscri/numiro.dart';

class Bay extends StatefulWidget {
  const Bay({super.key});

  @override
  State<Bay> createState() => _BayState();
}

class _BayState extends State<Bay> {
  final DashController dashbordcontroleur = Get.put(DashController());
  final generatpdf pdfcontroleur = Get.put(generatpdf());
  final ProductController controller = Get.put(ProductController());
  final formkey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildCompactButton(
            icon: Icons.print,
            label: "58mm (F2)",
            color: Color(0xFF3B82F6),
            onPressed: () async {
              await controller.printPreview("", 0.0);
              await controller.submitSale(
                clientName: '',
                paye: 0.0,
                context: context,
                createFacture: false,
              );
            },
          ),
          SizedBox(width: 8),
          _buildCompactButton(
            icon: Icons.description,
            label: "A4 (F3)",
            color: Color(0xFF8B5CF6),
            onPressed: () {
              _showClientSelectionForA4Print(context);
            },
          ),
          SizedBox(width: 8),
          _buildCompactButton(
            icon: Icons.check_circle,
            label: "Submit (F1)",
            color: Color(0xFF10B981),
            onPressed: () async {
              await controller.submitSale(
                clientName: '',
                paye: 0.0,
                context: context,
                createFacture: false,
              );
            },
          ),
          SizedBox(width: 8),
          _buildCompactButton(
            icon: Icons.credit_card,
            label: "Crédit",
            color: Color(0xFFF59E0B),
            onPressed: () => _showModernPaymentDialog(context),
          ),
          SizedBox(width: 8),
          _buildCompactButton(
            icon: Icons.open_in_new,
            label: "Window",
            color: Color(0xFFEF4444),
            onPressed: () async {
              dashbordcontroleur.focusNode1.requestFocus();
              try {
                dashbordcontroleur.openNewWindow();
              } catch (e) {
                print('Window open error: $e');
              }
            },
          ),
          SizedBox(width: 8),
          _buildCompactButton(
            icon: Icons.keyboard_return,
            label: "Retour",
            color: Color(0xFF14B8A6),
            onPressed: () => _showModernReturnDialog(context),
          ),
          SizedBox(width: 8),
          _buildCompactButton(
            icon: Icons.qr_code_scanner,
            label: "Scan",
            color: Color(0xFF06B6D4),
            onPressed: () => _showBarcodeReturnDialog(context),
          ),
          Spacer(),
          SizedBox(width: 100),
        ],
      ),
    );
  }

  Widget _buildCompactButton({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onPressed,
  }) {
    return Material(
      color: color,
      borderRadius: BorderRadius.circular(8),
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(8),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: Colors.white, size: 18),
              SizedBox(width: 6),
              Text(
                label.tr,
                style: TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // =====================================================
  // CLIENT SELECTION FOR A4 PRINT WITH FACTURE
  // =====================================================
  void _showClientSelectionForA4Print(BuildContext context) async {
    await controller.fetchAllClients();

    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Container(
          width: 600,
          height: 700,
          padding: EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(Icons.description, color: Color(0xFF8B5CF6), size: 28),
                      SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Facture A4',
                              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF1F2937))),
                          Text('Sélectionnez un client pour créer une facture',
                              style: TextStyle(fontSize: 12, color: Colors.grey[600])),
                        ],
                      ),
                    ],
                  ),
                  IconButton(icon: Icon(Icons.close), onPressed: () => Get.back()),
                ],
              ),
              SizedBox(height: 20),
              TextField(
                controller: controller.clientSearchController,
                onChanged: (value) => controller.searchClients(value),
                decoration: InputDecoration(
                  hintText: 'Rechercher par nom ou téléphone...',
                  prefixIcon: Icon(Icons.search, color: Color(0xFF6366F1)),
                  filled: true,
                  fillColor: Color(0xFFF9FAFB),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: Color(0xFFE5E7EB))),
                  enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: Color(0xFFE5E7EB))),
                  focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: Color(0xFF6366F1), width: 2)),
                ),
              ),
              SizedBox(height: 16),
              Expanded(
                child: Obx(() {
                  if (controller.isLoadingClients.value) {
                    return Center(child: CircularProgressIndicator(color: Color(0xFF6366F1)));
                  }
                  if (controller.clientsList.isEmpty) {
                    return Center(
                      child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                        Icon(Icons.people_outline, size: 80, color: Colors.grey[300]),
                        SizedBox(height: 16),
                        Text('Aucun client trouvé', style: TextStyle(fontSize: 18, color: Colors.grey[600])),
                      ]),
                    );
                  }
                  return ListView.builder(
                    itemCount: controller.clientsList.length,
                    itemBuilder: (context, index) {
                      final client = controller.clientsList[index];
                      final hasCredit = client.creditActuel != null && client.creditActuel! > 0;
                      return Container(
                        margin: EdgeInsets.only(bottom: 12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Color(0xFFE5E7EB), width: 1),
                          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 5, offset: Offset(0, 2))],
                        ),
                        child: InkWell(
                          onTap: () async {
                            Get.back();
                            controller.selectClient(client);
                            _showPaymentDialogForClient(context, client);
                          },
                          borderRadius: BorderRadius.circular(12),
                          child: Padding(
                            padding: EdgeInsets.all(16),
                            child: Row(
                              children: [
                                Container(
                                  width: 50, height: 50,
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)]),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Center(child: Text(
                                    client.nom.isNotEmpty ? client.nom[0].toUpperCase() : '?',
                                    style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                                  )),
                                ),
                                SizedBox(width: 16),
                                Expanded(
                                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                    Text(client.fullName, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF1F2937))),
                                    SizedBox(height: 4),
                                    if (client.telephone.isNotEmpty)
                                      Row(children: [
                                        Icon(Icons.phone, size: 14, color: Colors.grey[500]),
                                        SizedBox(width: 4),
                                        Text(client.telephone, style: TextStyle(fontSize: 14, color: Colors.grey[600])),
                                      ]),
                                  ]),
                                ),
                                if (hasCredit)
                                  Container(
                                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                    decoration: BoxDecoration(color: Color(0xFFFEE2E2), borderRadius: BorderRadius.circular(20)),
                                    child: Text('${client.creditActuel!.toStringAsFixed(0)} DA',
                                        style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Color(0xFFDC2626))),
                                  ),
                                SizedBox(width: 8),
                                Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey[400]),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  );
                }),
              ),
              SizedBox(height: 16),
              OutlinedButton.icon(
                onPressed: () async {
                  Get.back();
                  await controller.printPreviewA4WithFacture("Client en Espèces", 0.0);
                  await controller.submitSale(clientName: '', paye: 0.0, context: context, createFacture: false);
                },
                icon: Icon(Icons.money, size: 20),
                label: Text('Vente au comptant (Sans facture)'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: Color(0xFF6366F1),
                  side: BorderSide(color: Color(0xFF6366F1)),
                  minimumSize: Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // =====================================================
  // PAYMENT DIALOG FOR SELECTED CLIENT (A4 FACTURE)
  // =====================================================
  void _showPaymentDialogForClient(BuildContext context, client) {
    final TextEditingController payeController = TextEditingController();

    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Container(
          width: 450,
          padding: EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 50, height: 50,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)]),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Center(child: Text(
                      client.nom.isNotEmpty ? client.nom[0].toUpperCase() : '?',
                      style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                    )),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(client.fullName, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF1F2937))),
                      if (client.telephone.isNotEmpty)
                        Text(client.telephone, style: TextStyle(fontSize: 14, color: Colors.grey[600])),
                    ]),
                  ),
                  IconButton(icon: Icon(Icons.close, size: 20), onPressed: () => Get.back()),
                ],
              ),
              SizedBox(height: 20),
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(color: Color(0xFFF9FAFB), borderRadius: BorderRadius.circular(12), border: Border.all(color: Color(0xFFE5E7EB))),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Total à payer:', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    Obx(() => Text('${controller.totalPrice.value.toStringAsFixed(2)} DA',
                        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF6366F1)))),
                  ],
                ),
              ),
              SizedBox(height: 16),
              TextField(
                controller: payeController,
                keyboardType: TextInputType.number,
                autofocus: true,
                decoration: InputDecoration(
                  labelText: "Montant Payé".tr,
                  prefixIcon: Icon(Icons.payments, size: 20),
                  suffixText: "DA",
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                ),
                onChanged: (value) {
                  final paye = double.tryParse(value) ?? 0.0;
                  controller.cridi.value = controller.totalPrice.value - paye;
                },
              ),
              SizedBox(height: 12),
              Obx(() {
                if (controller.cridi.value > 0) {
                  return Container(
                    padding: EdgeInsets.all(12),
                    decoration: BoxDecoration(color: Color(0xFFFEE2E2), borderRadius: BorderRadius.circular(8), border: Border.all(color: Color(0xFFDC2626), width: 1)),
                    child: Row(children: [
                      Icon(Icons.warning_amber, color: Color(0xFFDC2626), size: 20),
                      SizedBox(width: 8),
                      Text('Crédit: ${controller.cridi.value.toStringAsFixed(2)} DA',
                          style: TextStyle(color: Color(0xFFDC2626), fontWeight: FontWeight.bold, fontSize: 14)),
                    ]),
                  );
                }
                return SizedBox.shrink();
              }),
              SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Get.back(),
                      style: OutlinedButton.styleFrom(padding: EdgeInsets.symmetric(vertical: 14), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
                      child: Text("Annuler".tr),
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    flex: 2,
                    child: ElevatedButton.icon(
                      onPressed: () async {
                        final paye = double.tryParse(payeController.text.trim()) ?? 0.0;
                        controller.cridi.value = controller.totalPrice.value - paye;
                        Get.back();
                        await controller.printPreviewA4WithFacture(client.fullName, paye);
                        await controller.submitSale(clientName: client.fullName, paye: paye, context: context, createFacture: true);
                      },
                      icon: Icon(Icons.description, size: 18),
                      label: Text("Créer Facture A4", style: TextStyle(fontSize: 14)),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFF8B5CF6), foregroundColor: Colors.white,
                        padding: EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // =====================================================
  // CREDIT SALE DIALOG
  // ONLY CHANGE: nameController TextField → client name
  //              dropdown with search + add new by name
  // payeController, onChanged, Annuler, 58mm, A4 = verbatim
  // =====================================================
  void _showModernPaymentDialog(BuildContext context) {
    final TextEditingController nameController = TextEditingController();
    final TextEditingController payeController = TextEditingController();

    // ── NEW state (4 lines) ────────────────────────────────────────────────
    final CreditController creditCtrl       = Get.put(CreditController());
    final RxString         searchQuery      = ''.obs;
    final RxBool           dropdownOpen     = false.obs;
    final RxBool           showAddNew       = false.obs;
    final TextEditingController newNameCtrl = TextEditingController();
    // ──────────────────────────────────────────────────────────────────────

    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Container(
          width: 450,
          padding: EdgeInsets.all(24),
          child: Obx(() {
            // unique client names filtered live
            final seen   = <String>{};
            final unique = creditCtrl.credits
                .where((c) => searchQuery.value.isEmpty ||
                c.nom.toLowerCase().contains(searchQuery.value.toLowerCase()))
                .where((c) => seen.add(c.nom.toLowerCase()))
                .toList();

            return SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  // ── ORIGINAL header (verbatim) ───────────────────────────
                  Row(
                    children: [
                      Icon(Icons.credit_card, color: Color(0xFFF59E0B), size: 24),
                      SizedBox(width: 12),
                      Text("Vente à Crédit".tr,
                          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF1F2937))),
                      Spacer(),
                      IconButton(icon: Icon(Icons.close, size: 20), onPressed: () => Get.back()),
                    ],
                  ),
                  SizedBox(height: 20),

                  // ── NEW: client name dropdown (replaces plain TextField) ──
                  // When a name is selected → shows amber chip; tap to change.
                  // When no selection → shows search field + dropdown list.
                  // "Ajouter" row at bottom of list → shows add-by-name row.
                  // nameController.text is always kept in sync → buttons work as-is.

                  if (nameController.text.isNotEmpty && !dropdownOpen.value) ...[
                    // Selected name chip
                    GestureDetector(
                      onTap: () {
                        nameController.clear();
                        searchQuery.value  = '';
                        dropdownOpen.value = true;
                        showAddNew.value   = false;
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                        decoration: BoxDecoration(
                          color: Color(0xFFFFFBEB),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Color(0xFFF59E0B).withOpacity(0.5)),
                        ),
                        child: Row(children: [
                          CircleAvatar(radius: 13, backgroundColor: Color(0xFFF59E0B),
                              child: Icon(Icons.person_rounded, size: 14, color: Colors.white)),
                          SizedBox(width: 10),
                          Expanded(child: Text(nameController.text,
                              style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Color(0xFF1F2937)))),
                          Icon(Icons.edit_outlined, size: 15, color: Color(0xFF6B7280)),
                        ]),
                      ),
                    ),
                  ] else ...[
                    // Search field — same label/decoration as original TextField
                    TextField(
                      decoration: InputDecoration(
                        labelText: "Nom du Client".tr,
                        prefixIcon: Icon(Icons.person, size: 20),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                        contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                      ),
                      onChanged: (v) {
                        searchQuery.value   = v;
                        nameController.text = v; // keep original in sync
                        dropdownOpen.value  = true;
                        showAddNew.value    = false;
                      },
                      onTap: () { dropdownOpen.value = true; },
                    ),

                    // Dropdown list
                    if (dropdownOpen.value) ...[
                      SizedBox(height: 4),
                      Container(
                        constraints: BoxConstraints(maxHeight: 180),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Color(0xFFE5E7EB)),
                          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 8, offset: Offset(0, 3))],
                        ),
                        child: creditCtrl.isLoading.value
                            ? Padding(padding: EdgeInsets.all(14),
                            child: Center(child: SizedBox(width: 18, height: 18,
                                child: CircularProgressIndicator(strokeWidth: 2))))
                            : ListView.builder(
                          shrinkWrap: true,
                          padding: EdgeInsets.zero,
                          itemCount: unique.length + 1,
                          itemBuilder: (_, i) {
                            // Last row = add new
                            if (i == unique.length) {
                              return InkWell(
                                onTap: () {
                                  showAddNew.value   = true;
                                  dropdownOpen.value = false;
                                  newNameCtrl.text   = searchQuery.value;
                                },
                                child: Container(
                                  padding: EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                                  decoration: BoxDecoration(border: Border(top: BorderSide(color: Color(0xFFE5E7EB)))),
                                  child: Row(children: [
                                    Icon(Icons.person_add_outlined, size: 16, color: Color(0xFFF59E0B)),
                                    SizedBox(width: 8),
                                    Text("Ajouter un nouveau client".tr,
                                        style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Color(0xFFF59E0B))),
                                  ]),
                                ),
                              );
                            }
                            final c = unique[i];
                            return InkWell(
                              onTap: () {
                                nameController.text = c.nom; // sync original
                                searchQuery.value   = c.nom;
                                dropdownOpen.value  = false;
                                showAddNew.value    = false;

                              },
                              child: Container(
                                padding: EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                                decoration: i < unique.length - 1
                                    ? BoxDecoration(border: Border(bottom: BorderSide(color: Color(0xFFE5E7EB))))
                                    : null,
                                child: Row(children: [
                                  CircleAvatar(radius: 12, backgroundColor: Color(0xFFFEF3C7),
                                      child: Icon(Icons.person_rounded, size: 13, color: Color(0xFFF59E0B))),
                                  SizedBox(width: 10),
                                  Expanded(child: Text(c.nom, style: TextStyle(fontSize: 13, color: Color(0xFF1F2937)))),
                                  if (c.cridii > 0)
                                    Container(
                                      padding: EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                                      decoration: BoxDecoration(color: Color(0xFFFEE2E2), borderRadius: BorderRadius.circular(5)),
                                      child: Text('${c.cridii.toStringAsFixed(0)} DA',
                                          style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: Color(0xFFDC2626))),
                                    ),
                                ]),
                              ),
                            );
                          },
                        ),
                      ),
                    ],

                    // Add new client — name only
                    if (showAddNew.value) ...[
                      SizedBox(height: 8),
                      Row(children: [
                        Expanded(
                          child: TextField(
                            controller: newNameCtrl,
                            decoration: InputDecoration(
                              labelText: "Nom du nouveau client".tr,
                              prefixIcon: Icon(Icons.person_outline, size: 20),
                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                              contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                            ),
                          ),
                        ),
                        SizedBox(width: 8),
                        ElevatedButton(
                          onPressed: () {
                            final name = newNameCtrl.text.trim();
                            if (name.isEmpty) return;
                            nameController.text = name; // sync original
                            searchQuery.value   = name;
                            showAddNew.value    = false;
                            dropdownOpen.value  = false;
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xFFF59E0B),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                            padding: EdgeInsets.symmetric(horizontal: 14, vertical: 14),
                          ),
                          child: Text("OK", style: TextStyle(color: Colors.white)),
                        ),
                      ]),
                    ],
                  ],
                  // ── END NEW ──────────────────────────────────────────────

                  SizedBox(height: 12),

                  // ── ORIGINAL: payeController field (verbatim) ────────────
                  TextField(
                    controller: payeController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: "Montant Payé (DA)".tr,
                      prefixIcon: Icon(Icons.payments, size: 20),
                      suffixText: "DA",
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                      contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                    ),
                    onChanged: (value) {
                      final paye = double.tryParse(value) ?? 0.0;
                      controller.cridi.value = controller.totalPrice.value - paye;
                    },
                  ),
                  SizedBox(height: 20),

                  // ── ORIGINAL: buttons (verbatim) ─────────────────────────
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => Get.back(),
                          style: OutlinedButton.styleFrom(
                            padding: EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                          ),
                          child: Text("Annuler".tr),
                        ),
                      ),
                      SizedBox(width: 8),
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () async {
                            final name = nameController.text.trim();
                            final paye = double.tryParse(payeController.text.trim()) ?? 0.0;
                            controller.cridi.value = controller.totalPrice.value - paye;
                            Get.back();
                            await controller.printPreview(name, paye);
                            await controller.submitSale(
                              clientName: name, paye: paye, context: context, createFacture: false,
                            );
                          },
                          icon: Icon(Icons.print, size: 16),
                          label: Text("58mm"),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xFF3B82F6),
                            padding: EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                          ),
                        ),
                      ),
                      SizedBox(width: 8),
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () async {
                            final name = nameController.text.trim();
                            final paye = double.tryParse(payeController.text.trim()) ?? 0.0;
                            controller.cridi.value = controller.totalPrice.value - paye;
                            Get.back();
                            await controller.printPreviewA4WithFacture(name, paye);
                            await controller.submitSale(
                              clientName: name, paye: paye, context: context, createFacture: false,
                            );
                          },
                          icon: Icon(Icons.description, size: 16),
                          label: Text("A4"),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xFF8B5CF6),
                            padding: EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          }),
        ),
      ),
    );
  }

  // =====================================================
  // RETURN DIALOGS — verbatim, zero changes
  // =====================================================
  void _showModernReturnDialog(BuildContext context) {
    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Container(
          width: 500,
          padding: EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.keyboard_return, color: Color(0xFF14B8A6), size: 24),
                  SizedBox(width: 12),
                  Text("Retour un Produit".tr,
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF1F2937))),
                  Spacer(),
                  IconButton(icon: Icon(Icons.close, size: 20), onPressed: () => Get.back()),
                ],
              ),
              SizedBox(height: 20),
              TypeAheadField<userr>(
                textFieldConfiguration: TextFieldConfiguration(
                  decoration: InputDecoration(
                    hintText: "Rechercher le produit...".tr,
                    prefixIcon: Icon(Icons.search, size: 20),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                    contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                  ),
                ),
                suggestionsCallback: userrApi.getuser,
                itemBuilder: (context, userr? suggestion) {
                  final u = suggestion!;
                  return ListTile(
                    dense: true,
                    leading: Icon(Icons.inventory_2, color: Color(0xFF6366F1), size: 20),
                    title: Text(u.name, style: TextStyle(fontSize: 14)),
                    subtitle: Text(u.codebar, style: TextStyle(fontSize: 12)),
                  );
                },
                onSuggestionSelected: (userr? suggestion) async {
                  final selected = suggestion!;
                  dashbordcontroleur.focusNode1.requestFocus();
                  try {
                    await dashbordcontroleur.addata("${selected.codebar}").then((val) {
                      dashbordcontroleur.ventedetale.clear();
                      dashbordcontroleur.text33.clear();
                      Get.back();
                    });
                  } catch (e) {
                    print("Retour error: $e");
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showBarcodeReturnDialog(BuildContext context) {
    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Container(
          width: 400,
          padding: EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.qr_code_scanner, color: Color(0xFF06B6D4), size: 24),
                  SizedBox(width: 12),
                  Text("Scanner Retour".tr,
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF1F2937))),
                  Spacer(),
                  IconButton(icon: Icon(Icons.close, size: 20), onPressed: () => Get.back()),
                ],
              ),
              SizedBox(height: 20),
              TextField(
                decoration: InputDecoration(
                  hintText: "Scannez le code-barres...".tr,
                  prefixIcon: Icon(Icons.qr_code_2, size: 20),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                  contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                ),
                onSubmitted: (value) {
                  _handleRetourProduct(value, context);
                  Get.back();
                },
                controller: dashbordcontroleur.ventedetale,
                autofocus: true,
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _handleRetourProduct(String text, BuildContext context) async {
    dashbordcontroleur.focusNode1.requestFocus();
    print("this barcode${text} ");
    try {
      await dashbordcontroleur.addata("${text}").then((val) {
        dashbordcontroleur.ventedetale.clear();
        dashbordcontroleur.text33.clear();
      });
    } catch (e) {
      print("Retour error: $e");
    }
  }
}