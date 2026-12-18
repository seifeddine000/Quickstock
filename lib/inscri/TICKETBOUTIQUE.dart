import 'dart:io';
import 'dart:typed_data';

import 'package:barcode_widget/barcode_widget.dart';

import 'package:flutter/material.dart ';

import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/src/services/asset_manifest.dart' as flutter_asset;
import 'package:google_fonts/src/asset_manifest.dart' as google_fonts_asset;



class codebou extends StatefulWidget {
  codebou(this.title,this.prix,this.fiche,this.vers,this.crid,this.name,this.prenom,this.num,this.numbon) ;

  final String title;
  var prix;
  final List fiche;
  final vers;
  final crid;
  final name;
  final prenom;
  final num;
  final numbon;

  @override
  State<codebou> createState() => _codebouState();
}

class _codebouState extends State<codebou> {
  var telephone;
  var fb;
  var logd;
  var user;
  late List data=[];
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


  @override
  void initState() {
    setState(() {
      setState(() {
        getmotdepass();
        print(widget.fiche);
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

          build: (format) => _generatePdf(format,widget. title, (widget. prix).toString(), "widget. nom", widget. fiche,DateTime.now(),widget.vers,widget.crid,widget.name,widget.prenom,widget.num,fb,telephone,logd,user),
          canChangePageFormat: false,
        ),
      ),
    );
  }

  Future<Uint8List> _generatePdf(PdfPageFormat format, String title, String prix, String nom, List fiche,var date,vers,crid,name,prenom,num,fb,telephone,log,use) async {
    final pdf = pw.Document(version: PdfVersion.pdf_1_5, compress: true);

    print(fiche);

    pdf.addPage(
      pw.Page(

        pageFormat:PdfPageFormat.undefined.copyWith(marginBottom: 0,marginLeft: 0,marginRight: 0,width: 210,marginTop: 0),

        margin: pw.EdgeInsets.all(0),
        build: (pw.Context context) {
          var customIcon=Icons.facebook;
          return pw.Column(

            children: [
              pw.Container(
                height: 60,
                child:  pw.ClipRRect(
                  child: pw.Image(pw.MemoryImage(
                    File('$log').readAsBytesSync(),
                  )),
                  verticalRadius:20,
                  horizontalRadius: 20,
                ),
              ),

              pw.Text("---$title---", style: pw.TextStyle(fontSize: 13)),
              pw.Row(
                  children: [
                    pw.Container(
                      height: 40,
                      width: 40,
                      child: pw.Stack(
                        children: [
                          pw.BarcodeWidget(
                            color: PdfColor.fromHex("#000000"),
                            barcode: pw.Barcode.qrCode(),
                            data: 'BEGIN:VCARD\n'
                                'VERSION:3.0\n'
                                'N:seif bouragbi\n'
                                'TEL;TYPE=CELL:0675141568\n'
                                'EMAIL:seifachi00@gmail.com\n'
                                'ADR:;;123 Main St.;Springfield;IL;62704;USA\n'
                                'URL:https://www.facebook.com/yourprofile\n'
                                'END:VCARD',
                          ),
                          pw.Positioned.fill(
                            child: pw.Image(pw.MemoryImage(
                              File('$log').readAsBytesSync(),
                            )),
                          ),
                        ],
                      ),
                    ),
                    pw.Column(
                      children: [
                        pw.Row(
                            children: [
                              pw.Text("  telephone:  "),
                              pw.Text("$telephone")
                            ]
                        ),
                        pw.Row(
                            children: [
                              pw.Text(" boutique:  "),
                              pw.Text("$title")
                            ]
                        ),
                        pw.Row(
                            children: [
                              pw.Text(" Vendeur:  "),
                              pw.Text("$use")
                            ]
                        )
                      ],
                    )
                  ]
              ),





              pw.SizedBox(height: 5),
              pw.Text("--votre achats--", style: pw.TextStyle(fontSize: 13)),
              pw.SizedBox(height: 5),
              pw.Center(
                  child: pw.Row(
                      children: [
                        pw.Expanded(

                            child:  pw.Center(child:  pw.Text("Produit:" , style: pw.TextStyle(fontSize: 11))),
                            flex: 2
                        ),
                        pw.Expanded(

                            child:  pw.Center(child:  pw.Text("T:" , style: pw.TextStyle(fontSize: 11))),
                            flex: 2
                        ),

                        pw.Expanded(
                            child: pw.Center( child: pw.Text("PU: ", style: pw.TextStyle(fontSize: 11))),
                            flex: 2
                        ),
                        pw.Expanded(
                          flex: 1,
                          child: pw.Center( child: pw.Text("QT: ", style: pw.TextStyle(fontSize: 11))),
                        ),
                        pw.Expanded(
                          flex: 2,
                          child: pw.Center(child:  pw.Text("To: ", style: pw.TextStyle(fontSize: 11))),
                        )
                      ]
                  )
              ),
              pw.Divider(),

              pw.Center(
                  child: pw.Container(
                      margin: pw.EdgeInsets.all(0),



                      // Change as per your requirement


                      child: pw.Center(
                          child: pw.ListView.builder(
                              itemCount: fiche.length,
                              itemBuilder: (context, i) {
                                var r=1;
                                return pw.Container(

                                    child: pw.Row(children: [



                                      pw.Expanded(
                                          child: pw.Center(child:  pw.Text("${(fiche[i]['nomproduit'])}",style: pw.TextStyle(fontSize: 9))),
                                          flex: 2
                                      ) ,
                                      pw.Expanded(
                                          child: pw.Center(child:  pw.Text("${(fiche[i]['taille'])}",style: pw.TextStyle(fontSize: 9))),
                                          flex: 2
                                      ) ,

                                      pw.Expanded(

                                          child:   pw.Center(child: pw.Text("${fiche[i]['prixt']} ",style: pw.TextStyle(fontSize: 9))),
                                          flex: 2
                                      ),
                                      pw.Expanded(
                                          child:  pw.Center(child:  pw.Text("${fiche[i]['qt']} ",style: pw.TextStyle(fontSize: 9)),),
                                          flex: 1
                                      ),
                                      pw.Expanded(

                                          child:  pw.Center(child:  pw.Text("${int.parse((fiche[i]['prixt']))*int.parse(fiche[i]['qt'])} ",style: pw.TextStyle(fontSize: 9))),
                                          flex: 2
                                      )



                                    ]));
                              })
                      ))),
              pw.SizedBox(height: 5),
              pw.Divider(),
              pw.Text("**total:$prix DA**", style: pw.TextStyle(fontSize: 12)),
              pw.SizedBox(height: 1),
              pw.Text("**crédit:$crid DA**", style: pw.TextStyle(fontSize: 12)),
              pw.SizedBox(height: 1),
              pw.Text("**verrsement:$vers DA**", style: pw.TextStyle(fontSize: 12)),
              pw.SizedBox(height: 1),
              pw.Text( "date:${DateTime.now().year}/${DateTime.now().month}/${DateTime.now().day}( ${DateTime.now().hour}:${DateTime.now().minute})"),
              pw.Text(
                  "----------------------",
                  style: pw.TextStyle(fontSize: 20)),


              pw.SizedBox(height: 1),


              pw.Row(
                  children: [
                    pw.SizedBox(width: 1),

                    pw.Column(
                        children: [
                          pw.Text('Echange et retour valable 24h avec facture', style: pw.TextStyle(fontSize: 10)),
                          pw.Text("Nom et prenom: $name ", style: pw.TextStyle(fontSize: 11)),pw.SizedBox(width: 10),
                          pw.SizedBox(height: 8),
                          pw.Container(
                              padding: pw.EdgeInsets.only(left: 10),
                              child:  pw.BarcodeWidget(
                                padding: pw.EdgeInsets.all(0),
                                barcode: Barcode.code128(
                                ),
                                data: "${widget.numbon}",
                                width: 90,
                                height: 35,
                              )
                          ),
                         pw.Container(
                           padding: pw.EdgeInsets.only(left: 10),
                           child:  pw.Text(" SDB_INFO ", style: pw.TextStyle(fontSize: 13)),
                         )

                        ]
                    )

                  ]
              ),






              pw.SizedBox(height: 5),
              pw.Text(
                  "----------------------",
                  style: pw.TextStyle(fontSize: 20)),

            ],
          );
        },
      ),
    );

    return pdf.save();
  }
}