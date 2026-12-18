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




class codebour extends StatefulWidget {
  codebour(this.title,this.prix,this.fiche,this.vers,this.crid,this.name,this.prenom,this.num,this.numbon,this.NIF,this.NIS,this.RCN,this.adrasse) ;

  final String title;
  var prix;
  final List fiche;
  final vers;
  final crid;
  final name;
  final prenom;
  final num;
  final numbon;
  final NIF;
  final NIS;
  final RCN;
  final adrasse;

  @override
  State<codebour> createState() => _codebourState();
}

class _codebourState extends State<codebour> {
  var telephone;
  var fb;
  var logd;
  var user;
  var NIF;
  var SIF;
  var adrasse;
  var RCN;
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
    SharedPreferences SI =await SharedPreferences.getInstance();
    SIF=SI.getString("SIF");
    SharedPreferences FI =await SharedPreferences.getInstance();
    NIF=FI.getString("NIF");
    SharedPreferences adr=await SharedPreferences.getInstance();
    adrasse=adr.getString("adrasse");
    SharedPreferences RC=await SharedPreferences.getInstance();
    RCN=RC.getString("RCN");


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


          build: (format) => _generatePdf(format,widget. title, (widget. prix).toString(), "widget. nom", widget. fiche,DateTime.now(),widget.vers,widget.crid,widget.name,widget.prenom,widget.num,fb,telephone,logd,user,widget.NIF,widget.NIS,widget.RCN,widget.adrasse),
          canChangePageFormat: false,
        ),
      ),
    );
  }

  Future<Uint8List> _generatePdf(PdfPageFormat format, String title, String prix, String nom, List fiche,var date,vers,crid,name,prenom,num,fb,telephone,log,use,NIF,NIS,RCN,adrasse) async {
    final pdf = pw.Document(version: PdfVersion.pdf_1_5, compress: true);

    print(fiche);

    pdf.addPage(
      pw.Page(

        pageFormat:PdfPageFormat.a4,

        margin: pw.EdgeInsets.all(30),
        build: (pw.Context context) {

          var customIcon=Icons.facebook;
          return pw.Column(
            mainAxisAlignment: pw.MainAxisAlignment.start,

            children: [
              pw.Row(
                children: [
                  pw.Container(
                      alignment: pw.Alignment.centerLeft,
                      width: 120,
                      child:pw.Column(
                          children: [
                            pw.Container(

                              child:  pw.ClipRRect(
                                child: pw.Image(pw.MemoryImage(
                                  File('$log').readAsBytesSync(),
                                )),
                                verticalRadius:10,
                                horizontalRadius: 10,
                              ),
                            ),
                            pw.Divider(),

                            pw.Text("$title", style: pw.TextStyle(fontSize: 15)),
                          ]
                      )
                  ),
                ]
              ),

              pw.Row(
              children: [

          pw.Container(

              width: 120,
              child: pw.Column(
                  children: [

                    pw.Row(
                        children: [
                          pw.Text("Nom de l'entreprise :  ",textAlign: pw.TextAlign.left),
                          pw.Text("$title",textAlign: pw.TextAlign.right, style: pw.TextStyle(fontSize: 14))
                        ]
                    ),
                    pw.Row(
                        children: [
                          pw.Text("Numéro de téléphone:  ",style: pw.TextStyle(

                          ),textAlign: pw.TextAlign.left),
                          pw.Text("$telephone",textAlign: pw.TextAlign.right, style: pw.TextStyle(fontSize: 14))
                        ]
                    ),

                    pw.Container(

                      child: pw.Row(
                          children: [
                            pw.Text("Adresse:  ",textAlign: pw.TextAlign.left),
                            pw.Text("$adrasse",textAlign: pw.TextAlign.right, style: pw.TextStyle(fontSize: 14))
                          ]
                      ),
                    ),
                    pw.Row(
                        children: [
                          pw.Text("Vendeur:  ",textAlign: pw.TextAlign.right),
                          pw.Text("$use",textAlign: pw.TextAlign.right, style: pw.TextStyle(fontSize: 14))
                        ]
                    ),
                    pw.Row(
                        children: [
                          pw.Text("Date de facture:  ",textAlign: pw.TextAlign.right),
                          pw.Text("${DateTime.now().year}/${DateTime.now().month}/${DateTime.now().day}",textAlign: pw.TextAlign.right, style: pw.TextStyle(fontSize: 14))
                        ]
                    ),
                    pw.Row(
                        children: [
                          pw.Text("NIF:  ",textAlign: pw.TextAlign.right),
                          pw.Text("${NIF}",textAlign: pw.TextAlign.right, style: pw.TextStyle(fontSize: 14))
                        ]
                    ),
                    pw.Row(
                        children: [
                          pw.Text("NIS:  ",textAlign: pw.TextAlign.right),
                          pw.Text("${SIF}",textAlign: pw.TextAlign.right, style: pw.TextStyle(fontSize: 14))
                        ]
                    ),
                    pw.Row(
                        children: [
                          pw.Text("RCN:  ",textAlign: pw.TextAlign.right),
                          pw.Text("${RCN}",textAlign: pw.TextAlign.right, style: pw.TextStyle(fontSize: 14))
                        ]
                    ),


                    pw.SizedBox(
                        width: 20
                    ),

                  ]
              )

          ),
                pw.SizedBox(
                  width:180
                ),
                pw.Container(


                    width: 120,
                    child: pw.Column(
                        children: [

                          pw.Row(
                              children: [
                                pw.Text("Nom de l'entreprise :  ",textAlign: pw.TextAlign.left),
                                pw.Text("$title",textAlign: pw.TextAlign.right, style: pw.TextStyle(fontSize: 14))
                              ]
                          ),
                          pw.Row(
                              children: [
                                pw.Text("Numéro de téléphone:  ",style: pw.TextStyle(

                                ),textAlign: pw.TextAlign.left),
                                pw.Text("$telephone",textAlign: pw.TextAlign.right, style: pw.TextStyle(fontSize: 14))
                              ]
                          ),

                          pw.Container(

                            child: pw.Row(
                                children: [
                                  pw.Text("Adresse:  ",textAlign: pw.TextAlign.left),
                                  pw.Text("$adrasse",textAlign: pw.TextAlign.right, style: pw.TextStyle(fontSize: 14))
                                ]
                            ),
                          ),


                          pw.Row(
                              children: [
                                pw.Text("NIF de client:",textAlign: pw.TextAlign.right),
                                pw.Text("${NIF}",textAlign: pw.TextAlign.right, style: pw.TextStyle(fontSize: 14))
                              ]
                          ),
                          pw.Row(
                              children: [
                                pw.Text("NIS de client: ",textAlign: pw.TextAlign.right),
                                pw.Text("${NIS}",textAlign: pw.TextAlign.right, style: pw.TextStyle(fontSize: 14))
                              ]
                          ),
                          pw.Row(
                              children: [
                                pw.Text("RCN de client:  ",textAlign: pw.TextAlign.right),
                                pw.Text("${RCN}",textAlign: pw.TextAlign.right, style: pw.TextStyle(fontSize: 14))
                              ]
                          ),

                          pw.SizedBox(
                              width: 20
                          ),

                        ]
                    )

                ),
              ]
              ),






              pw.SizedBox(height: 5),
             pw.Container(
               width: 700,
               decoration: pw.BoxDecoration(
                 color: PdfColor.fromHex("#EDD7D3"),
                 borderRadius: pw.BorderRadius.all(pw.Radius.circular(8))
               ),
               
               child:  pw.Text("Facture", style: pw.TextStyle(fontSize: 19),textAlign: pw.TextAlign.center),
             ),
              pw.SizedBox(height: 5),
              pw.Center(
                  child: pw.Row(
                      children: [
                        pw.Expanded(

                            child: pw.Container(
                              decoration: pw.BoxDecoration(
                                border: pw.Border.all(color: PdfColor.fromInt(0))
                              ),
                              child:  pw.Center(child:  pw.Text("Produit:" , style: pw.TextStyle(fontSize: 14 )))
                            ),
                            flex: 2
                        ),
                        pw.Expanded(

                            child: pw.Container(
                                decoration: pw.BoxDecoration(
                                    border: pw.Border.all(color: PdfColor.fromInt(0))
                                ),
                                child:  pw.Center(child:  pw.Text("Taille:" , style: pw.TextStyle(fontSize: 14)))
                            ),
                            flex: 2
                        ), pw.Expanded(

                            child: pw.Container(
                              decoration: pw.BoxDecoration(
                                  border: pw.Border.all(color: PdfColor.fromInt(0))
                              ),
                              child: pw.Center( child: pw.Text("Quantite: ", style: pw.TextStyle(fontSize: 14))),
                            ),
                            flex: 2
                        ), pw.Expanded(

                            child: pw.Container(
                                decoration: pw.BoxDecoration(
                                    border: pw.Border.all(color: PdfColor.fromInt(0))
                                ),
                                child:  pw.Center(child:  pw.Text("Produit:" , style: pw.TextStyle(fontSize: 14 )))
                            ),
                            flex: 2
                        ), pw.Expanded(

                            child: pw.Container(
                              decoration: pw.BoxDecoration(
                                  border: pw.Border.all(color: PdfColor.fromInt(0))
                              ),
                              child: pw.Center(child:  pw.Text("Total: ", style: pw.TextStyle(fontSize: 14))),
                            ),
                            flex: 2
                        ),
                        
                      ]
                  )
              ),
              pw.SizedBox(height: 2),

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

                                    child:pw.Column(
                                      children: [
                                        pw.Row(children: [



                                          pw.Expanded(
                                              child: pw.Center(child:  pw.Text("${(fiche[i]['nomproduit'])}",style: pw.TextStyle(fontSize: 12))),
                                              flex: 2
                                          ) ,
                                          pw.Expanded(
                                              child: pw.Center(child:  pw.Text("${(fiche[i]['taille'])}",style: pw.TextStyle(fontSize: 12))),
                                              flex: 2
                                          ) ,

                                          pw.Expanded(

                                              child:   pw.Center(child: pw.Text("${fiche[i]['prixt']} ",style: pw.TextStyle(fontSize: 12))),
                                              flex: 2
                                          ),
                                          pw.Expanded(
                                              child:  pw.Center(child:  pw.Text("${fiche[i]['qt']} ",style: pw.TextStyle(fontSize: 12)),),
                                              flex: 2
                                          ),
                                          pw.Expanded(

                                              child:  pw.Center(child:  pw.Text("${int.parse((fiche[i]['prixt']))*int.parse(fiche[i]['qt'])} ",style: pw.TextStyle(fontSize: 12))),
                                              flex: 2
                                          )



                                        ]),
                                        pw.Divider(
                                          height: 1
                                        ),
                                      ]
                                    ));
                              })
                      ))),
              pw.SizedBox(height: 20),

            pw.Row(
              children: [
                pw.Container(
                    width: 170,

                    decoration: pw.BoxDecoration(
                      border: pw.Border.all(color: PdfColor.fromInt(0)),

                    ),
                    alignment: pw.Alignment.centerLeft,
                    child: pw.Column(
                        children: [
                          pw.Row(
                            children: [
                              pw.Text("TOTAL NET:$prix DA", style: pw.TextStyle(fontSize: 15),textAlign: pw.TextAlign.left),
                            ]
                          ),
                          pw.Row(
                              children: [
                                pw.Text("TVA:", style: pw.TextStyle(fontSize: 15),textAlign: pw.TextAlign.left),
                              ]
                          ),
                          pw.Row(
                              children: [
                                pw.Text("Total:$prix DA", style: pw.TextStyle(fontSize: 15),textAlign: pw.TextAlign.left),
                              ]
                          ),

                         pw.Row(
                           children: [
                             pw.Text("Crédit:$crid DA", style: pw.TextStyle(fontSize: 15),textAlign: pw.TextAlign.left),
                           ]
                         ),

                        pw.Row(
                          children: [
                            pw.Text("Verrsement:$vers DA", style: pw.TextStyle(fontSize: 15),textAlign: pw.TextAlign.left),
                          ]
                        )
                        ]
                    )
                ),
                pw.SizedBox(
                    width: 20
                ),
                pw.Container(
                    padding: pw.EdgeInsets.only(left: 10),
                    child:  pw.Column(
                      children: [
                        pw.Text("FACTURE n°", style: pw.TextStyle(fontSize: 15),textAlign: pw.TextAlign.left),
                        pw.BarcodeWidget(
                          padding: pw.EdgeInsets.all(0),
                          barcode: Barcode.code128(
                          ),
                          data: "${widget.numbon}",
                          width: 90,
                          height: 35,
                        )
                      ]
                    )
                ),
                pw.SizedBox(
                  width: 20
                ),
                pw.Container(
                      height:40,
                      width: 40,
                      child:pw.BarcodeWidget(
                        color: PdfColor.fromHex("#000000"),
                        barcode: pw.Barcode.qrCode(),
                        data: "$fb",

                      ),
                    ),
                pw.SizedBox(
                    width: 20
                ),
                pw.Container(
                    width: 170,


                    decoration: pw.BoxDecoration(
                      border: pw.Border.all(color: PdfColor.fromInt(0)),

                    ),
                    alignment: pw.Alignment.centerLeft,
                    child: pw.Column(
                        children: [
                          pw.Text('Condition', style: pw.TextStyle(fontSize: 20)),
                                pw.Text(' Echange et retour valable 24h avec facture', style: pw.TextStyle(fontSize: 13)),
                        ]
                    )
                ),

              ]
            ),

            ],
          );
        },
      ),
    );

    return pdf.save();
  }
}