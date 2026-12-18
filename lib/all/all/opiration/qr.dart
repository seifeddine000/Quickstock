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



class My_qr extends StatefulWidget {


  @override
  State<My_qr> createState() => _My_qrState();
}

class _My_qrState extends State<My_qr> {
  var  boutique;
  var logd;
  var fb;
  var telephone;
  getboutique() async {
    SharedPreferences boutiquee = await SharedPreferences.getInstance();
    boutique = boutiquee.getString("boutique");
    print(boutique);
    SharedPreferences logo = await SharedPreferences.getInstance();
    logd = logo.getString("logo");
    print("liiiiiiiiiiiiiiiiiiiiiiiiiiiii$logd");
    SharedPreferences fbb = await SharedPreferences.getInstance();
    fb = fbb.getString("facebook");
    SharedPreferences mot = await SharedPreferences.getInstance();
    telephone = mot.getString("telephone");
  }
  @override
  void initState() {
    getboutique();
    // TODO: implement initState
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(

        body: PdfPreview(


          build: (format) => _generatePdf(format),

          canChangePageFormat: false,
        ),
      ),
    );
  }

  Future<Uint8List> _generatePdf(PdfPageFormat format) async {
    final pdf = pw.Document(version: PdfVersion.pdf_1_5, compress: true);

    var arabicFont = pw.Font.ttf(await rootBundle.load("fonts/HacenTunisia.ttf"));


    pdf.addPage(
        pw.MultiPage(
            pageFormat:PdfPageFormat.a4,
            //pageFormat:PdfPageFormat.undefined.copyWith(marginBottom: 0,marginLeft: 0,marginRight: 0,width: 80,height: 70),
            margin: pw.EdgeInsets.all(0),
            maxPages: 1000,
            /* theme: pw.ThemeData.withFont(
            base: arabicFont,
          ),*/


            build: (pw.Context context) =>[
              pw.Center(
                // Change as per your requirement

                  child:pw.Column(
                    children: [
                      for(var z=1;z<=1;z++)
                        pw.Column(
                            children: [
                              pw.Column(
                                  children: [
                                    pw.SizedBox(

                                      height: 200
                                    ),
                                    pw.Text(" $boutique",style: pw.TextStyle(
                                        fontSize: 45
                                    ),),
                                    pw.SizedBox(
                                        height: 20
                                    ),


                                    pw.Container(
                                      height:300,
                                      width: 300,
                                      child: pw.BarcodeWidget(
                                        color: PdfColor.fromHex("#000000"),
                                        barcode: pw.Barcode.qrCode(),
                                        data: 'BEGIN:VCARD\n'
                                            'VERSION:3.0\n'
                                            'N:$boutique\n'
                                            'TEL;TYPE=CELL:+213 $telephone\n'
                                            'URL:$fb\n'
                                            'END:VCARD',
                                      ),
                                    ),

                                    pw.SizedBox(
                                        height: 20
                                    ),
                                    pw.Container(
                                        decoration: pw.BoxDecoration(
                                            border: pw.Border.all(color: PdfColor.fromInt(1),width: 5),
                                            borderRadius: pw.BorderRadius.all(pw.Radius.circular(10))
                                        ),
                                      child:  pw.Text("  SCANNEZ MOI  ",style: pw.TextStyle(
                                          fontSize: 45
                                      ),),
                                    )



                                  ]
                              )

                            ]
                        )
                      /*
           'BEGIN:VCARD\n'
  'VERSION:3.0\n'
  'N:Doe;John;;Mr.;\n'
  'TEL;TYPE=CELL:+33 0600000000\n'
  'EMAIL:john.doe@example.com\n'
  'END:VCARD';
           */




                    ],

                  ))
            ]
        )
    );

    return pdf.save();
  }
}