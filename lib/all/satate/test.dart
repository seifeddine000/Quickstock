import 'dart:typed_data';
import 'package:flutter/src/services/asset_manifest.dart' as flutter_asset;
import 'package:google_fonts/src/asset_manifest.dart' as google_fonts_asset;
import 'package:barcode_widget/barcode_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CodebareprinterSmall extends StatefulWidget {
  const CodebareprinterSmall(
      this.title,
      this.prix,
      this.nom,
      this.linght,
      this.nuber_of_page,
      this.exp,
      );

  final String nom;
  final String exp;
  final String title;
  final String prix;       // ← empty string = price hidden (set by caller)
  final int linght;
  final int nuber_of_page;

  @override
  State<CodebareprinterSmall> createState() => _CodebareprinterSmallState();
}

class _CodebareprinterSmallState extends State<CodebareprinterSmall> {
  var boutique;
  var logd;
  var fb;
  var telephone;

  getboutique() async {
    SharedPreferences boutiquee = await SharedPreferences.getInstance();
    boutique = boutiquee.getString("boutique");
    print("Boutique: $boutique");

    SharedPreferences logo = await SharedPreferences.getInstance();
    logd = logo.getString("logo");
    print("Logo: $logd");

    SharedPreferences fbb = await SharedPreferences.getInstance();
    fb = fbb.getString("facebook");
    print("Facebook: $fb");

    SharedPreferences mot = await SharedPreferences.getInstance();
    telephone = mot.getString("telephone");
    print("Telephone: $telephone");
  }

  @override
  void initState() {
    getboutique();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    print("PRIX VALUE: ${widget.prix}");
    print("NOM VALUE: ${widget.nom}");
    print("TITLE VALUE: ${widget.title}");

    return MaterialApp(
      home: Scaffold(
        body: PdfPreview(
          build: (format) => _generatePdf(
            format,
            widget.title,
            widget.prix,
            widget.nom,
            widget.linght,
            widget.nuber_of_page,
          ),
          canChangePageFormat: false,
        ),
      ),
    );
  }

  Future<Uint8List> _generatePdf(
      PdfPageFormat format,
      String title,
      String prix,
      String nom,
      int lin,
      int nuber_of_page,
      ) async {
    final pdf = pw.Document(version: PdfVersion.pdf_1_5, compress: true);

    print("PDF Generation - PRIX: $prix");
    print("PDF Generation - LIN: $lin");

    // ── NEW: price is visible only when prix is non-empty ─
    final bool priceVisible = prix.isNotEmpty;
    // ── END NEW ───────────────────────────────────────────

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.undefined.copyWith(
          marginBottom: 0,
          marginLeft: 0,
          marginRight: 0,
          marginTop: 0,
          width: 110,
          height: 60,
        ),
        margin: pw.EdgeInsets.all(0),
        maxPages: 1000,

        build: (pw.Context context) => [
          pw.Column(
            children: [
              for (var z = 1; z <= nuber_of_page; z++)
                pw.Container(
                  width: 110,
                  height: 60,
                  decoration: pw.BoxDecoration(
                    border: pw.Border.all(
                      color: PdfColors.black,
                      width: 2,
                    ),
                  ),
                  child: pw.Column(
                    children: [
                      // Top section - Shop name
                      pw.Container(
                        width: double.infinity,
                        padding: pw.EdgeInsets.symmetric(vertical: 2),
                        decoration: pw.BoxDecoration(
                          color: PdfColors.black,
                        ),
                        child: pw.Text(
                          boutique?.toString() ?? "BOUTIQUE",
                          style: pw.TextStyle(
                            fontSize: 8,
                            fontWeight: pw.FontWeight.bold,
                            color: PdfColors.white,
                          ),
                          textAlign: pw.TextAlign.center,
                        ),
                      ),

                      pw.SizedBox(height: 2),

                      // Product name
                      pw.Container(
                        padding: pw.EdgeInsets.symmetric(horizontal: 4),
                        child: pw.Text(
                          nom.isNotEmpty ? nom : "Product Name",
                          style: pw.TextStyle(
                            fontSize: 7.5,
                            fontWeight: pw.FontWeight.bold,
                          ),
                          textAlign: pw.TextAlign.center,
                          maxLines: 2,
                        ),
                      ),

                      // Barcode
                      pw.Container(
                        padding: pw.EdgeInsets.symmetric(horizontal: 10),
                        child: pw.BarcodeWidget(
                          barcode: Barcode.code128(),
                          data: title.isNotEmpty ? title : "0000000000",
                          width: 88,
                          height: 12,
                          drawText: true,
                          textStyle: pw.TextStyle(fontSize: 5),
                        ),
                      ),

                      // ── PRICE — shown only when priceVisible ──────
                      if (priceVisible)
                        pw.Column(
                          children: [
                            pw.Text(
                              "Prix: $prix DA",
                              style: pw.TextStyle(
                                fontSize: 12,
                                fontWeight: pw.FontWeight.bold,
                                color: PdfColors.black,
                              ),
                            ),
                          ],
                        ),
                      // ── END CHANGE ────────────────────────────────

                      pw.Spacer(),

                      // Bottom section
                      pw.Container(
                        width: double.infinity,
                        padding: pw.EdgeInsets.symmetric(
                            horizontal: 4, vertical: 1.5),
                        decoration: pw.BoxDecoration(
                          border: pw.Border(
                            top: pw.BorderSide(
                                color: PdfColors.black, width: 1),
                          ),
                        ),
                        child: pw.Row(
                          mainAxisAlignment:
                          pw.MainAxisAlignment.spaceBetween,
                          children: [
                            pw.Container(
                              height: 10,
                              width: 10,
                              child: pw.BarcodeWidget(
                                barcode: pw.Barcode.qrCode(),
                                data: 'BEGIN:VCARD\n'
                                    'VERSION:3.0\n'
                                    'N:${boutique?.toString() ?? "Shop"}\n'
                                    'TEL;TYPE=CELL:+213 ${telephone?.toString() ?? ""}\n'
                                    'URL:${fb?.toString() ?? ""}\n'
                                    'END:VCARD',
                              ),
                            ),
                            pw.Expanded(
                              child: pw.Text(
                                widget.exp.isNotEmpty ? widget.exp : "",
                                style: pw.TextStyle(fontSize: 5),
                                textAlign: pw.TextAlign.center,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ],
      ),
    );

    return pdf.save();
  }
}