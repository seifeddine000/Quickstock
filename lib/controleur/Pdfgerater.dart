import 'dart:io';
import 'dart:typed_data';

import 'package:barcode/barcode.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:quickcounts/controleur/Vente.dart';
import 'package:quickcounts/controleur/dashbord.dart';
class generatpdf extends GetxController{
  var stock_total;
  var NIF;
  var SIF;
  var adrasse;
  var RCN;
  var langage2;
  final DashController controller = Get.put(DashController());

  Future<Uint8List> _generatePdf(PdfPageFormat format, String title, double prix, String nom, List fiche, var date, vers, crid, name, prenom, num, fb, telephone, log, use, numbon) async {
    final pdf = pw.Document(version: PdfVersion.pdf_1_5, compress: true);

    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.undefined.copyWith(
            marginBottom: 0,
            marginLeft: 0,
            marginRight: 0,
            width: 210,
            marginTop: 0),
        margin: const pw.EdgeInsets.all(0),
        build: (pw.Context context) {
          var customIcon = Icons.facebook;
          return pw.Column(
            children: [
              pw.Container(
                height: 60,
                child: pw.ClipRRect(
                  child: pw.Image(pw.MemoryImage(
                    File('$log').readAsBytesSync(),
                  )),
                  verticalRadius: 20,
                  horizontalRadius: 20,
                ),
              ),
              pw.Text("---$title---", style: const pw.TextStyle(fontSize: 13)),
              pw.Row(children: [
                pw.Container(
                  height: 40,
                  width: 40,
                  child: pw.BarcodeWidget(
                    color: PdfColor.fromHex("#000000"),
                    barcode: pw.Barcode.qrCode(),
                    data: 'BEGIN:VCARD\n'
                        'VERSION:3.0\n'
                        ''
                        'TEL;TYPE=CELL:+213 $telephone\n'
                        'URL:$fb\n'
                        'END:VCARD',
                  ),
                ),
                pw.Column(
                  children: [
                    pw.Row(children: [
                      pw.Text("  telephone:  "),
                      pw.Text("$telephone")
                    ]),
                    pw.Row(children: [pw.Text(" boutique:  "), pw.Text(title)]),
                    pw.Row(children: [pw.Text(" Vendeur:  "), pw.Text("$use")])
                  ],
                )
              ]),
              pw.SizedBox(height: 5),
              pw.Text("--votre achats--",
                  style: const pw.TextStyle(fontSize: 11)),
              pw.SizedBox(height: 5),
              pw.Center(
                  child: pw.Row(children: [
                    pw.Expanded(
                        child: pw.Center(
                            child: pw.Text(" Le Nom Produit:",
                                style: const pw.TextStyle(fontSize: 11))),
                        flex: 4),
                    pw.Expanded(
                        child: pw.Center(
                            child: pw.Text("Prix: ",
                                style: const pw.TextStyle(fontSize: 11))),
                        flex: 1),
                    pw.Expanded(
                      flex: 1,
                      child: pw.Center(
                          child: pw.Text("QT: ",
                              style: const pw.TextStyle(fontSize: 11))),
                    ),
                    pw.Expanded(
                      flex: 1,
                      child: pw.Center(
                        child: pw.Text("Total: ",
                            style: const pw.TextStyle(fontSize: 11)),
                      ),
                    )
                  ])),
              pw.Divider(),
              pw.Center(
                  child: pw.Container(
                      margin: const pw.EdgeInsets.all(0),

                      // Change as per your requirement

                      child: pw.Center(
                          child: pw.ListView.builder(
                              itemCount: fiche.length,
                              itemBuilder: (context, i) {
                                var r = 1;
                                return pw.Container(
                                    child: pw.Row(children: [
                                      pw.Expanded(
                                          child: pw.Center(
                                              child: pw.Text(
                                                  "${(fiche[i]['nomproduit'])}",
                                                  style: const pw.TextStyle(
                                                      fontSize: 9))),
                                          flex: 4),
                                      pw.Expanded(
                                          child: pw.Center(
                                              child: pw.Text(
                                                  "${fiche[i]['prixt']} ",
                                                  style: const pw.TextStyle(
                                                      fontSize: 9))),
                                          flex: 1),
                                      pw.Expanded(
                                          child: pw.Center(
                                              child: pw.Text("${fiche[i]['qt']} ",
                                                  style: const pw.TextStyle(
                                                      fontSize: 9))),
                                          flex: 1),
                                      pw.Expanded(
                                          child: pw.Center(
                                              child: pw.Text(
                                                  "${int.parse((fiche[i]['prixt'])) * int.parse(fiche[i]['qt'])} ",
                                                  style: const pw.TextStyle(
                                                      fontSize: 9))),
                                          flex: 1)
                                    ]));
                              })))),
              pw.SizedBox(height: 5),
              pw.Divider(),
              pw.Text("**total:$prix DA**",
                  style: const pw.TextStyle(fontSize: 12)),
              pw.SizedBox(height: 1),
              pw.Text("**Crédit:$crid DA**",
                  style: const pw.TextStyle(fontSize: 12)),
              pw.SizedBox(height: 1),
              pw.Text("**verrsement:$vers DA**",
                  style: const pw.TextStyle(fontSize: 12)),
              pw.SizedBox(height: 1),
              pw.Text(
                  "date:${DateTime.now().year}-${DateTime.now().month}-${DateTime.now().day}( ${DateTime.now().hour}:${DateTime.now().minute})"),
              pw.Text("----------------------",
                  style: const pw.TextStyle(fontSize: 20)),
              pw.SizedBox(height: 1),
              pw.SizedBox(height: 5),
              pw.Row(children: [
                pw.SizedBox(width: 1),
                pw.Column(children: [
                  pw.Text('Echange et retour valable 24h avec facture',
                      style: const pw.TextStyle(fontSize: 10)),
                  pw.Text("Client : $name ",
                      style: const pw.TextStyle(fontSize: 11)),
                  pw.SizedBox(width: 10),
                  pw.SizedBox(height: 8),
                  pw.Container(
                      padding: const pw.EdgeInsets.only(left: 10),
                      child: pw.BarcodeWidget(
                        padding: const pw.EdgeInsets.all(0),
                        barcode: Barcode.code128(),
                        data: "${numbon}",
                        width: 90,
                        height: 35,
                      )),
                  pw.Container(
                    padding: const pw.EdgeInsets.only(left: 10),
                    child: pw.Text(" SDB_INFO ",
                        style: const pw.TextStyle(fontSize: 13)),
                  )
                ])
              ]),
              pw.SizedBox(height: 5),
              pw.Text("----------------------",
                  style: const pw.TextStyle(fontSize: 20)),
            ],
          );
        },
      ),
    );

    return pdf.save();
  }

  Future<Uint8List> _generatePdf1(
      PdfPageFormat format,
      String title,
      double prix,
      String nom,
      List fiche,
      var date,
      vers,
      crid,
      name,
      prenom,
      num,
      fb,
      telephone,
      log,
      use,
      numbon) async {
    final pdf = pw.Document(version: PdfVersion.pdf_1_5, compress: true);

    pdf.addPage(
      pw.Page(
        theme: pw.ThemeData.withFont(),
        pageFormat: PdfPageFormat.undefined.copyWith(
            marginBottom: 0,
            marginLeft: 0,
            marginRight: 0,
            width: 210,
            marginTop: 0),
        margin: const pw.EdgeInsets.all(0),
        build: (pw.Context context) {
          var customIcon = Icons.facebook;
          return pw.Column(
            children: [
              pw.Container(
                height: 60,
                child: pw.ClipRRect(
                  child: pw.Image(pw.MemoryImage(
                    File('$log').readAsBytesSync(),
                  )),
                  verticalRadius: 20,
                  horizontalRadius: 20,
                ),
              ),
              pw.Text("---$title---", style: const pw.TextStyle(fontSize: 13)),
              pw.Row(children: [
                pw.Container(
                  height: 40,
                  width: 40,
                  child: pw.BarcodeWidget(
                    color: PdfColor.fromHex("#000000"),
                    barcode: pw.Barcode.qrCode(),
                    data: 'BEGIN:VCARD\n'
                        'VERSION:3.0\n'
                        ''
                        'TEL;TYPE=CELL:+213 $telephone\n'
                        'URL:$fb\n'
                        'END:VCARD',
                  ),
                ),
                pw.Column(
                  children: [
                    pw.Row(children: [
                      pw.Text("  telephone:  "),
                      pw.Text("$telephone")
                    ]),
                    pw.Row(children: [pw.Text(" boutique:  "), pw.Text(title)]),
                    pw.Row(children: [pw.Text(" Vendeur:  "), pw.Text("$use")])
                  ],
                )
              ]),
              pw.SizedBox(height: 5),
              pw.Text("--votre achats--",
                  style: const pw.TextStyle(fontSize: 13)),
              pw.SizedBox(height: 5),
              pw.Center(
                  child: pw.Row(children: [
                    pw.Expanded(
                        child: pw.Center(
                            child: pw.Text("Produit:",
                                style: const pw.TextStyle(fontSize: 11))),
                        flex: 2),
                    pw.Expanded(
                        child: pw.Center(
                            child: pw.Text("T:",
                                style: const pw.TextStyle(fontSize: 11))),
                        flex: 2),
                    pw.Expanded(
                        child: pw.Center(
                            child: pw.Text("PU: ",
                                style: const pw.TextStyle(fontSize: 11))),
                        flex: 2),
                    pw.Expanded(
                      flex: 1,
                      child: pw.Center(
                          child: pw.Text("QT: ",
                              style: const pw.TextStyle(fontSize: 11))),
                    ),
                    pw.Expanded(
                      flex: 2,
                      child: pw.Center(
                          child: pw.Text("To: ",
                              style: const pw.TextStyle(fontSize: 11))),
                    )
                  ])),
              pw.Divider(),
              pw.Center(
                  child: pw.Container(
                      margin: const pw.EdgeInsets.all(0),

                      // Change as per your requirement

                      child: pw.Center(
                          child: pw.ListView.builder(
                              itemCount: fiche.length,
                              itemBuilder: (context, i) {
                                var r = 1;
                                return pw.Container(
                                    child: pw.Row(children: [
                                      pw.Expanded(
                                          child: pw.Center(
                                              child: pw.Text(
                                                  "${(fiche[i]['nomproduit'])}",
                                                  style: const pw.TextStyle(
                                                      fontSize: 9))),
                                          flex: 2),
                                      pw.Expanded(
                                          child: pw.Center(
                                              child: pw.Text(
                                                  "${(fiche[i]['taille'])}",
                                                  style: const pw.TextStyle(
                                                      fontSize: 9))),
                                          flex: 2),
                                      pw.Expanded(
                                          child: pw.Center(
                                              child: pw.Text(
                                                  "${fiche[i]['prixt']} ",
                                                  style: const pw.TextStyle(
                                                      fontSize: 9))),
                                          flex: 2),
                                      pw.Expanded(
                                          child: pw.Center(
                                            child: pw.Text("${fiche[i]['qt']} ",
                                                style: const pw.TextStyle(
                                                    fontSize: 9)),
                                          ),
                                          flex: 1),
                                      pw.Expanded(
                                          child: pw.Center(
                                              child: pw.Text(
                                                  "${int.parse((fiche[i]['prixt'])) * int.parse(fiche[i]['qt'])} ",
                                                  style: const pw.TextStyle(
                                                      fontSize: 9))),
                                          flex: 2)
                                    ]));
                              })))),
              pw.SizedBox(height: 5),
              pw.Divider(),
              pw.Text("**total:$prix DA**",
                  style: const pw.TextStyle(fontSize: 12)),
              pw.SizedBox(height: 1),
              pw.Text("**crédit:$crid DA**",
                  style: const pw.TextStyle(fontSize: 12)),
              pw.SizedBox(height: 1),
              pw.Text("**verrsement:$vers DA**",
                  style: const pw.TextStyle(fontSize: 12)),
              pw.SizedBox(height: 1),
              pw.Text(
                  "date:${DateTime.now().year}-${DateTime.now().month}-${DateTime.now().day}( ${DateTime.now().hour}:${DateTime.now().minute})"),
              pw.Text("----------------------",
                  style: const pw.TextStyle(fontSize: 20)),
              pw.SizedBox(height: 1),
              pw.Row(children: [
                pw.SizedBox(width: 1),
                pw.Column(children: [
                  pw.Text('Echange et retour valable 24h avec facture',
                      style: const pw.TextStyle(fontSize: 10)),
                  pw.Text("Client : ${name} ",
                      style: const pw.TextStyle(fontSize: 11)),
                  pw.SizedBox(width: 10),
                  pw.SizedBox(height: 8),
                  pw.Container(
                      padding: const pw.EdgeInsets.only(left: 10),
                      child: pw.BarcodeWidget(
                        padding: const pw.EdgeInsets.all(0),
                        barcode: Barcode.code128(),
                        data: "${numbon}",
                        width: 90,
                        height: 35,
                      )),
                  pw.Container(
                    padding: const pw.EdgeInsets.only(left: 10),
                    child: pw.Text(" SDB_INFO ",
                        style: const pw.TextStyle(fontSize: 13)),
                  )
                ])
              ]),
              pw.SizedBox(height: 5),
              pw.Text("----------------------",
                  style: const pw.TextStyle(fontSize: 20)),
            ],
          );
        },
      ),
    );

    return pdf.save();
  }

  Future<Uint8List> _generatePdf2(
      PdfPageFormat format,
      String title,
      double prix,
      String nom,
      List fiche,
      var date,
      vers,
      crid,
      name,
      prenom,
      num,
      fb,
      telephone,
      log,
      use,
      numbon,
      NIF2,
      NIS2,
      RCN2,
      adrasse2) async {
    final pdf = pw.Document(version: PdfVersion.pdf_1_5, compress: true);

    pdf.addPage(pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: pw.EdgeInsets.all(30),
        maxPages: 100,
        build: (pw.Context context) => <pw.Widget>[
          pw.Container(
            child: pw.Column(children: [
              pw.Row(children: [
                pw.Container(
                    alignment: pw.Alignment.centerLeft,
                    width: 120,
                    child: pw.Column(children: [
                      pw.Container(
                        child: pw.ClipRRect(
                          child: pw.Image(pw.MemoryImage(
                            File('$log').readAsBytesSync(),
                          )),
                          verticalRadius: 10,
                          horizontalRadius: 10,
                        ),
                      ),
                      pw.Divider(),
                      pw.Text("$title", style: pw.TextStyle(fontSize: 15)),
                    ])),
              ]),
              pw.Row(children: [
                pw.Container(
                    width: 120,
                    child: pw.Column(children: [
                      pw.Row(children: [
                        pw.Text("Nom de l'entreprise :  ",
                            textAlign: pw.TextAlign.left),
                        pw.Text("$title",
                            textAlign: pw.TextAlign.right,
                            style: pw.TextStyle(fontSize: 14))
                      ]),
                      pw.Row(children: [
                        pw.Text("Numéro de téléphone:  ",
                            style: pw.TextStyle(),
                            textAlign: pw.TextAlign.left),
                        pw.Text("$telephone",
                            textAlign: pw.TextAlign.right,
                            style: pw.TextStyle(fontSize: 14))
                      ]),
                      pw.Container(
                        child: pw.Row(children: [
                          pw.Text("Adresse:  ",
                              textAlign: pw.TextAlign.left),
                          pw.Text("$adrasse",
                              textAlign: pw.TextAlign.right,
                              style: pw.TextStyle(fontSize: 14))
                        ]),
                      ),
                      pw.Row(children: [
                        pw.Text("Vendeur:  ",
                            textAlign: pw.TextAlign.right),
                        pw.Text("$use",
                            textAlign: pw.TextAlign.right,
                            style: pw.TextStyle(fontSize: 14))
                      ]),
                      pw.Row(children: [
                        pw.Text("Date de facture:  ",
                            textAlign: pw.TextAlign.right),
                        pw.Text(
                            "${DateTime.now().year}/${DateTime.now().month}/${DateTime.now().day}",
                            textAlign: pw.TextAlign.right,
                            style: pw.TextStyle(fontSize: 14))
                      ]),
                      pw.Row(children: [
                        pw.Text("NIF:  ", textAlign: pw.TextAlign.right),
                        pw.Text("${NIF}",
                            textAlign: pw.TextAlign.right,
                            style: pw.TextStyle(fontSize: 14))
                      ]),
                      pw.Row(children: [
                        pw.Text("NIS:  ", textAlign: pw.TextAlign.right),
                        pw.Text("${SIF}",
                            textAlign: pw.TextAlign.right,
                            style: pw.TextStyle(fontSize: 14))
                      ]),
                      pw.Row(children: [
                        pw.Text("RCN:  ", textAlign: pw.TextAlign.right),
                        pw.Text("${RCN}",
                            textAlign: pw.TextAlign.right,
                            style: pw.TextStyle(fontSize: 14))
                      ]),
                      pw.SizedBox(width: 20),
                    ])),
                pw.SizedBox(width: 180),
                pw.Container(
                    width: 120,
                    child: pw.Column(children: [
                      pw.Row(children: [
                        pw.Text("Nom de l'entreprise :  ",
                            textAlign: pw.TextAlign.left),
                        pw.Text("$title",
                            textAlign: pw.TextAlign.right,
                            style: pw.TextStyle(fontSize: 14))
                      ]),
                      pw.Row(children: [
                        pw.Text("Numéro de téléphone:  ",
                            style: pw.TextStyle(),
                            textAlign: pw.TextAlign.left),
                        pw.Text("$telephone",
                            textAlign: pw.TextAlign.right,
                            style: pw.TextStyle(fontSize: 14))
                      ]),
                      pw.Container(
                        child: pw.Row(children: [
                          pw.Text("Adresse:  ",
                              textAlign: pw.TextAlign.left),
                          pw.Text("$adrasse2",
                              textAlign: pw.TextAlign.right,
                              style: pw.TextStyle(fontSize: 14))
                        ]),
                      ),
                      pw.Row(children: [
                        pw.Text("NIF de client:",
                            textAlign: pw.TextAlign.right),
                        pw.Text("${NIF2}",
                            textAlign: pw.TextAlign.right,
                            style: pw.TextStyle(fontSize: 14))
                      ]),
                      pw.Row(children: [
                        pw.Text("NIS de client: ",
                            textAlign: pw.TextAlign.right),
                        pw.Text("${NIS2}",
                            textAlign: pw.TextAlign.right,
                            style: pw.TextStyle(fontSize: 14))
                      ]),
                      pw.Row(children: [
                        pw.Text("RCN de client:  ",
                            textAlign: pw.TextAlign.right),
                        pw.Text("${RCN2}",
                            textAlign: pw.TextAlign.right,
                            style: pw.TextStyle(fontSize: 14))
                      ]),
                      pw.SizedBox(width: 20),
                    ])),
              ]),
              pw.SizedBox(height: 5),
              pw.Container(
                width: 700,
                decoration: pw.BoxDecoration(
                    color: PdfColor.fromHex("#EDD7D3"),
                    borderRadius:
                    pw.BorderRadius.all(pw.Radius.circular(8))),
                child: pw.Text("Facture",
                    style: pw.TextStyle(fontSize: 19),
                    textAlign: pw.TextAlign.center),
              ),
              pw.SizedBox(height: 5),
              pw.Center(
                  child: pw.Row(children: [
                    pw.Expanded(
                        child: pw.Container(
                            decoration: pw.BoxDecoration(
                                border:
                                pw.Border.all(color: PdfColor.fromInt(0))),
                            child: pw.Center(
                                child: pw.Text("Produit:",
                                    style: pw.TextStyle(fontSize: 14)))),
                        flex: 2),
                    pw.Expanded(
                        child: pw.Container(
                            decoration: pw.BoxDecoration(
                                border:
                                pw.Border.all(color: PdfColor.fromInt(0))),
                            child: pw.Center(
                                child: pw.Text("Prix unitaire:",
                                    style: pw.TextStyle(fontSize: 14)))),
                        flex: 2),
                    pw.Expanded(
                        child: pw.Container(
                          decoration: pw.BoxDecoration(
                              border:
                              pw.Border.all(color: PdfColor.fromInt(0))),
                          child: pw.Center(
                              child: pw.Text("Quantite: ",
                                  style: pw.TextStyle(fontSize: 14))),
                        ),
                        flex: 2),
                    pw.Expanded(
                        child: pw.Container(
                          decoration: pw.BoxDecoration(
                              border:
                              pw.Border.all(color: PdfColor.fromInt(0))),
                          child: pw.Center(
                              child: pw.Text("Total: ",
                                  style: pw.TextStyle(fontSize: 14))),
                        ),
                        flex: 2),
                  ])),
              pw.SizedBox(height: 2),
              for (var nb = 0; nb <= fiche.length - 1; nb++)
                pw.Column(children: [
                  pw.Center(
                      child: pw.Container(
                          margin: pw.EdgeInsets.all(0),

                          // Change as per your requirement

                          child: pw.Center(
                              child: pw.Container(
                                  child: pw.Column(children: [
                                    pw.Row(children: [
                                      pw.Expanded(
                                          child: pw.Center(
                                              child: pw.Text(
                                                  "${(fiche[nb]['nomproduit'])}",
                                                  style:
                                                  pw.TextStyle(fontSize: 12))),
                                          flex: 2),
                                      pw.Expanded(
                                          child: pw.Center(
                                              child: pw.Text(
                                                  "${fiche[nb]['prixt']} ",
                                                  style:
                                                  pw.TextStyle(fontSize: 12))),
                                          flex: 2),
                                      pw.Expanded(
                                          child: pw.Center(
                                            child: pw.Text("${fiche[nb]['qt']} ",
                                                style: pw.TextStyle(fontSize: 12)),
                                          ),
                                          flex: 2),
                                      pw.Expanded(
                                          child: pw.Center(
                                              child: pw.Text(
                                                  "${int.parse((fiche[nb]['prixt'])) * int.parse(fiche[nb]['qt'])} ",
                                                  style:
                                                  pw.TextStyle(fontSize: 12))),
                                          flex: 2)
                                    ]),
                                    pw.Divider(height: 1),
                                  ]))))),
                ]),
              pw.SizedBox(height: 20),
              pw.Row(children: [
                pw.Container(
                    width: 170,
                    decoration: pw.BoxDecoration(
                      border: pw.Border.all(color: PdfColor.fromInt(0)),
                    ),
                    alignment: pw.Alignment.centerLeft,
                    child: pw.Column(children: [
                      pw.Row(children: [
                        pw.Text("TOTAL NET:$prix DA",
                            style: pw.TextStyle(fontSize: 15),
                            textAlign: pw.TextAlign.left),
                      ]),
                      pw.Row(children: [
                        pw.Text("TVA:",
                            style: pw.TextStyle(fontSize: 15),
                            textAlign: pw.TextAlign.left),
                      ]),
                      pw.Row(children: [
                        pw.Text("Total:$prix DA",
                            style: pw.TextStyle(fontSize: 15),
                            textAlign: pw.TextAlign.left),
                      ]),
                      pw.Row(children: [
                        pw.Text("Crédit:$crid DA",
                            style: pw.TextStyle(fontSize: 15),
                            textAlign: pw.TextAlign.left),
                      ]),
                      pw.Row(children: [
                        pw.Text("Verrsement:$vers DA",
                            style: pw.TextStyle(fontSize: 15),
                            textAlign: pw.TextAlign.left),
                      ])
                    ])),
                pw.SizedBox(width: 20),
                pw.Container(
                    padding: pw.EdgeInsets.only(left: 10),
                    child: pw.Column(children: [
                      pw.Text("FACTURE ",
                          style: pw.TextStyle(fontSize: 15),
                          textAlign: pw.TextAlign.left),
                      pw.BarcodeWidget(
                        padding: pw.EdgeInsets.all(0),
                        barcode: Barcode.code128(),
                        data: "${numbon}",
                        width: 90,
                        height: 35,
                      )
                    ])),
                pw.SizedBox(width: 20),
                pw.Container(
                  height: 40,
                  width: 40,
                  child: pw.BarcodeWidget(
                    color: PdfColor.fromHex("#000000"),
                    barcode: pw.Barcode.qrCode(),
                    data: 'BEGIN:VCARD\n'
                        'VERSION:3.0\n'
                        ''
                        'TEL;TYPE=CELL:+213 $telephone\n'
                        'URL:$fb\n'
                        'END:VCARD',
                  ),
                ),
                pw.SizedBox(width: 20),
                pw.Container(
                    width: 170,
                    decoration: pw.BoxDecoration(
                      border: pw.Border.all(color: PdfColor.fromInt(0)),
                    ),
                    alignment: pw.Alignment.centerLeft,
                    child: pw.Column(children: [
                      pw.Text('Condition',
                          style: pw.TextStyle(fontSize: 20)),
                      pw.Text(' Echange et retour valable 24h avec facture',
                          style: pw.TextStyle(fontSize: 13)),
                    ])),
              ]),
            ]),
          )
        ]));

    return pdf.save();
  }

  Future<Uint8List> _generatePdf3(
      PdfPageFormat format,
      String title,
      double prix,
      String nom,
      List fiche,
      var date,
      vers,
      crid,
      name,
      prenom,
      num,
      fb,
      telephone,
      log,
      use,
      numbon,
      NIF2,
      NIS2,
      RCN2,
      adrasse2) async {
    final pdf = pw.Document(version: PdfVersion.pdf_1_5, compress: true);

    pdf.addPage(pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: pw.EdgeInsets.all(30),
        maxPages: 100,
        build: (pw.Context context) => <pw.Widget>[
          pw.Container(
            child: pw.Column(children: [
              pw.Row(children: [
                pw.Container(
                    alignment: pw.Alignment.centerLeft,
                    width: 120,
                    child: pw.Column(children: [
                      pw.Container(
                        child: pw.ClipRRect(
                          child: pw.Image(pw.MemoryImage(
                            File('$log').readAsBytesSync(),
                          )),
                          verticalRadius: 10,
                          horizontalRadius: 10,
                        ),
                      ),
                      pw.Divider(),
                      pw.Text("$title", style: pw.TextStyle(fontSize: 15)),
                    ])),
              ]),
              pw.Row(children: [
                pw.Container(
                    width: 120,
                    child: pw.Column(children: [
                      pw.Row(children: [
                        pw.Text("Nom de l'entreprise :  ",
                            textAlign: pw.TextAlign.left),
                        pw.Text("$title",
                            textAlign: pw.TextAlign.right,
                            style: pw.TextStyle(fontSize: 14))
                      ]),
                      pw.Row(children: [
                        pw.Text("Numéro de téléphone:  ",
                            style: pw.TextStyle(),
                            textAlign: pw.TextAlign.left),
                        pw.Text("$telephone",
                            textAlign: pw.TextAlign.right,
                            style: pw.TextStyle(fontSize: 14))
                      ]),
                      pw.Container(
                        child: pw.Row(children: [
                          pw.Text("Adresse:  ",
                              textAlign: pw.TextAlign.left),
                          pw.Text("$adrasse",
                              textAlign: pw.TextAlign.right,
                              style: pw.TextStyle(fontSize: 14))
                        ]),
                      ),
                      pw.Row(children: [
                        pw.Text("Vendeur:  ",
                            textAlign: pw.TextAlign.right),
                        pw.Text("$use",
                            textAlign: pw.TextAlign.right,
                            style: pw.TextStyle(fontSize: 14))
                      ]),
                      pw.Row(children: [
                        pw.Text("Date de facture:  ",
                            textAlign: pw.TextAlign.right),
                        pw.Text(
                            "${DateTime.now().year}/${DateTime.now().month}/${DateTime.now().day}",
                            textAlign: pw.TextAlign.right,
                            style: pw.TextStyle(fontSize: 14))
                      ]),
                      pw.Row(children: [
                        pw.Text("NIF:  ", textAlign: pw.TextAlign.right),
                        pw.Text("${NIF}",
                            textAlign: pw.TextAlign.right,
                            style: pw.TextStyle(fontSize: 14))
                      ]),
                      pw.Row(children: [
                        pw.Text("NIS:  ", textAlign: pw.TextAlign.right),
                        pw.Text("${SIF}",
                            textAlign: pw.TextAlign.right,
                            style: pw.TextStyle(fontSize: 14))
                      ]),
                      pw.Row(children: [
                        pw.Text("RCN:  ", textAlign: pw.TextAlign.right),
                        pw.Text("${RCN}",
                            textAlign: pw.TextAlign.right,
                            style: pw.TextStyle(fontSize: 14))
                      ]),
                      pw.SizedBox(width: 20),
                    ])),
                pw.SizedBox(width: 180),
                pw.Container(
                    width: 120,
                    child: pw.Column(children: [
                      pw.Row(children: [
                        pw.Text("Nom de l'entreprise :  ",
                            textAlign: pw.TextAlign.left),
                        pw.Text("$title",
                            textAlign: pw.TextAlign.right,
                            style: pw.TextStyle(fontSize: 14))
                      ]),
                      pw.Row(children: [
                        pw.Text("Numéro de téléphone:  ",
                            style: pw.TextStyle(),
                            textAlign: pw.TextAlign.left),
                        pw.Text("$telephone",
                            textAlign: pw.TextAlign.right,
                            style: pw.TextStyle(fontSize: 14))
                      ]),
                      pw.Container(
                        child: pw.Row(children: [
                          pw.Text("Adresse:  ",
                              textAlign: pw.TextAlign.left),
                          pw.Text("$adrasse2",
                              textAlign: pw.TextAlign.right,
                              style: pw.TextStyle(fontSize: 14))
                        ]),
                      ),
                      pw.Row(children: [
                        pw.Text("NIF de client:",
                            textAlign: pw.TextAlign.right),
                        pw.Text("${NIF2}",
                            textAlign: pw.TextAlign.right,
                            style: pw.TextStyle(fontSize: 14))
                      ]),
                      pw.Row(children: [
                        pw.Text("NIS de client: ",
                            textAlign: pw.TextAlign.right),
                        pw.Text("${NIS2}",
                            textAlign: pw.TextAlign.right,
                            style: pw.TextStyle(fontSize: 14))
                      ]),
                      pw.Row(children: [
                        pw.Text("RCN de client:  ",
                            textAlign: pw.TextAlign.right),
                        pw.Text("${RCN2}",
                            textAlign: pw.TextAlign.right,
                            style: pw.TextStyle(fontSize: 14))
                      ]),
                      pw.SizedBox(width: 20),
                    ])),
              ]),
              pw.SizedBox(height: 5),
              pw.Container(
                width: 700,
                decoration: pw.BoxDecoration(
                    color: PdfColor.fromHex("#EDD7D3"),
                    borderRadius:
                    pw.BorderRadius.all(pw.Radius.circular(8))),
                child: pw.Text("Facture",
                    style: pw.TextStyle(fontSize: 19),
                    textAlign: pw.TextAlign.center),
              ),
              pw.SizedBox(height: 5),
              pw.Center(
                  child: pw.Row(children: [
                    pw.Expanded(
                        child: pw.Container(
                            decoration: pw.BoxDecoration(
                                border:
                                pw.Border.all(color: PdfColor.fromInt(0))),
                            child: pw.Center(
                                child: pw.Text("Produit:",
                                    style: pw.TextStyle(fontSize: 14)))),
                        flex: 2),
                    pw.Expanded(
                        child: pw.Container(
                            decoration: pw.BoxDecoration(
                                border:
                                pw.Border.all(color: PdfColor.fromInt(0))),
                            child: pw.Center(
                                child: pw.Text("Taille:",
                                    style: pw.TextStyle(fontSize: 14)))),
                        flex: 2),
                    pw.Expanded(
                        child: pw.Container(
                            decoration: pw.BoxDecoration(
                                border:
                                pw.Border.all(color: PdfColor.fromInt(0))),
                            child: pw.Center(
                                child: pw.Text("Prix unitaire:",
                                    style: pw.TextStyle(fontSize: 14)))),
                        flex: 2),
                    pw.Expanded(
                        child: pw.Container(
                          decoration: pw.BoxDecoration(
                              border:
                              pw.Border.all(color: PdfColor.fromInt(0))),
                          child: pw.Center(
                              child: pw.Text("Quantite: ",
                                  style: pw.TextStyle(fontSize: 14))),
                        ),
                        flex: 2),
                    pw.Expanded(
                        child: pw.Container(
                          decoration: pw.BoxDecoration(
                              border:
                              pw.Border.all(color: PdfColor.fromInt(0))),
                          child: pw.Center(
                              child: pw.Text("Total: ",
                                  style: pw.TextStyle(fontSize: 14))),
                        ),
                        flex: 2),
                  ])),
              pw.SizedBox(height: 2),
              for (var nb = 0; nb <= fiche.length - 1; nb++)
                pw.Column(children: [
                  pw.Center(
                      child: pw.Container(
                          margin: pw.EdgeInsets.all(0),

                          // Change as per your requirement

                          child: pw.Center(
                              child: pw.Container(
                                  child: pw.Column(children: [
                                    pw.Row(children: [
                                      pw.Expanded(
                                          child: pw.Center(
                                              child: pw.Text(
                                                  "${(fiche[nb]['nomproduit'])}",
                                                  style:
                                                  pw.TextStyle(fontSize: 12))),
                                          flex: 2),
                                      pw.Expanded(
                                          child: pw.Center(
                                              child: pw.Text(
                                                  "${(fiche[nb]['taille'])}",
                                                  style:
                                                  pw.TextStyle(fontSize: 12))),
                                          flex: 2),
                                      pw.Expanded(
                                          child: pw.Center(
                                              child: pw.Text(
                                                  "${fiche[nb]['prixt']} ",
                                                  style:
                                                  pw.TextStyle(fontSize: 12))),
                                          flex: 2),
                                      pw.Expanded(
                                          child: pw.Center(
                                            child: pw.Text("${fiche[nb]['qt']} ",
                                                style: pw.TextStyle(fontSize: 12)),
                                          ),
                                          flex: 2),
                                      pw.Expanded(
                                          child: pw.Center(
                                              child: pw.Text(
                                                  "${int.parse((fiche[nb]['prixt'])) * int.parse(fiche[nb]['qt'])} ",
                                                  style:
                                                  pw.TextStyle(fontSize: 12))),
                                          flex: 2)
                                    ]),
                                    pw.Divider(height: 1),
                                  ]))))),
                ]),
              pw.SizedBox(height: 20),
              pw.Row(children: [
                pw.Container(
                    width: 170,
                    decoration: pw.BoxDecoration(
                      border: pw.Border.all(color: PdfColor.fromInt(0)),
                    ),
                    alignment: pw.Alignment.centerLeft,
                    child: pw.Column(children: [
                      pw.Row(children: [
                        pw.Text("TOTAL NET:$prix DA",
                            style: pw.TextStyle(fontSize: 15),
                            textAlign: pw.TextAlign.left),
                      ]),
                      pw.Row(children: [
                        pw.Text("TVA:",
                            style: pw.TextStyle(fontSize: 15),
                            textAlign: pw.TextAlign.left),
                      ]),
                      pw.Row(children: [
                        pw.Text("Total:$prix DA",
                            style: pw.TextStyle(fontSize: 15),
                            textAlign: pw.TextAlign.left),
                      ]),
                      pw.Row(children: [
                        pw.Text("Crédit:$crid DA",
                            style: pw.TextStyle(fontSize: 15),
                            textAlign: pw.TextAlign.left),
                      ]),
                      pw.Row(children: [
                        pw.Text("Verrsement:$vers DA",
                            style: pw.TextStyle(fontSize: 15),
                            textAlign: pw.TextAlign.left),
                      ])
                    ])),
                pw.SizedBox(width: 20),
                pw.Container(
                    padding: pw.EdgeInsets.only(left: 10),
                    child: pw.Column(children: [
                      pw.Text("FACTURE ",
                          style: pw.TextStyle(fontSize: 15),
                          textAlign: pw.TextAlign.left),
                      pw.BarcodeWidget(
                        padding: pw.EdgeInsets.all(0),
                        barcode: Barcode.code128(),
                        data: "${numbon}",
                        width: 90,
                        height: 35,
                      )
                    ])),
                pw.SizedBox(width: 20),
                pw.Container(
                  height: 40,
                  width: 40,
                  child: pw.BarcodeWidget(
                    color: PdfColor.fromHex("#000000"),
                    barcode: pw.Barcode.qrCode(),
                    data: 'BEGIN:VCARD\n'
                        'VERSION:3.0\n'
                        'N:}\n'
                        'TEL;TYPE=CELL:+213 $telephone\n'
                        'URL:$fb\n'
                        'END:VCARD',
                  ),
                ),
                pw.SizedBox(width: 20),
                pw.Container(
                    width: 170,
                    decoration: pw.BoxDecoration(
                      border: pw.Border.all(color: PdfColor.fromInt(0)),
                    ),
                    alignment: pw.Alignment.centerLeft,
                    child: pw.Column(children: [
                      pw.Text('Condition',
                          style: pw.TextStyle(fontSize: 20)),
                      pw.Text(' Echange et retour valable 24h avec facture',
                          style: pw.TextStyle(fontSize: 13)),
                    ])),
              ]),
            ]),
          )
        ]));

    return pdf.save();
  }

  Future bon_de_vente_sans_taille() async {
    await Printing.layoutPdf(
        onLayout: (format) => _generatePdf(
            format,
            "",
            controller.all.value,
            "nom",
            controller.nom_de_produit,
            "${DateTime.now().year}/${DateTime.now().month}/${DateTime.now().day}",
            (controller.all -controller. crid.value) == controller.all ? 0.0 : (controller.all -controller. crid.value),
            controller.crid,
            controller.name,
            controller.prenom,
            num,
            "",
            controller.telephone,
            controller.logd,
            controller.userb,
            controller.num1 * 99 * 98 * 09 * 07));
  }

  Future bon_de_vente_sans_taille_fact() async {
    await Printing.layoutPdf(
        onLayout: (format) => _generatePdf(
            format,
            controller.boutique,
            controller.somme_fact,
            "nom",
            controller.list_att,
            "${DateTime.now().year}/${DateTime.now().month}/${DateTime.now().day}",
            (controller.somme_fact - controller.credit_somme) == controller.somme_fact
                ? 0.0
                : (controller.somme_fact - controller.credit_somme),
            controller. credit_somme,
            controller.name,
            controller.prenom,
            num,
           "",
            controller.telephone,
            controller.logd,
            controller.userb,
            controller.num1 * 99 * 98 * 09 * 07));
  }

  Future bon_de_vente_sans_taille1(NIF, NIS, RCN, adrasse) async {
    await Printing.layoutPdf(
        onLayout: (format) => _generatePdf2(
            format,
            controller.boutique,
            controller.all.value,
            "nom",
            controller.nom_de_produit,
            "${DateTime.now().year}/${DateTime.now().month}/${DateTime.now().day}",
            (controller.all - controller.crid.value) == controller.all ? 0.0 : (controller.all - controller.crid.value),
            controller.crid,
            controller.name,
            controller.prenom,
            num,
            "",
            controller.telephone,
            controller.logd,
            controller.userb,
            controller.num1 * 99 * 98 * 09 * 07,
            controller.NIF,
            NIS,
            RCN,
            adrasse));
  }

  Future bon_de_vente_avec_taille() async {
    await Printing.layoutPdf(
        onLayout: (format) => _generatePdf1(
            format,
            controller.boutique,
            controller.all.value,
            "nom",
            controller.nom_de_produit,
            "${DateTime.now().year}/${DateTime.now().month}/${DateTime.now().day}",
            (controller.all - controller.crid.value) == controller.all ? 0.0 : (controller.all - controller.crid.value),
            controller.crid,
            controller.name,
            controller.prenom,
            num,
            "",
            controller.telephone,
            controller.logd,
            controller.userb,
            controller.num1 * 99 * 98 * 09 * 07));
  }

  Future bon_de_vente_avec_taille_fact() async {
    await Printing.layoutPdf(
        onLayout: (format) => _generatePdf1(
            format,
            controller.boutique,
            controller.somme_fact,
            "nom",
            controller.list_att,
            "${DateTime.now().year}/${DateTime.now().month}/${DateTime.now().day}",
            (controller.somme_fact - controller.credit_somme) == controller.somme_fact
                ? 0.0
                : (controller.somme_fact - controller.credit_somme),
            controller.crid,
            controller.name,
            controller.prenom,
            num,
            "",
            controller.telephone,
            controller.logd,
            controller.userb,
            controller.num1 * 99 * 98 * 09 * 07));
  }

  Future bon_de_vente_avec_taille1(NIF, NIS, RCN, adrasse) async {
    await Printing.layoutPdf(
        onLayout: (format) => _generatePdf3(
            format,
            controller.boutique,
            controller. all.value,
            "nom",
            controller.nom_de_produit,
            "${DateTime.now().year}/${DateTime.now().month}/${DateTime.now().day}",
            (controller.all - controller.crid.value) == controller.all ? 0.0 : (controller.all - controller.crid.value),
            controller.crid,
            controller.name,
            controller.prenom,
            num,
            "",
            controller.telephone,
            controller.logd,
            controller.userb,
            controller.num1 * 99 * 98 * 09 * 07,
            NIF,
            NIS,
            RCN,
            adrasse));
  }
}