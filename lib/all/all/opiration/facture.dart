import 'dart:io';
import 'dart:typed_data';

import 'package:barcode_widget/barcode_widget.dart';

import 'package:flutter/material.dart ';

import 'package:flutter/widgets.dart';

import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/src/services/asset_manifest.dart' as flutter_asset;
import 'package:google_fonts/src/asset_manifest.dart' as google_fonts_asset;

class facture extends StatefulWidget {
  facture(
    this.title,
    this.prix,
    this.fiche,
    this.crid,
    this.prixbene,
    this.prixgros,
    this.verssement,
    this.retour,
  );

  final String title;
  var prix;
  final List fiche;
  double prixbene;
  double prixgros;
  double verssement;
  double retour;
  final crid;

  @override
  State<facture> createState() => _factureState();
}

class _factureState extends State<facture> {
  var telephone;
  var fb;
  var logd;
  var user;
  late List data = [];
  getmotdepass() async {
    SharedPreferences mot = await SharedPreferences.getInstance();
    telephone = mot.getString("telephone");
    print("liiiiiiiiiiiiiiiiiiiiiiiiiiiii$telephone");
    SharedPreferences fbb = await SharedPreferences.getInstance();
    fb = fbb.getString("facebook");
    print("liiiiiiiiiiiiiiiiiiiiiiiiiiiii$fb");
    SharedPreferences logo = await SharedPreferences.getInstance();
    logd = logo.getString("logo");
    print("liiiiiiiiiiiiiiiiiiiiiiiiiiiii$logd");
    SharedPreferences use = await SharedPreferences.getInstance();
    user = use.getString("user");
    print("liiiiiiiiiiiiiiiiiiiiiiiiiiiii$user");
  }

  var z = 0;
  var p = 0;
  getpages() {
    for (z = 0; z <= ((widget.fiche).length - 1) / 10; z++) {
      pages:
      for (p = 1; p <= ((widget.fiche).length - 1); p++) {
        return pw.Center(
            child: pw.Container(
                margin: pw.EdgeInsets.all(0),

                // Change as per your requirement

                child: pw.Center(
                    child: pw.ListView.builder(
                        itemCount: widget.fiche.length,
                        itemBuilder: (context, i) {
                          var r = 1;
                          return pw.Column(children: [
                            pw.Container(
                                child: pw.Row(children: [
                              pw.Expanded(
                                  child: pw.Center(
                                      child: pw.Text(
                                          "${(widget.fiche[p]['nomproduit'])}",
                                          style: pw.TextStyle(fontSize: 9))),
                                  flex: 1),
                              pw.Expanded(
                                  child: pw.Center(
                                      child: pw.Text(
                                          "${widget.fiche[p]['prixt']} ",
                                          style: pw.TextStyle(fontSize: 9))),
                                  flex: 1),
                              pw.Expanded(
                                  child: pw.Center(
                                    child: pw.Text(
                                        "${widget.fiche[p]['prixg']} ",
                                        style: pw.TextStyle(fontSize: 9)),
                                  ),
                                  flex: 1),
                              pw.Expanded(
                                  child: pw.Center(
                                      child: pw.Text(
                                          "${double.parse((widget.fiche[p]['prixbene']))} ",
                                          style: pw.TextStyle(fontSize: 9))),
                                  flex: 1),
                              pw.Expanded(
                                  child: pw.Center(
                                      child: pw.Text(
                                          "${widget.fiche[p]['date']} ",
                                          style: pw.TextStyle(fontSize: 9))),
                                  flex: 1),
                              pw.Expanded(
                                  child: pw.Center(
                                      child: pw.Text(
                                          "${double.parse((widget.fiche[p]['cridi']))} ",
                                          style: pw.TextStyle(fontSize: 9))),
                                  flex: 1),
                              pw.Expanded(
                                  child: pw.Center(
                                      child: pw.Text(
                                          "${double.parse((widget.fiche[i]['verssement']))} ",
                                          style: pw.TextStyle(fontSize: 9))),
                                  flex: 1),
                              pw.Expanded(
                                  child: pw.Center(
                                      child: pw.Text(
                                          "${double.parse((widget.fiche[i]['retour']))} ",
                                          style: pw.TextStyle(fontSize: 9))),
                                  flex: 1),
                              pw.Expanded(
                                  child: pw.Center(
                                      child: pw.Text(
                                          "${widget.fiche[i]['user']} ",
                                          style: pw.TextStyle(fontSize: 9))),
                                  flex: 1),
                            ])),
                            pw.Divider(),
                          ]);
                        }))));
        if (p <= p + 10) {
          break pages;
        }
      }
    }
  }

  @override
  void initState() {
    setState(() {
      setState(() {
        getmotdepass();
        _test(List fiche) {
          for (var i = 0; i <= 100; i++) {
            print(i);
            return pw.Container(
              height: 650,
              child: pw.ListView.builder(
                  itemCount: fiche.length,
                  itemBuilder: (context, i) {
                    var r = 1;
                    return pw.Column(children: [
                      pw.Container(
                          child: pw.Row(children: [
                        pw.Expanded(
                            child: pw.Center(
                                child: pw.Text("${(fiche[i]['nomproduit'])}",
                                    style: pw.TextStyle(fontSize: 9))),
                            flex: 1),
                        pw.Expanded(
                            child: pw.Center(
                                child: pw.Text("${(fiche[i]['taille'])}",
                                    style: pw.TextStyle(fontSize: 9))),
                            flex: 1),
                        pw.Expanded(
                            child: pw.Center(
                                child: pw.Text("${fiche[i]['prixt']} ",
                                    style: pw.TextStyle(fontSize: 9))),
                            flex: 1),
                        pw.Expanded(
                            child: pw.Center(
                              child: pw.Text("${fiche[i]['prixg']} ",
                                  style: pw.TextStyle(fontSize: 9)),
                            ),
                            flex: 1),
                        pw.Expanded(
                            child: pw.Center(
                                child: pw.Text(
                                    "${double.parse((fiche[i]['prixbene']))} ",
                                    style: pw.TextStyle(fontSize: 9))),
                            flex: 1),
                        pw.Expanded(
                            child: pw.Center(
                                child: pw.Text("${fiche[i]['date']} ",
                                    style: pw.TextStyle(fontSize: 9))),
                            flex: 1),
                        pw.Expanded(
                            child: pw.Center(
                                child: pw.Text(
                                    "${double.parse((fiche[i]['cridi']))} ",
                                    style: pw.TextStyle(fontSize: 9))),
                            flex: 1),
                        pw.Expanded(
                            child: pw.Center(
                                child: pw.Text(
                                    "${double.parse((fiche[i]['verssement']))} ",
                                    style: pw.TextStyle(fontSize: 9))),
                            flex: 1),
                        pw.Expanded(
                            child: pw.Center(
                                child: pw.Text(
                                    "${double.parse((fiche[i]['retour']))} ",
                                    style: pw.TextStyle(fontSize: 9))),
                            flex: 1),
                        pw.Expanded(
                            child: pw.Center(
                                child: pw.Text("${fiche[i]['qt']} ",
                                    style: pw.TextStyle(fontSize: 9))),
                            flex: 1),
                        pw.Expanded(
                            child: pw.Center(
                                child: pw.Text("${fiche[i]['user']} ",
                                    style: pw.TextStyle(fontSize: 9))),
                            flex: 1),
                      ])),
                      pw.Divider(),
                    ]);
                  }),
            );
          }
        }
      });
    });
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: PdfPreview(
          previewPageMargin: EdgeInsets.all(5),
          padding: EdgeInsets.all(0),
          build: (format) => _generatePdf(
              format,
              widget.title,
              (widget.prix).toString(),
              "widget. nom",
              widget.fiche,
              DateTime.now(),
              widget.crid,
              telephone,
              fb,
              telephone,
              logd,
              user),
          canChangePageFormat: true,
          pdfFileName: "fiche vente",
        ),
      ),
    );
  }

  _topHederlayout(log, title, use) {
    return pw.Column(children: [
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
      pw.Text("---$title---", style: pw.TextStyle(fontSize: 13)),
      pw.Row(children: [
        pw.Container(
          height: 50,
          width: 50,
          child: pw.BarcodeWidget(
            color: PdfColor.fromHex("#000000"),
            barcode: pw.Barcode.qrCode(),
            data: "$fb",
          ),
        ),
        pw.Column(
          children: [
            pw.Row(children: [
              pw.Text(
                "Telephone:  ",
                style: pw.TextStyle(fontSize: 12),
              ),
              pw.Text(
                "$telephone",
                style: pw.TextStyle(fontSize: 12),
              )
            ]),
            pw.Row(children: [
              pw.Text(
                "Boutique:  ",
                style: pw.TextStyle(fontSize: 12),
              ),
              pw.Text(
                "$title",
                style: pw.TextStyle(fontSize: 12),
              )
            ]),
            pw.Row(children: [
              pw.Text(
                "Vendeur:  ",
                style: pw.TextStyle(fontSize: 12),
              ),
              pw.Text(
                "$use",
                style: pw.TextStyle(fontSize: 12),
              )
            ]),
            pw.Text(
              "Date:${DateTime.now().year}/${DateTime.now().month}/${DateTime.now().day}",
              style: pw.TextStyle(fontSize: 12),
            ),
          ],
        )
      ]),
      pw.SizedBox(height: 5),
      pw.Text("-- FICHE DE VENTE --", style: pw.TextStyle(fontSize: 13)),
      pw.SizedBox(height: 5),
    ]);
  }

  _finalleheder(prixtotal, all, verssement, prixbene, prixgros, retour) {
    return pw.Column(
      children: [
        pw.Divider(),
        pw.Row(
          children: [
            pw.Expanded(
                flex: 1,
                child: pw.Center(
                  child: pw.Text(
                    "Total:$prixtotal DA",
                    style: pw.TextStyle(fontSize: 12),
                  ),
                )),
            pw.Expanded(
                flex: 1,
                child: pw.Center(
                  child: pw.Text(
                    "Crédit:$all DA:",
                    style: pw.TextStyle(fontSize: 12),
                  ),
                )),
            pw.Expanded(
                flex: 1,
                child: pw.Center(
                  child: pw.Text(
                    "Verrsement:${verssement}DA:",
                    style: pw.TextStyle(fontSize: 12),
                  ),
                )),
          ],
        ),
        pw.Divider(),
        pw.Row(
          children: [
            pw.Expanded(
                flex: 1,
                child: pw.Center(
                  child: pw.Text(
                    "Bènèfice:${prixbene} DA",
                    style: pw.TextStyle(fontSize: 12),
                  ),
                )),
            pw.Expanded(
                flex: 1,
                child: pw.Center(
                  child: pw.Text(
                    "TOTAL G:${prixgros} DA:",
                    style: pw.TextStyle(fontSize: 12),
                  ),
                )),
            pw.Expanded(
                flex: 1,
                child: pw.Center(
                  child: pw.Text(
                    "Retour:${retour} DA:",
                    style: pw.TextStyle(fontSize: 12),
                  ),
                )),
          ],
        ),
        pw.Divider(),
        pw.SizedBox(height: 1),
        pw.Text("----------------------", style: pw.TextStyle(fontSize: 20)),
        pw.SizedBox(height: 1),
        pw.Row(children: [
          pw.SizedBox(width: 1),
          pw.Column(children: [
            pw.Container(
              padding: pw.EdgeInsets.only(left: 210),
              child: pw.Text(" SDB_INFO : 0675141568 ",
                  style: pw.TextStyle(fontSize: 13)),
            )
          ])
        ]),
        pw.SizedBox(height: 5),
        pw.Text("----------------------", style: pw.TextStyle(fontSize: 20)),
      ],
    );
  }

  Future<Uint8List> _generatePdf(
      PdfPageFormat format,
      String title,
      String prix,
      String nom,
      List fiche,
      var date,
      crid,
      num,
      fb,
      telephone,
      log,
      use) async {
    final pdf = pw.Document(version: PdfVersion.pdf_1_5, compress: true);

    print(fiche);

    final numberOfPages = (fiche.length / 10).ceil();

    pdf.addPage(pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: pw.EdgeInsets.only(right: 15, left: 15),
        maxPages: 100,
        build: (pw.Context context) => <pw.Widget>[
              pw.Container(
                child: pw.Column(children: [
                  _topHederlayout(log, title, use),
                  pw.Row(
                    children: [
                      pw.Expanded(
                          flex: 1,
                          child: pw.Center(
                            child: pw.Text(
                              "Produit:",
                              style: pw.TextStyle(fontSize: 9),
                            ),
                          )),
                      pw.Expanded(
                          flex: 1,
                          child: pw.Center(
                            child: pw.Text(
                              "Prix T:",
                              style: pw.TextStyle(fontSize: 9),
                            ),
                          )),
                      pw.Expanded(
                          flex: 1,
                          child: pw.Center(
                            child: pw.Text(
                              "Prix G:",
                              style: pw.TextStyle(fontSize: 9),
                            ),
                          )),
                      pw.Expanded(
                          flex: 1,
                          child: pw.Center(
                            child: pw.Text(
                              "Bènèfice:",
                              style: pw.TextStyle(fontSize: 9),
                            ),
                          )),
                      pw.Expanded(
                          flex: 1,
                          child: pw.Center(
                            child: pw.Text(
                              "D/V:",
                              style: pw.TextStyle(fontSize: 9),
                            ),
                          )),
                      pw.Expanded(
                          flex: 1,
                          child: pw.Center(
                            child: pw.Text(
                              "crédit:",
                              style: pw.TextStyle(fontSize: 9),
                            ),
                          )),
                      pw.Expanded(
                          flex: 1,
                          child: pw.Center(
                            child: pw.Text(
                              "Ver:",
                              style: pw.TextStyle(fontSize: 9),
                            ),
                          )),
                      pw.Expanded(
                          flex: 1,
                          child: pw.Center(
                            child: pw.Text(
                              "Retour:",
                              style: pw.TextStyle(fontSize: 9),
                            ),
                          )),
                      pw.Expanded(
                          flex: 1,
                          child: pw.Center(
                            child: pw.Text(
                              "QT:",
                              style: pw.TextStyle(fontSize: 9),
                            ),
                          )),
                      pw.Expanded(
                          flex: 1,
                          child: pw.Center(
                            child: pw.Text(
                              "User:",
                              style: pw.TextStyle(fontSize: 9),
                            ),
                          )),
                    ],
                  ),
                  pw.Divider(),
                  for (var nb = 0; nb <= fiche.length - 1; nb++)
                    pw.Column(
                      children: [
                        pw.Container(
                          child: pw.Container(
                              child: pw.Row(children: [
                            pw.Expanded(
                                child: pw.Center(
                                    child: pw.Text(
                                        "${(fiche[nb]['nomproduit'])}",
                                        style: pw.TextStyle(fontSize: 9))),
                                flex: 1),
                            pw.Expanded(
                                child: pw.Center(
                                    child: pw.Text("${fiche[nb]['prixt']} ",
                                        style: pw.TextStyle(fontSize: 9))),
                                flex: 1),
                            pw.Expanded(
                                child: pw.Center(
                                  child: pw.Text("${fiche[nb]['prixg']} ",
                                      style: pw.TextStyle(fontSize: 9)),
                                ),
                                flex: 1),
                            pw.Expanded(
                                child: pw.Center(
                                    child: pw.Text(
                                        "${double.parse((fiche[nb]['prixbene']))} ",
                                        style: pw.TextStyle(fontSize: 9))),
                                flex: 1),
                            pw.Expanded(
                                child: pw.Center(
                                    child: pw.Text("${fiche[nb]['date']} ",
                                        style: pw.TextStyle(fontSize: 9))),
                                flex: 1),
                            pw.Expanded(
                                child: pw.Center(
                                    child: pw.Text(
                                        "${double.parse((fiche[nb]['cridi']))} ",
                                        style: pw.TextStyle(fontSize: 9))),
                                flex: 1),
                            pw.Expanded(
                                child: pw.Center(
                                    child: pw.Text(
                                        "${double.parse((fiche[nb]['verssement']))} ",
                                        style: pw.TextStyle(fontSize: 9))),
                                flex: 1),
                            pw.Expanded(
                                child: pw.Center(
                                    child: pw.Text(
                                        "${double.parse((fiche[nb]['retour']))} ",
                                        style: pw.TextStyle(fontSize: 9))),
                                flex: 1),
                            pw.Expanded(
                                child: pw.Center(
                                    child: pw.Text("${fiche[nb]['qt']} ",
                                        style: pw.TextStyle(fontSize: 9))),
                                flex: 1),
                            pw.Expanded(
                                child: pw.Center(
                                    child: pw.Text("${fiche[nb]['user']} ",
                                        style: pw.TextStyle(fontSize: 9))),
                                flex: 1),
                          ])),
                        ),
                        pw.Divider()
                      ],
                    ),
                  pw.Divider(),
                  _finalleheder(widget.prix, widget.crid, widget.verssement,
                      widget.prixbene, widget.prixgros, widget.retour)
                ]),
              )
            ]));

    return pdf.save();
  }
}
