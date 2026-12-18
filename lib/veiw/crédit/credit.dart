import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:quickcounts/controleur/Auth.dart';
import 'package:quickcounts/controleur/cridiControleur.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:quickcounts/veiw/cr%C3%A9dit/Creditinfo.dart';

class CreditView extends StatefulWidget {
  CreditView({super.key});

  @override
  State<CreditView> createState() => _CreditViewState();
}

class _CreditViewState extends State<CreditView> with TickerProviderStateMixin {
  late CreditController controller;
  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;

  AuthController auth = Get.put(AuthController());

  // ── Design tokens (same as StockView) ──────────────────────────────────────
  static const _bg            = Color(0xFFF4F6FA);
  static const _surface       = Colors.white;
  static const _primary       = Color(0xFF1A56DB);
  static const _primaryLight  = Color(0xFFEBF2FF);
  static const _success       = Color(0xFF0E9F6E);
  static const _successLight  = Color(0xFFDEF7EC);
  static const _danger        = Color(0xFFE02424);
  static const _dangerLight   = Color(0xFFFDE8E8);
  static const _textPrimary   = Color(0xFF111928);
  static const _textSecondary = Color(0xFF6B7280);
  static const _border        = Color(0xFFE5E7EB);

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 400));
    _fadeAnimation =
        CurvedAnimation(parent: _fadeController, curve: Curves.easeOut);
    _fadeController.forward();

    if (!Get.isRegistered<CreditController>()) {
      Get.lazyPut(() => CreditController());
    }
    controller = Get.find<CreditController>();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    if (Get.isRegistered<CreditController>()) {
      Get.delete<CreditController>();
    }
    super.dispose();
  }

  // ── BUILD ───────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bg,
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(),
            _buildStatsRow(),
            _buildSearchBar(),
            const SizedBox(height: 8),
            Expanded(child: _buildTableCard()),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }

  // ── HEADER ──────────────────────────────────────────────────────────────────

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 20, 24, 16),
      color: _surface,
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: _dangerLight,
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.receipt_long_outlined,
                color: _danger, size: 22),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Credit Report'.tr,
                  style: const TextStyle(
                      color: _textPrimary,
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      letterSpacing: -0.3)),
              Text('Track and manage customer credits'.tr,
                  style: const TextStyle(
                      color: _textSecondary, fontSize: 12)),
            ],
          ),
        ],
      ),
    );
  }

  // ── STAT CARDS ──────────────────────────────────────────────────────────────

  Widget _buildStatsRow() {
    return Obx(() {
      final role = auth.Role.value.role;
      final totalCredit = controller.totalCredit.value;
      final totalPaid = controller.totalPaid.value;

      if (role != "sdb") return const SizedBox.shrink();

      return Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
        child: Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            _buildStatCard(
              label: "Total Credit".tr,
              value: "${totalCredit.toStringAsFixed(2)} DA",
              icon: Icons.money_off_rounded,
              color: _danger,
              bgColor: _dangerLight,
            ),
            _buildStatCard(
              label: "Total Paid".tr,
              value: "${totalPaid.toStringAsFixed(2)} DA",
              icon: Icons.check_circle_outline_rounded,
              color: _success,
              bgColor: _successLight,
            ),
          ],
        ),
      );
    });
  }

  Widget _buildStatCard({
    required String label,
    required String value,
    required IconData icon,
    required Color color,
    required Color bgColor,
  }) {
    return Container(
      width: 185,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: _surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _border, width: 1),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 8,
              offset: const Offset(0, 2)),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(9),
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, size: 18, color: color),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label,
                    style: const TextStyle(
                        fontSize: 11,
                        color: _textSecondary,
                        fontWeight: FontWeight.w500),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis),
                const SizedBox(height: 2),
                Text(value,
                    style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: _textPrimary),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ── SEARCH BAR ──────────────────────────────────────────────────────────────

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: _surface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: _border),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(0.03),
                blurRadius: 6,
                offset: const Offset(0, 2)),
          ],
        ),
        child: TextField(
          onChanged: controller.filterCredits,
          style: const TextStyle(fontSize: 13, color: _textPrimary),
          decoration: InputDecoration(
            hintText: "Search by name...".tr,
            hintStyle:
            const TextStyle(fontSize: 13, color: _textSecondary),
            prefixIcon: const Icon(Icons.search_rounded,
                color: _textSecondary, size: 18),
            filled: true,
            fillColor: _bg,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide.none,
            ),
            contentPadding:
            const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
          ),
        ),
      ),
    );
  }

  // ── TABLE CARD ──────────────────────────────────────────────────────────────

  Widget _buildTableCard() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      child: Container(
        decoration: BoxDecoration(
          color: _surface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: _border),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(0.04),
                blurRadius: 8,
                offset: const Offset(0, 2)),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(14),
          child: _buildDataTable(),
        ),
      ),
    );
  }

  Widget _buildDataTable() {
    const headerStyle = TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w600,
        color: _textSecondary,
        letterSpacing: 0.5);

    DataColumn col(String label) =>
        DataColumn(label: Text(label.toUpperCase(), style: headerStyle));

    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: SizedBox(
            width: constraints.maxWidth,
            child: Obx(() => DataTable(
              headingRowColor:
              MaterialStateProperty.all(const Color(0xFFF9FAFB)),
              headingRowHeight: 44,
              dataRowMinHeight: 56,
              dataRowMaxHeight: 64,
              dividerThickness: 1,
              columnSpacing: 0,
              horizontalMargin: 14,
              columns: [
                col("Name".tr),
                col("Date".tr),
                col("Total".tr),
                col("Credit".tr),
                col("Paid".tr),
                col("Actions".tr),
                col("Delete".tr),
              ],
              rows: controller.filteredCredits.map((credit) {
                final controllerText = TextEditingController();
                final isPaid = credit.cridii == 0.0;

                return DataRow(
                  color: MaterialStateProperty.resolveWith((states) {
                    if (states.contains(MaterialState.hovered)) {
                      return const Color(0xFFF0F4FF);
                    }
                    return Colors.transparent;
                  }),
                  cells: [
                    // Name
                    DataCell(Text(credit.nom,
                        style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: _textPrimary))),

                    // Date
                    DataCell(Text(credit.datecridi,
                        style: const TextStyle(
                            fontSize: 12, color: _textSecondary))),

                    // Total
                    DataCell(Text("${credit.prixt} DA",
                        style: const TextStyle(
                            fontSize: 13, color: _textPrimary))),

                    // Credit (remaining)
                    DataCell(Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: isPaid ? _successLight : _dangerLight,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text("${credit.cridii} DA",
                          style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: isPaid ? _success : _danger)),
                    )),

                    // Amount Paid
                    DataCell(Text("${credit.amountPaid} DA",
                        style: const TextStyle(
                            fontSize: 13, color: _textPrimary))),

                    // Actions
                    DataCell(Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Payment input
                        SizedBox(
                          width: 90,
                          child: TextField(
                            controller: controllerText,
                            keyboardType: TextInputType.number,
                            style: const TextStyle(
                                fontSize: 12, color: _textPrimary),
                            decoration: InputDecoration(
                              hintText: "Amount".tr,
                              hintStyle: const TextStyle(
                                  fontSize: 11, color: _textSecondary),
                              filled: true,
                              fillColor: _bg,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(6),
                                borderSide: BorderSide.none,
                              ),
                              contentPadding: const EdgeInsets.symmetric(
                                  vertical: 6, horizontal: 8),
                            ),
                          ),
                        ),
                        const SizedBox(width: 4),
                        // Info
                        _actionBtn(
                          icon: Icons.info_outline_rounded,
                          color: _primary,
                          tooltip: "Details".tr,
                          onTap: () =>
                              Get.to(() => InvoiceDetailView(nom: credit.nom)),
                        ),
                        const SizedBox(width: 4),
                        // Save payment
                        _actionBtn(
                          icon: Icons.save_outlined,
                          color: _success,
                          tooltip: "Save Payment".tr,
                          onTap: () {
                            final newPaid =
                            double.tryParse(controllerText.text);
                            if (newPaid != null) {
                              final totalPaid = newPaid + credit.amountPaid;
                              final remaining = credit.prixt - totalPaid;
                              controller.updateCreditAmount(
                                  credit.id, totalPaid, newPaid);
                              _showPaymentTicket(
                                context: context,
                                name: credit.nom,
                                total: credit.prixt,
                                paid: totalPaid,
                                credit: remaining,
                                date: credit.datecridi,
                              );
                            } else {
                              Get.snackbar("Invalid input".tr,
                                  "Please enter a valid number".tr);
                            }
                          },
                        ),
                        const SizedBox(width: 4),
                        // Print
                        _actionBtn(
                          icon: Icons.print_outlined,
                          color: const Color(0xFFFF5A1F),
                          tooltip: "Print Receipt".tr,
                          onTap: () {
                            final totalPaid = credit.amountPaid;
                            final remaining = credit.prixt - totalPaid;
                            _showPaymentTicket(
                              context: context,
                              name: credit.nom,
                              total: credit.prixt,
                              paid: totalPaid,
                              credit: remaining,
                              date: credit.datecridi,
                            );
                          },
                        ),
                      ],
                    )),

                    // Delete
                    DataCell(_actionBtn(
                      icon: Icons.delete_outline_rounded,
                      color: _danger,
                      tooltip: "Delete".tr,
                      onTap: () {
                        Get.defaultDialog(
                          title: "Confirm Deletion".tr,
                          middleText:
                          "Are you sure you want to delete this credit?"
                              .tr,
                          textCancel: "Cancel".tr,
                          textConfirm: "Delete".tr,
                          confirmTextColor: Colors.white,
                          onConfirm: () {
                            Get.back();
                            controller.deleteCredit(credit.id);
                          },
                        );
                      },
                    )),
                  ],
                );
              }).toList(),
            )),   // DataTable + Obx
          ),      // SizedBox
        );        // SingleChildScrollView
      },
    );            // LayoutBuilder
  }

  // ── HELPERS ─────────────────────────────────────────────────────────────────

  Widget _actionBtn({
    required IconData icon,
    required Color color,
    required String tooltip,
    required VoidCallback onTap,
  }) {
    return Tooltip(
      message: tooltip,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(7),
        child: Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: color.withOpacity(0.08),
            borderRadius: BorderRadius.circular(7),
          ),
          child: Icon(icon, size: 16, color: color),
        ),
      ),
    );
  }

  // ── PAYMENT TICKET DIALOG ───────────────────────────────────────────────────

  void _showPaymentTicket({
    required BuildContext context,
    required String name,
    required double total,
    required double paid,
    required double credit,
    required String date,
  }) {
    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          shape:
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: Container(
            width: 360,
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title row
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: _primaryLight,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(Icons.receipt_outlined,
                          color: _primary, size: 20),
                    ),
                    const SizedBox(width: 12),
                    Text("Payment Ticket".tr,
                        style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: _textPrimary)),
                  ],
                ),
                const SizedBox(height: 20),
                // Info rows
                _ticketRow(Icons.person_outline, "Name".tr, name),
                const SizedBox(height: 8),
                _ticketRow(
                    Icons.calendar_today_outlined, "Date".tr, date),
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 12),
                  child: Divider(color: _border),
                ),
                _ticketRow(Icons.payments_outlined, "Total".tr,
                    "${total.toStringAsFixed(2)} DA"),
                const SizedBox(height: 8),
                _ticketRow(Icons.check_circle_outline, "Paid".tr,
                    "${paid.toStringAsFixed(2)} DA",
                    valueColor: _success),
                const SizedBox(height: 8),
                _ticketRow(Icons.money_off_outlined, "Remaining".tr,
                    "${credit.toStringAsFixed(2)} DA",
                    valueColor: credit == 0 ? _success : _danger,
                    bold: true),
                const SizedBox(height: 24),
                // Actions
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: _border),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8)),
                      ),
                      child: Text("Close".tr,
                          style:
                          const TextStyle(color: _textSecondary)),
                    ),
                    const SizedBox(width: 10),
                    ElevatedButton.icon(
                      onPressed: () {
                        Navigator.pop(context);
                        _printTicket(
                            name, date, total, paid, credit);
                      },
                      icon: const Icon(Icons.print_outlined, size: 16),
                      label: Text("Print".tr),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _primary,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8)),
                        elevation: 0,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _ticketRow(IconData icon, String label, String value,
      {Color? valueColor, bool bold = false}) {
    return Row(
      children: [
        Icon(icon, size: 16, color: _textSecondary),
        const SizedBox(width: 8),
        Text("$label: ",
            style: const TextStyle(fontSize: 13, color: _textSecondary)),
        Expanded(
          child: Text(value,
              style: TextStyle(
                  fontSize: 13,
                  fontWeight:
                  bold ? FontWeight.w700 : FontWeight.w600,
                  color: valueColor ?? _textPrimary),
              textAlign: TextAlign.end),
        ),
      ],
    );
  }

  // ── PDF PRINT ───────────────────────────────────────────────────────────────

  void _printTicket(String name, String date, double total, double paid,
      double credit) async {
    final doc = pw.Document();

    final ByteData logoData = await rootBundle.load('image/logo.png');
    final Uint8List logoBytes = logoData.buffer.asUint8List();
    final logo = pw.MemoryImage(logoBytes);

    doc.addPage(
      pw.Page(
        pageFormat:
        PdfPageFormat(58 * PdfPageFormat.mm, double.infinity),
        margin: const pw.EdgeInsets.all(8),
        build: (pw.Context context) {
          return pw.Stack(
            children: [
              pw.Positioned.fill(
                child: pw.Opacity(
                  opacity: 0.2,
                  child: pw.Center(
                    child:
                    pw.Image(logo, fit: pw.BoxFit.contain),
                  ),
                ),
              ),
              pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                mainAxisSize: pw.MainAxisSize.min,
                children: [
                  pw.Center(
                    child: pw.Text("Payment Receipt",
                        style: pw.TextStyle(
                            fontSize: 14,
                            fontWeight: pw.FontWeight.bold)),
                  ),
                  pw.SizedBox(height: 8),
                  pw.Text("Name: $name",
                      style: pw.TextStyle(fontSize: 10)),
                  pw.Text("Date: $date",
                      style: pw.TextStyle(fontSize: 10)),
                  pw.Divider(),
                  pw.Text(
                      "Total: ${total.toStringAsFixed(2)} DA",
                      style: pw.TextStyle(fontSize: 10)),
                  pw.Text(
                      "Paid: ${paid.toStringAsFixed(2)} DA",
                      style: pw.TextStyle(fontSize: 10)),
                  pw.Text(
                    "Remaining: ${credit.toStringAsFixed(2)} DA",
                    style: pw.TextStyle(
                        fontSize: 10,
                        fontWeight: pw.FontWeight.bold),
                  ),
                  pw.SizedBox(height: 16),
                  pw.Divider(),
                  pw.Center(
                    child: pw.Text(
                      "Developed by Syncode - 067514168",
                      style: pw.TextStyle(
                          fontSize: 8,
                          color: PdfColors.grey600),
                    ),
                  ),
                ],
              ),
            ],
          );
        },
      ),
    );

    await Printing.layoutPdf(
      onLayout: (PdfPageFormat format) async => doc.save(),
    );
  }
}