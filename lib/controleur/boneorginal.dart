import 'dart:convert';
import 'dart:io';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:pdf/widgets.dart' as pw;
import 'package:pdf/pdf.dart';
import 'package:printing/printing.dart';
import 'package:quickcounts/Model/bonmodel.dart';
import 'package:shared_preferences/shared_preferences.dart';

class VenteController extends GetxController {
  var factures    = <String, List<VenteModel>>{}.obs;
  var bonTotals   = <String, double>{}.obs;
  var bonCredit   = <String, double>{}.obs;
  var bonVerssement = <String, double>{}.obs;

  var isLoading = false.obs;

  final String baseUrl = "http://localhost/jam3iya/";

  // ===============================
  // FETCH FACTURE
  // ===============================
  Future<void> fetchFacture(String phone) async {
    isLoading.value = true;

    final response = await http.get(
      Uri.parse("${baseUrl}get_facture_by_phone.php?telephone=$phone"),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);

      if (data['success']) {
        Map<String, List<VenteModel>> temp        = {};
        Map<String, double>           totals      = {};
        Map<String, double>           credits     = {};
        Map<String, double>           verssements = {};

        data['factures'].forEach((key, value) {
          List<VenteModel> items =
          (value as List).map((e) => VenteModel.fromJson(e)).toList();

          temp[key] = items;

          double total      = 0;
          double verssement = 0;

          for (var item in items) {
            total      += item.prixt * item.qt;
            verssement  = item.verssement;
          }

          totals[key]      = total;
          verssements[key] = verssement;
          credits[key]     = total - verssement;
        });

        factures.value      = temp;
        bonTotals.value     = totals;
        bonCredit.value     = credits;
        bonVerssement.value = verssements;
      }
    }

    isLoading.value = false;
  }

  // ===============================
  // DELETE ITEM
  // ===============================
  Future<void> deleteItem(int id, String numbon, String phone) async {
    await http.post(
      Uri.parse("${baseUrl}delete_item.php"),
      body: {"id": id.toString()},
    );

    await recalcBon(numbon);
    fetchFacture(phone);
  }

  // ===============================
  // DELETE ENTIRE BON
  // ===============================
  Future<void> deleteBon(String numbon, String phone) async {
    await http.post(
      Uri.parse("${baseUrl}delete_bon.php"),
      body: {"numbon": numbon},
    );

    fetchFacture(phone);
  }

  // ===============================
  // UPDATE ITEM
  // ===============================
  Future<void> updateItem(
      int id, int qt, double prixt, String numbon, String phone) async {
    await http.post(
      Uri.parse("${baseUrl}update_item.php"),
      body: {
        "id":    id.toString(),
        "qt":    qt.toString(),
        "prixt": prixt.toString(),
      },
    );

    await recalcBon(numbon);
    fetchFacture(phone);
  }

  // ===============================
  // RECALCULATE BON
  // ===============================
  Future<void> recalcBon(String numbon) async {
    await http.post(
      Uri.parse("${baseUrl}recalc_bon.php"),
      body: {"numbon": numbon},
    );
  }

  // ===============================
  // PRINT BON — full A4 format
  // ===============================
  Future<void> printBon(String numbon, client_phone, nom_client) async {
    final items = factures[numbon];
    if (items == null || items.isEmpty) return;

    final total      = bonTotals[numbon]      ?? 0;
    final verssement = bonVerssement[numbon]  ?? 0;
    final credit     = bonCredit[numbon]      ?? 0;

    // ── Load store settings from SharedPreferences ──────
    final prefs         = await SharedPreferences.getInstance();
    final storeName     = prefs.getString("boutique")   ?? "Nom du Magasin";
    final storePhone    = prefs.getString("telephone")  ?? "";
    final storeFacebook = prefs.getString("facebook")   ?? "";
    final storeAddress  = prefs.getString("adrasse")    ?? "";
    final storeNIF      = prefs.getString("NIF")        ?? "";
    final storeSIF      = prefs.getString("SIF")        ?? "";
    final storeRCN      = prefs.getString("RCN")        ?? "";
    final logoPath      = prefs.getString("logo")       ?? "";

    // ── Date / time ──────────────────────────────────────
    final now      = DateTime.now();
    final dateStr  = "${now.day}/${now.month}/${now.year}";
    final timeStr  =
        "${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}";

    // ── Logo ─────────────────────────────────────────────
    pw.ImageProvider? logoImage;
    if (logoPath.isNotEmpty) {
      try {
        final imageFile = File(logoPath);
        if (await imageFile.exists()) {
          final bytes = await imageFile.readAsBytes();
          logoImage = pw.MemoryImage(bytes);
        }
      } catch (e) {
        print("Erreur chargement logo: $e");
      }
    }

    // ── Build PDF ────────────────────────────────────────
    final pdf = pw.Document();

    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(40),
        build: (pw.Context context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [

              // ── HEADER ─────────────────────────────────
              pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  // Left: logo + store info
                  pw.Row(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      if (logoImage != null)
                        pw.Container(
                          width: 80, height: 80,
                          child: pw.Image(logoImage,
                              fit: pw.BoxFit.contain),
                        ),
                      pw.SizedBox(width: 15),
                      pw.Column(
                        crossAxisAlignment: pw.CrossAxisAlignment.start,
                        children: [
                          pw.Text(storeName,
                              style: pw.TextStyle(
                                  fontSize: 24,
                                  fontWeight: pw.FontWeight.bold,
                                  color: PdfColors.blue900)),
                          pw.SizedBox(height: 5),
                          if (storeAddress.isNotEmpty)
                            pw.Text(storeAddress,
                                style: pw.TextStyle(
                                    fontSize: 10,
                                    color: PdfColors.grey700)),
                          if (storePhone.isNotEmpty)
                            pw.Text('Tél: $storePhone',
                                style: pw.TextStyle(
                                    fontSize: 10,
                                    color: PdfColors.grey700)),
                          if (storeFacebook.isNotEmpty)
                            pw.Text(storeFacebook,
                                style: pw.TextStyle(
                                    fontSize: 9,
                                    color: PdfColors.grey700)),
                        ],
                      ),
                    ],
                  ),
                  // Right: FACTURE label + bon info
                  pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.end,
                    children: [
                      pw.Text('FACTURE',
                          style: pw.TextStyle(
                              fontSize: 28,
                              fontWeight: pw.FontWeight.bold,
                              color: PdfColors.blue900)),
                      pw.SizedBox(height: 5),
                      pw.Text('N° Bon: $numbon',
                          style: pw.TextStyle(
                              fontSize: 10, color: PdfColors.grey700)),
                      pw.Text('Date: $dateStr',
                          style: pw.TextStyle(
                              fontSize: 10, color: PdfColors.grey700)),
                      pw.Text('Heure: $timeStr',
                          style: pw.TextStyle(
                              fontSize: 10, color: PdfColors.grey700)),
                    ],
                  ),
                ],
              ),

              pw.SizedBox(height: 10),
              pw.Divider(thickness: 2, color: PdfColors.blue900),
              pw.SizedBox(height: 20),

              // ── COMPANY INFO ────────────────────────────
              pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      pw.Text("Informations de l'Entreprise",
                          style: pw.TextStyle(
                              fontSize: 12,
                              fontWeight: pw.FontWeight.bold,
                              color: PdfColors.blue900)),
                      pw.SizedBox(height: 5),
                      if (storeNIF.isNotEmpty)
                        pw.Text('NIF: $storeNIF',
                            style: pw.TextStyle(fontSize: 10)),
                      if (storeSIF.isNotEmpty)
                        pw.Text('NIS: $storeSIF',
                            style: pw.TextStyle(fontSize: 10)),
                      if (storeRCN.isNotEmpty)
                        pw.Text('RC: $storeRCN',
                            style: pw.TextStyle(fontSize: 10)),
                    ],
                  ),
                ],
              ),

              pw.SizedBox(height: 25),

              // ── PRODUCTS TABLE ──────────────────────────
              pw.Table(
                border: pw.TableBorder.all(
                    color: PdfColors.grey400, width: 0.5),
                columnWidths: {
                  0: const pw.FlexColumnWidth(4),
                  1: const pw.FlexColumnWidth(1),
                  2: const pw.FlexColumnWidth(2),
                  3: const pw.FlexColumnWidth(2),
                },
                children: [
                  // Header row
                  pw.TableRow(
                    decoration:
                    const pw.BoxDecoration(color: PdfColors.blue900),
                    children: [
                      _cell('Produit',   bold: true, light: true),
                      _cell('Qté',       bold: true, light: true, center: true),
                      _cell('Prix Unit.',bold: true, light: true, right: true),
                      _cell('Total',     bold: true, light: true, right: true),
                    ],
                  ),
                  // Data rows
                  ...items.asMap().entries.map((e) {
                    final idx       = e.key;
                    final item      = e.value;
                    final lineTotal = item.qt * item.prixt;
                    final isEven    = idx % 2 == 0;
                    return pw.TableRow(
                      decoration: pw.BoxDecoration(
                        color: isEven ? PdfColors.grey100 : PdfColors.white,
                      ),
                      children: [
                        _cell(item.nomProduit),
                        _cell(item.qt.toString(), center: true),
                        _cell('${item.prixt.toStringAsFixed(2)} DA',
                            right: true),
                        _cell('${lineTotal.toStringAsFixed(2)} DA',
                            bold: true, right: true),
                      ],
                    );
                  }),
                ],
              ),

              pw.SizedBox(height: 20),

              // ── TOTALS ──────────────────────────────────
              pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.end,
                children: [
                  pw.Container(
                    width: 250,
                    child: pw.Column(children: [
                      _totalRow('Sous-total:', '${total.toStringAsFixed(2)} DA'),
                      pw.SizedBox(height: 5),
                      if (verssement > 0) ...[
                        _totalRow(
                          'Payé:',
                          '${verssement.toStringAsFixed(2)} DA',
                          valueColor: PdfColors.green,
                        ),
                        pw.SizedBox(height: 5),
                      ],
                      pw.Divider(
                          thickness: 1.5, color: PdfColors.blue900),
                      pw.SizedBox(height: 5),
                      _totalRow(
                        'TOTAL:',
                        '${total.toStringAsFixed(2)} DA',
                        bold: true,
                        fontSize: 14,
                        color: PdfColors.blue900,
                      ),
                      if (credit > 0) ...[
                        pw.SizedBox(height: 5),
                        pw.Container(
                          padding: const pw.EdgeInsets.all(8),
                          decoration: pw.BoxDecoration(
                            color: PdfColors.red50,
                            border: pw.Border.all(
                                color: PdfColors.red, width: 1),
                            borderRadius:
                            const pw.BorderRadius.all(
                                pw.Radius.circular(4)),
                          ),
                          child: _totalRow(
                            'Reste à payer:',
                            '${credit.toStringAsFixed(2)} DA',
                            bold: true,
                            fontSize: 12,
                            color: PdfColors.red900,
                          ),
                        ),
                      ],
                    ]),
                  ),
                ],
              ),

              pw.Spacer(),

              // ── QR CODE ─────────────────────────────────
              pw.Center(
                child: pw.BarcodeWidget(
                  barcode: pw.Barcode.qrCode(),
                  data: numbon,
                  width: 100,
                  height: 100,
                ),
              ),

              pw.SizedBox(height: 15),

              // ── FOOTER ──────────────────────────────────
              pw.Center(
                child: pw.Text('Merci pour votre confiance!',
                    style: pw.TextStyle(
                        fontSize: 12,
                        fontWeight: pw.FontWeight.bold,
                        color: PdfColors.blue900)),
              ),
              pw.SizedBox(height: 5),
              pw.Center(
                child: pw.Text(
                    'Ceci est une facture générée automatiquement',
                    style: pw.TextStyle(
                        fontSize: 8, color: PdfColors.grey600)),
              ),
            ],
          );
        },
      ),
    );

    await Printing.layoutPdf(
      onLayout: (PdfPageFormat format) async => pdf.save(),
    );
  }

  // ── PDF helper widgets ─────────────────────────────────
  static pw.Widget _cell(
      String text, {
        bool bold   = false,
        bool light  = false,
        bool center = false,
        bool right  = false,
      }) {
    return pw.Padding(
      padding: const pw.EdgeInsets.all(8),
      child: pw.Text(
        text,
        style: pw.TextStyle(
          fontSize:    10,
          fontWeight:  bold ? pw.FontWeight.bold : pw.FontWeight.normal,
          color:       light ? PdfColors.white : PdfColors.black,
        ),
        textAlign: center
            ? pw.TextAlign.center
            : right
            ? pw.TextAlign.right
            : pw.TextAlign.left,
      ),
    );
  }

  static pw.Widget _totalRow(
      String label,
      String value, {
        bool          bold      = false,
        double        fontSize  = 11,
        PdfColor      color     = PdfColors.black,
        PdfColor?     valueColor,
      }) {
    return pw.Row(
      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
      children: [
        pw.Text(label,
            style: pw.TextStyle(
                fontSize:   fontSize,
                fontWeight: bold ? pw.FontWeight.bold : pw.FontWeight.normal,
                color:      color)),
        pw.Text(value,
            style: pw.TextStyle(
                fontSize:   fontSize,
                fontWeight: bold ? pw.FontWeight.bold : pw.FontWeight.normal,
                color:      valueColor ?? color)),
      ],
    );
  }
}