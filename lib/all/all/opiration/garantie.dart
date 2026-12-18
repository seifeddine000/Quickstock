import 'dart:io';
import 'dart:typed_data';

import 'package:barcode_widget/barcode_widget.dart';

import 'package:flutter/material.dart ';
import 'package:flutter/services.dart';
import 'package:flutter/src/services/asset_manifest.dart' as flutter_asset;
import 'package:google_fonts/src/asset_manifest.dart' as google_fonts_asset;

import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:shared_preferences/shared_preferences.dart';
class garanter extends StatefulWidget {
  garanter(this.boutique,this.nom_produit,this.prix,this.numbon, this.nom_client,this.adrasse_client,this.telephone_client) ;

  final String nom_produit;
  final boutique;
  var prix;
  final numbon;
  final nom_client;
  final adrasse_client;
  final telephone_client;

  @override
  State<garanter> createState() => _garanterState();
}

class _garanterState extends State<garanter> {
  var telephone;
  var fb;
  var logd;
  var user;
  int font_text=24;
  late List data=[];
  var dateexp;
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
  var grt="C:/Release/data/flutter_assets/image/grt.png";
  Future getdate()async{
    if((int.parse((DateTime.now().month).toString())+6)>12){
      dateexp="${int.parse((DateTime.now().year).toString())+1}/${(int.parse((DateTime.now().month).toString())+6)-12}/${DateTime.now().day}";
    }else{
      dateexp="${DateTime.now().year}/${int.parse((DateTime.now().month).toString())}/${DateTime.now().day}";
    }
  }



  @override
  void initState() {
    setState(() {
      setState(() {
        getmotdepass();
        getdate();
        print(logd);

      });


    });
    // TODO: implement initState
    super.initState();
  }
  @override

  Widget build(BuildContext context) {
    return  MaterialApp(

      home: Scaffold(

        body: PdfPreview(
          previewPageMargin: EdgeInsets.all(5),
          padding: EdgeInsets.all(0),

          build: (format) => _generatePdf(format,widget. nom_produit, (widget. prix).toString(), "widget. nom",DateTime.now(),fb,telephone,logd,user),
          canChangePageFormat: false,
        ),
      ),
    );
  }
  Future<Uint8List> _generatePdf(PdfPageFormat format, String title, String prix, String nom, var date,fb,telephone,log,use) async {
    final pdf = pw.Document(version: PdfVersion.pdf_1_4, compress: true);
    var arabicFont = pw.Font.ttf(await rootBundle.load("fonts/HacenTunisia.ttf"));


    pdf.addPage(
      pw.Page(

        pageFormat:PdfPageFormat.a4,

        margin: pw.EdgeInsets.all(0),
        build: (pw.Context context) {
          var customIcon=Icons.facebook;
          return pw.Column(
            children: [
              pw.SizedBox(
                height: 16
              ),
              pw.Row(
                children: [
                  pw.SizedBox(
                      width: 15
                  ),



                        pw.Container(
                          decoration: pw.BoxDecoration(
                              border: pw.Border.all(color: PdfColor.fromInt(0)),
                            borderRadius: pw.BorderRadius.all(pw.Radius.circular(8))
                          ),
                          height: 335,
                            width: 142,

                          child:  pw.Wrap(
                              children: [
                                pw.Column(
                                    children: [
                                      pw.Directionality(
                                          textDirection: pw.TextDirection.rtl,
                                          child: pw.Text( textAlign: pw.TextAlign.left,"الضمان الخاص بك صالح فقط في ظل الاستخدام العادي لجهازك، جميع الأضرار الناتجة عن الأشخاص أو من الحالات التالية مستبعدة من الضمان المجاني ولكن يظل بامكانك إجراء الإصلاح على نفقتك الخاصة",style: pw.TextStyle(
                                              fontSize:12
                                          ))

                                      ),
                                      pw.Directionality(
                                          textDirection: pw.TextDirection.rtl,
                                          child: pw.Text( textAlign: pw.TextAlign.left,
                                              " 1- انتهاء فترة الضمان.                ",style: pw.TextStyle(
                                                  fontSize: 12
                                              ))

                                      ),
                                      pw.Directionality(
                                          textDirection: pw.TextDirection.rtl,
                                          child: pw.Text( textAlign: pw.TextAlign.left,"2- الأضرار الناتجة من العوامل الغير واقعية بنما في ذلك الأضرار الناجمة عن الاستخدام في ظل  بيئة  تشغيل غير مناسبة",style: pw.TextStyle(
                                              fontSize: 12
                                          ))

                                      ),
                                      pw.Directionality(
                                          textDirection: pw.TextDirection.rtl,
                                          child: pw.Text(  textAlign: pw.TextAlign.left,"3- المستخدم الذي يقوم بإصلاح الجهاز خارج مركز ضماننا.",style: pw.TextStyle(
                                              fontSize: 12
                                          ))

                                      ),
                                      pw.Directionality(
                                          textDirection: pw.TextDirection.rtl,
                                          child: pw.Text( textAlign: pw.TextAlign.left,"4-  الأضرار الناتجة عن قوة قاهرة( الفيضانات الحرائق .....)",style: pw.TextStyle(
                                              fontSize: 12
                                          ))

                                      ),
                                      pw.Directionality(
                                          textDirection: pw.TextDirection.rtl,


                                          child: pw.Text(
                                              textAlign: pw.TextAlign.left,

                                              "5-  عدم قدرة المستخدم على تقديم شهادة الضمان 6",style: pw.TextStyle(
                                            fontSize: 12,


                                          ))

                                      ),
                                    ]
                                )
                              ]
                          )


                  ),
                  pw.SizedBox(
                    width: 2
                  ),
                pw.Container(
                   decoration: pw.BoxDecoration(
                       border: pw.Border.all(color: PdfColor.fromInt(0)),
                       borderRadius: pw.BorderRadius.all(pw.Radius.circular(8))
                   ),
                   height: 335,
                    width: 135,
                   child:  pw.Wrap(
                       children: [
                         pw.Column(


                             children: [
                               pw.Row(
                                    children: [
                                      pw.Container(
                                        height: 40,
                                        child:  pw.ClipRRect(
                                          child: pw.Image(pw.MemoryImage(
                                            File('${grt}').readAsBytesSync(),
                                          )),
                                          verticalRadius:10,
                                          horizontalRadius: 10,
                                        ),
                                      ),
                             pw.SizedBox(
                               width: 15
                             ),
                             pw.Container(
                             height: 30,
                                 child:  pw.ClipRRect(
                              child: pw.Image(pw.MemoryImage(
                                  File('$log').readAsBytesSync(),
                                      )),
                                       verticalRadius:10,
                                         horizontalRadius: 10,
                                         ),
                                                 ),
                                          ]
                                               ),
                               //image/grt.jpg
                               pw.Text("---${widget.boutique}---", style: pw.TextStyle(fontSize: 13)),
                               pw.SizedBox(
                                   height: 3
                               ),
                               pw.Container(
                                 child:pw  .Directionality(
                                     textDirection: pw.TextDirection.rtl,


                                     child: pw.Text(
                                         textAlign:  pw.TextAlign.left,

                                         " شهادة ضمان                  ",style: pw.TextStyle(
                                       fontSize: 15,



                                     ))

                                 ),
                               ),
                               pw.SizedBox(
                                   height: 1
                               ),
                               pw.Container(
                                 child:pw  .Directionality(
                                     textDirection: pw.TextDirection.rtl,


                                     child: pw.Text(
                                         textAlign:  pw.TextAlign.left,

                                         " المنتوج                                 ",style: pw.TextStyle(
                                       fontSize: 13,



                                     ))

                                 ),
                               ),
                             pw.Row(
                               children: [
                                 pw.Expanded(
                                     flex:3,
                                     child:  pw.Directionality(
                                     textDirection: pw.TextDirection.rtl,
                                     child:pw.Center(
                                       child:  pw.Text( textAlign: pw.TextAlign.left,"${widget.nom_produit}",style: pw.TextStyle(
                                           fontSize:9
                                       ))
                                     )

                                 )), pw.Expanded(child: pw.Directionality(
                                     textDirection: pw.TextDirection.rtl,
                                     child: pw.Text( textAlign:  pw.TextAlign.left,"المديل:  ",style: pw.TextStyle(
                                         fontSize:9
                                     ))

                                 ), )
                               ]
                             ),
                              pw.Row(
                                children: [
                                  pw.Directionality(
                                      textDirection: pw.TextDirection.rtl,
                                      child: pw.Text( textAlign:  pw.TextAlign.left,
                                          "الرقم التسلسلي:............................... ",style: pw.TextStyle(
                                              fontSize: 10
                                          ))

                                  ),
                                ]
                              ),
                              pw.Row(
                                children: [
                                 pw.Expanded(
                                   flex:2,
                                   child:  pw.Center(
                                     child: pw.Directionality(
                                         textDirection: pw.TextDirection.rtl,
                                         child: pw.Text( textAlign: pw.TextAlign.left," ${widget.numbon}",style: pw.TextStyle(
                                             fontSize: 10
                                         ))

                                     ),
                                   )),
                                  pw.Expanded(
                                    child: pw.Directionality(
                                        textDirection: pw.TextDirection.rtl,
                                        child: pw.Text( textAlign:  pw.TextAlign.left," ر. الفتورة: ",style: pw.TextStyle(
                                            fontSize: 10
                                        ))

                                    ),
                                  )
                                ]
                              ),
                               pw.Row(
                                 children: [
                                  pw.Expanded(
                                    flex:2,
                                    child:pw.Center(
                                      child: pw.Directionality(
                                          textDirection: pw.TextDirection.rtl,
                                          child: pw.Text(  textAlign: pw.TextAlign.left," دج ${widget.prix}",style: pw.TextStyle(
                                              fontSize: 10
                                          ))

                                      ),
                                    )  ),
                                  pw.Expanded(child:  pw.Directionality(
                                      textDirection: pw.TextDirection.rtl,
                                      child: pw.Text(  textAlign:  pw.TextAlign.left," المبلغ:  ",style: pw.TextStyle(
                                          fontSize: 10
                                      ))

                                  ),)
                                 ]
                               ),
                               pw.Row(
                                 children: [
                                   pw.Expanded(
                                     flex:2,
                                     child: pw.Center(
                                       child: pw.Directionality(
                                           textDirection: pw.TextDirection.rtl,
                                           child: pw.Text( textAlign:  pw.TextAlign.left,"${DateTime.now().year}/${DateTime.now().month}/${DateTime.now().day}",style: pw.TextStyle(
                                               fontSize: 10
                                           ))

                                       ),
                                     )),
                                  pw.Expanded(
                                    child:  pw.Directionality(
                                        textDirection: pw.TextDirection.rtl,
                                        child: pw.Text( textAlign:  pw.TextAlign.left," تاريخ البيع:    ",style: pw.TextStyle(
                                            fontSize: 10
                                        ))

                                    ),
                                  )
                                 ]
                               ),
                               pw.Row(
                                   children: [
                                     pw.Expanded(
                                         flex:2,
                                         child: pw.Center(
                                           child: pw.Directionality(
                                               textDirection: pw.TextDirection.rtl,

                                               child: pw.Text( textAlign:pw.TextAlign.left,"$dateexp",style: pw.TextStyle(
                                                   fontSize: 10
                                               ))

                                           ),
                                         )),
                                     pw.Expanded(
                                       child:  pw.Directionality(
                                           textDirection: pw.TextDirection.rtl,
                                           child: pw.Text( textAlign:  pw.TextAlign.left," الصلاحية:   ",style: pw.TextStyle(
                                               fontSize: 10
                                           ))

                                       ),
                                     )
                                   ]
                               ),
                               pw.SizedBox(
                                   height: 1
                               ),
                               pw.Container(
                                 child:pw  .Directionality(
                                     textDirection: pw.TextDirection.rtl,


                                     child: pw.Text(
                                         textAlign:  pw.TextAlign.left,

                                         " المشتري                                 ",style: pw.TextStyle(
                                       fontSize: 13,



                                     ))

                                 ),
                               ),
                               pw.Row(
                                 children: [
                                   pw.Expanded(
                                     flex:2,
                                     child: pw.Center(
                                       child:  pw.Directionality(
                                           textDirection: pw.TextDirection.rtl,


                                           child: pw.Text(
                                               textAlign:  pw.TextAlign.left,

                                               "${widget.nom_client}",style: pw.TextStyle(
                                             fontSize: 10,


                                           ))

                                       ),
                                     )
                                   ),


                                 pw.Expanded(
                                   child:  pw.Directionality(
                                       textDirection: pw.TextDirection.rtl,


                                       child: pw.Text(
                                           textAlign:  pw.TextAlign.left,

                                           " الإسم : ",style: pw.TextStyle(
                                         fontSize: 10,


                                       ))

                                   ),
                                 )
                                 ]
                               ),
                              pw.Row(
                                children: [
                                 pw.Expanded(
                                   flex:2,
                                   child:  pw.Center(
                                     child: pw.Directionality(
                                         textDirection: pw.TextDirection.rtl,


                                         child: pw.Text(
                                             textAlign:  pw.TextAlign.left,

                                             "${widget.adrasse_client}",style: pw.TextStyle(
                                           fontSize: 10,


                                         ))

                                     ),
                                   )
                                 ),
                                pw.Expanded(child:   pw.Directionality(
                                    textDirection: pw.TextDirection.rtl,


                                    child: pw.Text(
                                        textAlign:  pw.TextAlign.left,

                                        " العنوان:    ",style: pw.TextStyle(
                                      fontSize: 10,


                                    ))

                                ),)
                                ]
                              ),
                              pw.Row(
                                children: [
                                  pw.Expanded(
                                    flex:2,
                                    child: pw.Center(
                                      child: pw.Directionality(
                                          textDirection: pw.TextDirection.rtl,


                                          child: pw.Text(
                                              textAlign:  pw.TextAlign.left,

                                              "${widget.telephone_client}",style: pw.TextStyle(
                                            fontSize: 10,


                                          ))

                                      ),
                                    )
                                  ),
                                 pw.Expanded(
                                   child:  pw  .Directionality(
                                       textDirection: pw.TextDirection.rtl,


                                       child: pw.Text(
                                           textAlign:  pw.TextAlign.left,

                                           " ر. الهاتف:",style: pw.TextStyle(
                                         fontSize: 10,


                                       ))

                                   ),
                                 )
                                ]
                              ),
                               pw.SizedBox(
                                 height: 15
                               ),
                               pw.Container(

                                 decoration: pw.BoxDecoration(
                                     borderRadius: pw.BorderRadius.all(pw.Radius.circular(8)),
                                   color: PdfColor.fromHex("#000000"),
                                 ),
                                 child:pw  .Directionality(
                                     textDirection: pw.TextDirection.rtl,


                                     child: pw.Text(
                                         textAlign:  pw.TextAlign.left,

                                         "قسيمة البائع",style: pw.TextStyle(
                                       fontSize: 15,
                                       color: PdfColor.fromHex("#eeeeee"),



                                     ))

                                 ),
                               )
                             ]
                         )
                       ]
                   )

             ),
                  pw.SizedBox(
                      width: 5
                  ),
                  pw.Container(
                      decoration: pw.BoxDecoration(
                          border: pw.Border.all(color: PdfColor.fromInt(0)),
                          borderRadius: pw.BorderRadius.all(pw.Radius.circular(8))
                      ),
                      height: 335,
                      width: 142,

                      child:  pw.Wrap(
                          children: [
                            pw.Column(
                                children: [
                                  pw.Directionality(
                                      textDirection: pw.TextDirection.rtl,
                                      child: pw.Text( textAlign: pw.TextAlign.left,"الضمان الخاص بك صالح فقط في ظل الاستخدام العادي لجهازك، جميع الأضرار الناتجة عن الأشخاص أو من الحالات التالية مستبعدة من الضمان المجاني ولكن يظل بامكانك إجراء الإصلاح على نفقتك الخاصة",style: pw.TextStyle(
                                          fontSize:12
                                      ))

                                  ),
                                  pw.Directionality(
                                      textDirection: pw.TextDirection.rtl,
                                      child: pw.Text( textAlign: pw.TextAlign.left,
                                          " 1- انتهاء فترة الضمان.                ",style: pw.TextStyle(
                                              fontSize: 12
                                          ))

                                  ),
                                  pw.Directionality(
                                      textDirection: pw.TextDirection.rtl,
                                      child: pw.Text( textAlign: pw.TextAlign.left,"2- الأضرار الناتجة من العوامل الغير واقعية بنما في ذلك الأضرار الناجمة عن الاستخدام في ظل  بيئة  تشغيل غير مناسبة",style: pw.TextStyle(
                                          fontSize: 12
                                      ))

                                  ),
                                  pw.Directionality(
                                      textDirection: pw.TextDirection.rtl,
                                      child: pw.Text(  textAlign: pw.TextAlign.left,"3- المستخدم الذي يقوم بإصلاح الجهاز خارج مركز ضماننا.",style: pw.TextStyle(
                                          fontSize: 12
                                      ))

                                  ),
                                  pw.Directionality(
                                      textDirection: pw.TextDirection.rtl,
                                      child: pw.Text( textAlign: pw.TextAlign.left,"4-  الأضرار الناتجة عن قوة قاهرة( الفيضانات الحرائق .....)",style: pw.TextStyle(
                                          fontSize: 12
                                      ))

                                  ),
                                  pw.Directionality(
                                      textDirection: pw.TextDirection.rtl,


                                      child: pw.Text(
                                          textAlign: pw.TextAlign.left,

                                          "5-  عدم قدرة المستخدم على تقديم شهادة الضمان 6",style: pw.TextStyle(
                                        fontSize: 12,


                                      ))

                                  ),
                                ]
                            )
                          ]
                      )


                  ),
                  pw.SizedBox(
                      width: 2
                  ),
                     pw.Container(
                       width: 135,
                        decoration: pw.BoxDecoration(
                            border: pw.Border.all(color: PdfColor.fromInt(0)),
                          borderRadius: pw.BorderRadius.all(pw.Radius.circular(8)),
                        ),
                        height: 335,
                        child:  pw.Wrap(
                              children: [
                                pw.Column(


                                    children: [
                                      pw.Row(
                                          children: [
                                            pw.Container(
                                              height: 40,
                                              child:  pw.ClipRRect(
                                                child: pw.Image(pw.MemoryImage(
                                                  File('${grt}').readAsBytesSync(),
                                                )),
                                                verticalRadius:10,
                                                horizontalRadius: 10,
                                              ),
                                            ),
                                            pw.SizedBox(
                                                width: 15
                                            ),
                                            pw.Container(
                                              height: 30,
                                              child:  pw.ClipRRect(
                                                child: pw.Image(pw.MemoryImage(
                                                  File('$log').readAsBytesSync(),
                                                )),
                                                verticalRadius:10,
                                                horizontalRadius: 10,
                                              ),
                                            ),
                                          ]
                                      ),
                                      pw.Text("---${widget.boutique}---", style: pw.TextStyle(fontSize: 13)),
                                      pw.Container(
                                        child:pw  .Directionality(
                                            textDirection: pw.TextDirection.rtl,


                                            child: pw.Text(
                                                textAlign: pw.TextAlign.left,

                                                " شهادة ضمان                  ",style: pw.TextStyle(
                                              fontSize: 15,



                                            ))

                                        ),
                                      ),

                                      pw.SizedBox(
                                          height: 1
                                      ),
                                      pw.Container(
                                        child:pw  .Directionality(
                                            textDirection: pw.TextDirection.rtl,


                                            child: pw.Text(
                                                textAlign: pw.TextAlign.left,

                                                " المنتوج                                 ",style: pw.TextStyle(
                                              fontSize: 13,



                                            ))

                                        ),
                                      ),
                                      pw.Row(
                                          children: [
                                            pw.Expanded(
                                                flex:3,
                                                child:  pw.Directionality(
                                                    textDirection: pw.TextDirection.rtl,
                                                    child:pw.Center(
                                                        child:  pw.Text( textAlign:pw.TextAlign.left,"${widget.nom_produit}",style: pw.TextStyle(
                                                            fontSize:9
                                                        ))
                                                    )

                                                )),



                                            pw.Expanded(child: pw.Directionality(
                                                textDirection: pw.TextDirection.rtl,
                                                child: pw.Text( textAlign: pw.TextAlign.left,"  المديل:  ",style: pw.TextStyle(
                                                    fontSize:9
                                                ))

                                            ), )
                                          ]
                                      ),
                                      pw.Row(
                                          children: [
                                            pw.Directionality(
                                                textDirection: pw.TextDirection.rtl,
                                                child: pw.Text( textAlign: pw.TextAlign.left,
                                                    " الرقم التسلسلي:............................... ",style: pw.TextStyle(
                                                        fontSize: 10
                                                    ))

                                            ),
                                          ]
                                      ),
                                      pw.Row(
                                          children: [
                                            pw.Expanded(
                                                flex:2,
                                                child:  pw.Center(
                                                  child: pw.Directionality(
                                                      textDirection: pw.TextDirection.rtl,
                                                      child: pw.Text( textAlign: pw.TextAlign.left," ${widget.numbon}",style: pw.TextStyle(
                                                          fontSize: 10
                                                      ))

                                                  ),
                                                )),
                                            pw.Expanded(
                                              child: pw.Directionality(
                                                  textDirection: pw.TextDirection.rtl,
                                                  child: pw.Text( textAlign: pw.TextAlign.left,"  ر.الفتورة: ",style: pw.TextStyle(
                                                      fontSize: 10
                                                  ))

                                              ),
                                            )
                                          ]
                                      ),
                                      pw.Row(
                                          children: [
                                            pw.Expanded(
                                                flex:2,
                                                child:pw.Center(
                                                  child: pw.Directionality(
                                                      textDirection: pw.TextDirection.rtl,
                                                      child: pw.Text(  textAlign: pw.TextAlign.left," دج ${widget.prix}",style: pw.TextStyle(
                                                          fontSize: 10
                                                      ))

                                                  ),
                                                )  ),
                                            pw.Expanded(child:  pw.Directionality(
                                                textDirection: pw.TextDirection.rtl,
                                                child: pw.Text(  textAlign: pw.TextAlign.left,"   مبلغ :  ",style: pw.TextStyle(
                                                    fontSize: 10
                                                ))

                                            ),)
                                          ]
                                      ),
                                      pw.Row(
                                          children: [
                                            pw.Expanded(
                                                flex:2,
                                                child: pw.Center(
                                                  child: pw.Directionality(
                                                      textDirection: pw.TextDirection.rtl,
                                                      child: pw.Text( textAlign: pw.TextAlign.left,"${DateTime.now().year}/${DateTime.now().month}/${DateTime.now().day}",style: pw.TextStyle(
                                                          fontSize: 10
                                                      ))

                                                  ),
                                                )),
                                            pw.Expanded(
                                              child:  pw.Directionality(
                                                  textDirection: pw.TextDirection.rtl,
                                                  child: pw.Text( textAlign: pw.TextAlign.left," تاريخ البيع:   ",style: pw.TextStyle(
                                                      fontSize: 10
                                                  ))

                                              ),
                                            )
                                          ]
                                      ),
                                      pw.Row(
                                          children: [
                                            pw.Expanded(
                                                flex:2,
                                                child: pw.Center(
                                                  child: pw.Directionality(
                                                      textDirection: pw.TextDirection.rtl,
                                                      child: pw.Text( textAlign: pw.TextAlign.left,"${dateexp}",style: pw.TextStyle(
                                                          fontSize: 10
                                                      ))

                                                  ),
                                                )),
                                            pw.Expanded(
                                              child:  pw.Directionality(
                                                  textDirection: pw.TextDirection.rtl,
                                                  child: pw.Text( textAlign: pw.TextAlign.left,"   الصلاحية:   ",style: pw.TextStyle(
                                                      fontSize: 10
                                                  ))

                                              ),
                                            )
                                          ]
                                      ),
                                      pw.Container(
                                        child:pw  .Directionality(
                                            textDirection: pw.TextDirection.rtl,


                                            child: pw.Text(
                                                textAlign: pw.TextAlign.left,

                                                " المشتري                                 ",style: pw.TextStyle(
                                              fontSize: 13,



                                            ))

                                        ),
                                      ),
                                      pw.Row(
                                          children: [
                                            pw.Expanded(
                                                flex:2,
                                                child: pw.Center(
                                                  child:  pw.Directionality(
                                                      textDirection: pw.TextDirection.rtl,


                                                      child: pw.Text(
                                                          textAlign:pw.TextAlign.left,

                                                          "${widget.nom_client}",style: pw.TextStyle(
                                                        fontSize: 10,


                                                      ))

                                                  ),
                                                )
                                            ),
                                            pw.Expanded(
                                              child:  pw.Directionality(
                                                  textDirection: pw.TextDirection.rtl,


                                                  child: pw.Text(
                                                      textAlign: pw.TextAlign.left,

                                                      "  الإسم :   ",style: pw.TextStyle(
                                                    fontSize: 10,


                                                  ))

                                              ),
                                            )
                                          ]
                                      ),
                                      pw.Row(
                                          children: [
                                            pw.Expanded(
                                                flex:2,
                                                child:  pw.Center(
                                                  child: pw.Directionality(
                                                      textDirection: pw.TextDirection.rtl,


                                                      child: pw.Text(
                                                          textAlign: pw.TextAlign.left,

                                                          "${widget.adrasse_client}",style: pw.TextStyle(
                                                        fontSize: 10,


                                                      ))

                                                  ),
                                                )
                                            ),
                                            pw.Expanded(child:   pw.Directionality(
                                                textDirection: pw.TextDirection.rtl,


                                                child: pw.Text(
                                                    textAlign: pw.TextAlign.left,

                                                    "  العنوان:    ",style: pw.TextStyle(
                                                  fontSize: 10,


                                                ))

                                            ),)
                                          ]
                                      ),
                                      pw.Row(
                                          children: [
                                            pw.Expanded(
                                                flex:2,
                                                child: pw.Center(
                                                  child: pw.Directionality(
                                                      textDirection: pw.TextDirection.rtl,


                                                      child: pw.Text(
                                                          textAlign: pw.TextAlign.left,

                                                          "${widget.telephone_client}",style: pw.TextStyle(
                                                        fontSize: 10,


                                                      ))

                                                  ),
                                                )
                                            ),
                                            pw.Expanded(
                                              child:  pw  .Directionality(
                                                  textDirection: pw.TextDirection.rtl,


                                                  child: pw.Text(
                                                      textAlign: pw.TextAlign.left,

                                                      "  ر. الهاتف:",style: pw.TextStyle(
                                                    fontSize: 10,


                                                  ))

                                              ),
                                            )
                                          ]
                                      ),
                                      pw.SizedBox(
                                          height: 15
                                      ),
                                      pw.Container(

                                        decoration: pw.BoxDecoration(
                                          borderRadius: pw.BorderRadius.all(pw.Radius.circular(8)),
                                          color: PdfColor.fromHex("#000000"),
                                        ),
                                        child:pw  .Directionality(
                                            textDirection: pw.TextDirection.rtl,


                                            child: pw.Text(
                                                textAlign: pw.TextAlign.left,

                                                "قسيمة المشتري",style: pw.TextStyle(
                                              fontSize: 15,
                                              color:PdfColor.fromHex("#eeeeee"),



                                            ))

                                        ),
                                      )
                                    ]
                                )
                              ]
                          ),
                          

                  ),
                  pw.SizedBox(
                      width: 3
                  ),


                ]
              )
            ]
          );
        },
      ),
    );

    return pdf.save();
  }

}
