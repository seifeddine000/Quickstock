import 'dart:typed_data';

import 'package:barcode_widget/barcode_widget.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/src/services/asset_manifest.dart' as flutter_asset;
import 'package:google_fonts/src/asset_manifest.dart' as google_fonts_asset;



class fich extends StatefulWidget {
  fich(this.title,this.nom,this.phone,this.model,this.prixt,this.date_retour,this.fiche,this.total) ;

  final String title;
  var nom;
  var phone;
  final model;
  final prixt;
  final date_retour;
  final total;

  late List fiche=[];

  @override
  State<fich> createState() => _fichState();
}

class _fichState extends State<fich> {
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
    // TODO: implement initState
    getmotdepass();
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(

        body: PdfPreview(
          previewPageMargin: EdgeInsets.all(0),
          padding: EdgeInsets.all(0),

          build: (format) => _generatePdf(format,widget.title, widget.nom,widget.model, widget.phone,DateTime.now(),widget.model,widget.prixt,widget.date_retour,widget.fiche,user),
          canChangePageFormat: false,
        ),
      ),
    );
  }

  Future<Uint8List> _generatePdf(
      PdfPageFormat format, String title, String nom, String phone, var model,var date,vers,prixt,problm,fiche,user) async {
    final pdf = pw.Document(version: PdfVersion.pdf_1_4, compress: true);



    pdf.addPage(
      pw.Page(
        pageFormat:PdfPageFormat.undefined.copyWith(marginBottom: 0,marginLeft: 0,marginRight: 0,width: 210,marginTop: 0),


        build: (pw.Context context) {
          return pw.Column(
            children: [
              pw.Text("---$title---", style: pw.TextStyle(fontSize: 13)),
              pw.Row(
                  children: [

                    pw.Text("Nom: $nom", style: pw.TextStyle(fontSize: 12)),
                    pw.SizedBox(width: 10),
                    pw.SizedBox(width: 20),


                  ]
              ),
              pw.SizedBox(height: 5),
              pw.Row(
                  children: [

                    pw.Text("modele: ${widget.model}", style: pw.TextStyle(fontSize: 12)),


                  ]
              ),
              pw.SizedBox(height: 5),

              pw.Container(
                alignment: pw.Alignment.centerLeft,

                  child:    pw.Text("Problem:" , style: const pw.TextStyle(fontSize: 10 ))


              ),




              pw.Divider(),
              pw.Center(
                  child: pw.Container(
                      margin: const pw.EdgeInsets.all(0),



                      // Change as per your requirement


                      child: pw.Center(
                          child: pw.ListView.builder(
                              itemCount: fiche.length,
                              itemBuilder: (context, i) {
                                var r=1;
                                return pw.Container(

                                  alignment: pw.Alignment.centerLeft,
                                          child:  pw.Text("${(fiche[i]['nomproduit'])}",style: const pw.TextStyle(fontSize: 10)),




                                    );
                              })
                      ))),

             /* pw.Container(
                  child: pw.Container(



                      // Change as per your requirement


                      child: pw.Container(
                          child: pw.Row(
                            children: [
                              pw.Expanded(
                                child: pw.Text("$phone", style: pw.TextStyle(fontSize: 6.7)),
                                flex: 2,
                              ),
                              pw.SizedBox(width: 5),
                              pw.Expanded(
                                  child: pw.Text("$prixt", style: pw.TextStyle(fontSize: 6.7))
                              ),
                              pw.SizedBox(width: 5),
                              pw.Expanded(
                                  child: pw.Text("$problm", style: pw.TextStyle(fontSize: 6.7)),
                                flex: 2,
                              ),
                              pw.SizedBox(width: 5),
                              pw.Expanded(
                                  child: pw.Text("$elemment",style: pw.TextStyle(fontSize: 6.7)),
                                flex: 2,
                              ),

                            ]
                          )
                      ))),*/
              pw.SizedBox(height: 5),
              pw.Divider(),
              pw.Text("Reparateur $user", style: pw.TextStyle(fontSize: 13)),
              pw.Text("prix total ${widget.total}", style: pw.TextStyle(fontSize: 15)),
              pw.Text( "La date de rpt:${DateTime.now().year}/${DateTime.now().month}/${DateTime.now().day}"),
              pw.Text( "La date de lvr:${widget.date_retour}"),
              pw.Text("----------------------", style: pw.TextStyle(fontSize: 14)),
              pw.Text("merci pour votre visite", style: pw.TextStyle(fontSize: 12)),
              pw.Text("----------------------", style: pw.TextStyle(fontSize: 14)),
              pw.SizedBox(height: 6),
              pw.SizedBox(height: 6),
              pw.SizedBox(height: 6),
            ],
          );
        },
      ),
    );

    return pdf.save();
  }
}