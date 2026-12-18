import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';


import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_typeahead/flutter_typeahead.dart';
import 'package:quickcounts/all/opiration/codebarrrr.dart';

import 'package:pdf/pdf.dart';
import 'package:printing/printing.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:quickcounts/all/historique/testcridi.dart';

import 'package:quickcounts/inscri/enter.dart';

import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:pdf/widgets.dart' as pw;

import 'package:quickcounts/inscri/numiro.dart';

import '../../inscri/TICKETBOUTIQUE.dart';
class cridi extends StatefulWidget {
  var testtt;
  cridi(this.testtt, {Key? key}) : super(key: key);

  @override
  _cridiState createState() => _cridiState();
}

class _cridiState extends State<cridi> {
  @override

  Future gedata()async{
    var response= await http.get(Uri.parse("http://localhost/jam3iya/crid1.php"));
    var responsebody= jsonDecode(response.body);
    test=responsebody;
    return responsebody;
  }
  late List recupiration = [];
  var all2 = 0.0;
  var cridi2 = 0.0;
  Future addata(var text1,text2,text3,text4,text5) async {

    var response = await http.post(Uri.parse("http://localhost/jam3iya/advente.php"), body: {
      "id": text5,
      "nomproduit": text1,
      "prixg": text2,
      "prixt":text3,
      "priixbini": text4,
      "time": DateFormat.yMMMEd().format(DateTime.now())
    });
  }
  addd(){
    while(i<=test.length-1){
      if(test[i]["date"]==text1.text) {
        print(test[i]);
        print(i);
        print(test.length);
        text1.clear();
      }
      i++;

    }
  }
  Future cri(nom,cridi) async {
    var response = await http.post(Uri.parse("http://localhost/jam3iya/cridi2.php"), body: {
      "nom": nom,
      "cridi":cridi,

    });
  }
  var ventetest = 0;
  Future cri2(nom) async {
    var response = await http.post(Uri.parse("http://localhost/jam3iya/cridi3.php"), body: {
      "nom": nom,


    });
  }
  Future addataa(var text1, text2, text3, text4, text5, text6, text7, text8, text9,text10,text11,text12,text13,text14,text15,text16) async {
    var response = await http
        .post(Uri.parse("http://localhost/jam3iya/advente.php"), body: {
      "id": text5,
      "nomproduit": text1,
      "prixg": text2,
      "prixt": text3,
      "priixbini": text4,
      "codebar": text6,
      "time": DateFormat.yMMMEd().format(DateTime.now()),
      "unm": (int.parse(text7) *
          int.parse('${DateTime.now().minute}') *
          int.parse('${DateTime.now().year}') *
          int.parse('${DateTime.now().day}') *
          int.parse("${DateFormat("MM").format(DateTime.now())}"))
          .toString(),
      "user": text8,
      "taille": text9,
      "numbon":text10,
      "verssement":text11,
      "cridi":text12,
      "retour":text13,
      "qt":text13,
      "prixg2":text15,
      "priixbini2":text16,

    }).then((value) {
      print("oki jai engistrai");
      print("55555");
      print(text1);
      print(text2);
      print(text3);
      print(text5);
      print(text6);
      print("555555");
    });
    print("222222222222");
    print(text1);
    print(text2);
    print(text3);
    print(text5);
    print(text6);
    print("222222222222");
  }

  TextEditingController text33 = TextEditingController();
  TextEditingController text55 = TextEditingController();
  TextEditingController text44 = TextEditingController();
  late List element=[];
  late List testt;
  var indexe;
  late List testtt=[];
  var userb;
  var boutique;

  getboutique()async{
    SharedPreferences boutiquee= await SharedPreferences.getInstance() ;
    boutique=boutiquee.getString("boutique");
    print("ssssssss$boutique");
  }
  double alphaa=100;
  var bluee=12;
  var greeen=142;
  var reed=240;
  var langage2;
  getall()async{
    SharedPreferences aplpha= await SharedPreferences.getInstance() ;
    SharedPreferences langage = await SharedPreferences.getInstance();
    setState(() {
      alphaa=aplpha.getDouble("alpha")!;
      print(alphaa);

      bluee=aplpha.getInt("blue")!;
      print(bluee);
      reed=aplpha.getInt("red")!;
      print(reed);
      greeen=aplpha.getInt("green")!;
      print(greeen);
      langage2=langage.getString("langage");
      print(langage2);
    });
  }
  void initState() {
    gedata().then((value) {

    });

    gedataaa();
    getboutique();
    getall();
    getmotdepass();


   ;
    print("------------");
    print(nom_de_produit);



    // TODO: implement initState
    super.initState();
  }
  late List  nom_de_produit=[];
  late List element2=[] ;
  late List test=[];
  var i=0;
  int j=0;
  Future data()async{
    element2=nom_de_produit;

    return element2;
  }
  Future gedataaa()async{

    var response= await http.get(Uri.parse("http://localhost/jam3iya/crid1.php"));
    var responsebody= jsonDecode(response.body);
    testtt=responsebody;


   setState(() {
     somme();

   });
    return responsebody;
  }
  var all=0.0;
  var versement1=0.0;
  var alll=0.0;
  var versement=0.0;
  var total=0;
  var nom="";
  var prenom="";
  var telephone="";
  var cridito=0;
  var telephonee;
  var fb;
  var logd;
  var user;
  TextEditingController ventedetale = TextEditingController();

  getmotdepass() async {
    SharedPreferences mot = await SharedPreferences.getInstance();
    telephonee = mot.getString("telephone");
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
    SharedPreferences lit = await SharedPreferences.getInstance();
    typeboytique = lit.getString("typedeboutique")!;
    print("le type de boutique est: $typeboytique");



  }
  late List cridilist = [];
  var name2;
  var typeboytique;
  var versemment3 = 0.0;
  Future recupecridi(text1) async {
    for (var z = 0; z <= cridilist.length - 1; z++) {
      try {
        if (cridilist[z]["numbon"] == text1) {
          //MACHE YOUDKHALE
          name2 = cridilist[z]["nom"];
          print("list  ${cridilist[z]}");

          cridi2 = (double.parse(cridilist[z]["prixt"]) -
              double.parse(cridilist[z]["cridii"])) +
              cridi2;

          versemment3 = double.parse(cridilist[z]["cridii"]) + versemment3;
        }
      } on Exception catch (e) {
        print(e);
      }

      //;

    }
    print("sssssssss${cridi2}");
    print("sssssssss${versemment3}");
    print(versemment3);
  }
  somme(){
   for(var i=0;i<=testtt.length-1;i++){
     all=all+(double.parse(testtt[i]["prixt"])-double.parse(testtt[i]["cridii"]));
     versement1= versement1+double.parse(testtt[i]["cridii"]);
   }


   print(all);
  }
  final _formkey=GlobalKey<FormState>();
  printfiche_de_vente()async{
    await Printing.layoutPdf(onLayout: (format)=> _generatePdf(format, boutique, alll, element2, "${DateTime.now().year}/${DateTime.now().month}/${DateTime.now().day}", num, fb, telephonee, logd, user));
  }
  Future getallcridit()async{
    element2.clear();
    alll=0;
    versement=0;
    for(var i=0;i<=testtt.length-1;i++){
    if(int.parse(testtt[i]["prixt"])>int.parse(testtt[i]["cridii"])){
      alll=alll+(int.parse(testtt[i]["prixt"])-int.parse(testtt[i]["cridii"]));
      versement=versement+int.parse(testtt[i]["cridii"]);
      element2.add(testtt[i]);
    }
    }
  }
  int? sort_index;
  bool isAscending= false;
  printfiche_de_vente2()async{
    await Printing.layoutPdf(onLayout: (format)=> _generatePdf(format, boutique, alll , element2, "${DateTime.now().year}/${DateTime.now().month}/${DateTime.now().day}", num, fb, telephone, logd, user));
  }
  void onSort(int columnindex ,bool ascending){
    if(columnindex ==0){

    }
    setState(() {
      this.sort_index=columnindex;
      this.isAscending=ascending;
    });

  }
  late List fil=[];
  late List persone=[];

  var all3=0.0;
  var versemment2=0.0;
  /*Future presone_cridi()async{
  setState(() {
    print(test);
    fil.clear();
    persone.clear();
    all3=0.0;
    versemment2=0.0;
    for(var i=0;i<=test.length-1;i++){
      if( fil.isEmpty){
        fil.add(test[i]);
        persone.add(test[i]["nom"]);
        print("list de ccridi ${test[i]["nom"]}");
      }else if (persone.contains(test[i]["nom"])==false) {
        fil.add(test[i]);
        persone.add(test[i]["nom"]);
      }
    }
    for(var i=0;i<=fil.length-1;i++){
      all3=0.0;
      versemment2=0.0;
      for(var j=0;j<=test.length-1;j++){
        if(test[j]["nom"]==fil[i]["nom"]){
          all3=all3+(double.parse(test[j]["prixt"]));
          versemment2=versemment2+(double.parse(test[j]["cridii"]));
        }
      }
      print(versemment2);
      print(all3);


     setState(() {

       fil[i]["prixt"]=all3.toString();
       fil[i]["cridii"]=versemment2.toString();
       tzst
     });

     print(test);


    }


  });

  }*/
  Future<Uint8List> _generatePdf(PdfPageFormat format, String title, double cridit,List fiche,var date,num,fb,telephone,log,use) async {
    final pdf = pw.Document(version: PdfVersion.pdf_1_5, compress: true);

    print(fiche);
    pdf.addPage(
      pw.Page(

        pageFormat:PdfPageFormat.a4,

        margin: pw.EdgeInsets.all(20),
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
                      height:50,
                      width: 50,
                      child:pw.BarcodeWidget(
                        color: PdfColor.fromHex("#000000"),
                        barcode: pw.Barcode.qrCode(),
                        data: "$fb",

                      ),
                    ),
                    pw.Column(
                      children: [
                        pw.Row(
                            children: [
                              pw.Text("Telephone:  ",style:  pw.TextStyle(
                                  fontSize: 12
                              ),),
                              pw.Text("$telephonee",style:  pw.TextStyle(
                                  fontSize: 12
                              ),)
                            ]
                        ),
                        pw.Row(
                            children: [
                              pw.Text("Boutique:  ",style:  pw.TextStyle(
                                  fontSize: 12
                              ),),
                              pw.Text("$title",style:  pw.TextStyle(
                                  fontSize: 12
                              ),)
                            ]
                        ),
                        pw.Row(
                            children: [
                              pw.Text("Vendeur:  ",style:  pw.TextStyle(
                                  fontSize: 12
                              ),),
                              pw.Text("$use",style:  pw.TextStyle(
                                  fontSize: 12
                              ),)
                            ]
                        ),
                        pw.Text( "Date:${DateTime.now().year}/${DateTime.now().month}/${DateTime.now().day}",style:  pw.TextStyle(
                            fontSize: 12
                        ),),
                      ],
                    )
                  ]
              ),





              pw.SizedBox(height: 5),
              pw.Text("-- FICHE DE Crédit--", style: pw.TextStyle(fontSize: 13)),
              pw.SizedBox(height: 5),
              pw.Center(
                child: pw.Row(
                  children: [
                    pw.Expanded( flex: 1,child:  pw.Center(
                      child:  pw.Text("Nom Du Client:",style:  pw.TextStyle(
                          fontSize: 12
                      ),),
                    )),
                    pw.Expanded( flex: 1,child:  pw.Center(
                      child:  pw.Text("Produit:",style:  pw.TextStyle(
                          fontSize: 12
                      ),),
                    )),
                    pw.Expanded(
                        flex: 1,
                        child:  pw.Center(
                          child:  pw.Text("Prix:",style:  pw.TextStyle(
                              fontSize: 12
                          ),),
                        )),
                    pw.Expanded(
                        flex: 1,
                        child:  pw.Center(
                          child:  pw.Text("Versment:",style:  pw.TextStyle(
                              fontSize: 12
                          ),),
                        )),
                    pw.Expanded(
                        flex: 1,
                        child:  pw.Center(
                          child:  pw.Text("Crédit:",style:  pw.TextStyle(
                              fontSize:12
                          ),),
                        )),
                    pw.Expanded( flex: 1,child:  pw.Center(
                      child:  pw.Text("Date du Crédit:",style:  pw.TextStyle(
                          fontSize: 12
                      ),),
                    )),
                    pw.Expanded(
                        flex: 1,
                        child:  pw.Center(
                          child:  pw.Text("Date du péimont:",style:  pw.TextStyle(
                              fontSize: 12
                          ),),
                        )),

                  ],
                ),
              ),
              pw.Divider(

              ),

              pw.Center(
                  child: pw.Container(
                      margin: pw.EdgeInsets.all(0),



                      // Change as per your requirement


                      child: pw.Center(
                          child: pw.ListView.builder(
                              itemCount: fiche.length,
                              itemBuilder: (context, i) {
                                var r=1;
                                return pw.Column(
                                    children: [
                                      pw.Container(

                                          child: pw.Row(children: [

                                            pw.Expanded(
                                                child: pw.Center(child:  pw.Text("${(fiche[i]['telephone'])}",style: pw.TextStyle(fontSize: 9))),
                                                flex: 1
                                            ) ,

                                            pw.Expanded(
                                                child: pw.Center(child:  pw.Text("${(fiche[i]['nomproduit'])}",style: pw.TextStyle(fontSize: 9))),
                                                flex: 1
                                            ) ,
                                            pw.Expanded(
                                                child: pw.Center(child:  pw.Text("${(fiche[i]['prixt'])}",style: pw.TextStyle(fontSize: 9))),
                                                flex: 1
                                            ) ,

                                            pw.Expanded(

                                                child:   pw.Center(child: pw.Text("${fiche[i]['cridii']} ",style: pw.TextStyle(fontSize: 9))),
                                                flex: 1
                                            ),
                                            pw.Expanded(
                                                child:  pw.Center(child:  pw.Text("${int.parse(fiche[i]['prixt'])-int.parse(fiche[i]['cridii'])} ",style: pw.TextStyle(fontSize: 9)),),
                                                flex: 1
                                            ),
                                            pw.Expanded(

                                                child:  pw.Center(child:  pw.Text("${fiche[i]['date']} ",style: pw.TextStyle(fontSize: 9))),
                                                flex: 1
                                            ),
                                            pw.Expanded(

                                                child:  pw.Center(child:  pw.Text("${fiche[i]['datecridi']} ",style: pw.TextStyle(fontSize: 9))),
                                                flex: 1
                                            ),




                                          ])),
                                      pw.Divider(),
                                    ]
                                );
                              })
                      ))),
              pw.Divider(),
              pw.Row(
                children: [

                  pw.Expanded(
                      flex: 1,
                      child:  pw.Center(
                        child:  pw.Text("Crédit:$alll DA:",style:  pw.TextStyle(
                            fontSize: 12
                        ),),
                      )),
                  pw.Expanded(
                      flex: 1,
                      child:  pw.Center(
                        child:  pw.Text("Versement:$alll DA:",style:  pw.TextStyle(
                            fontSize: 12
                        ),),
                      )),



                ],
              ),
              pw.Divider(),


              pw.SizedBox(height: 1),

              pw.Text(
                  "----------------------",
                  style: pw.TextStyle(fontSize: 20)),


              pw.SizedBox(height: 1),


              pw.Row(
                  children: [
                    pw.SizedBox(width: 1),

                    pw.Column(
                        children: [

                          pw.Container(
                            padding: pw.EdgeInsets.only(left: 210),
                            child:  pw.Text(" SDB_INFO : 0675141568 ", style: pw.TextStyle(fontSize: 13)),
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

  TextEditingController text1=TextEditingController();


  @override
  Widget build(BuildContext context) {
    return Scaffold(

      endDrawer: Container(
        width: MediaQuery.of(context).size.width*0.6,

      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              children: [


                Container(
                  color: Colors.black54,

                  height: MediaQuery.of(context).size.height*0.9,
                  margin: EdgeInsets.only(left: MediaQuery.of(context).size.width*0.002),
                  child:  Card(

                      elevation: 10,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.all(Radius.circular(20))
                      ),
                      child:  Column(
                        children: [
                          SizedBox(
                            height: MediaQuery.of(context).size.height*0.03,
                          ),

                          Center(
                            child: Row(
                              children: [
                                Row(
                                  children: [
                                    CircleAvatar(
                                      backgroundColor: Colors.deepOrange,
                                      radius: MediaQuery.of(context).size.width * 0.017,
                                      backgroundImage: AssetImage("image/homme.png"),
                                    ),

                                    Text(
                                      langage2=="Francer"?"le nom et prenom: $nom":"   الإسم اللقب:$nom" ,
                                      style: TextStyle(fontSize: 20,
                                      ),
                                    ),
                                    SizedBox(
                                      width: MediaQuery.of(context).size.width*0.01,
                                    ),




                                  ],
                                ),

                                Container(
                                  width: MediaQuery.of(context).size.width*0.25 ,
                                  child: Container(
                                    width: MediaQuery.of(context).size.width*0.25 ,
                                    child: Center(
                                      child:Form(
                                        key: _formkey, child:TypeAheadField<users>(


                                        textFieldConfiguration: TextFieldConfiguration(
                                            decoration: InputDecoration(
                                                border: const OutlineInputBorder(),
                                                prefixIcon: const Icon(Icons.search),
                                                hintText: langage2=="Francer"?"le nom et prenom":"الإسم اللقب"
                                            )
                                        ),

                                        suggestionsCallback:userDatasa.getuser ,
                                        itemBuilder: (context,users? suggestion){
                                          final user=suggestion!;
                                          return ListTile(
                                            title: Row(
                                              children: [
                                                Text("nom:${user.name}   "),

                                              ],
                                            ),
                                            subtitle: Text(user.name),

                                          );
                                        },
                                        onSuggestionSelected: (users? suggestion){
                                          final user=suggestion!;

                                          setState(() {
                                            gedata();
                                            alll=0;
                                            all=0;
                                            versement=0;
                                            versement1=0;
                                            somme();
                                            fil.clear();
                                            nom_de_produit.clear();
                                            setState(() {
                                              for(var i=0;i<=test.length-1;i++){

                                                if(test[i]["nom"]==user.name){
                                                  alll=alll+(double.parse(test[i]["prixt"])-double.parse(test[i]["cridii"]));
                                                  versement=versement+(double.parse(test[i]["cridii"]));
                                                  print(test[i]);
                                                  nom_de_produit.add(test[i]);

                                                }
                                              }
                                            });
                                            setState(() {
                                              nom=nom_de_produit[nom_de_produit.length-1]["nom"];

                                            });



                                          });

                                        },

                                      ) ,
                                      ),

                                    ),

                                  ),

                                ),


                                SizedBox(
                                  width: MediaQuery.of(context).size.width*0.02,
                                ),
                                Container(
                                  width: MediaQuery.of(context).size.width*0.08,
                                  height: MediaQuery.of(context).size.height*0.06,
                                  child: ElevatedButton(

                                    child:Row(
                                      children: [
                                        Icon(Icons.print,color:Colors.white),
                                        Text(langage2=="Francer"?" Print":"طباعة" ,style: TextStyle(
                                          color:Colors.white,
                                          fontSize: 17,
                                        ),),
                                      ],
                                    ),
                                    onPressed: (){
                                      /* showDialog(context: context, builder:(_)=>AlertDialog(
                                          content:  facture(boutique, prixtotal,  element2,  all,prixbene,prixgros,verssement,retour),
                                        ));*/
                                      setState((){
                                        printfiche_de_vente();
                                      });

                                    },
                                  ),
                                ),
                                SizedBox(
                                  width: MediaQuery.of(context).size.width*0.02,
                                ),
                                Container(
                                  width: MediaQuery.of(context).size.width*0.12,
                                  height: MediaQuery.of(context).size.height*0.06,
                                  child:ElevatedButton(

                                    child:Row(
                                      children: [
                                        Icon(Icons.print,color:Colors.white),
                                        Text(langage2=="Francer"?" imprimer tout":"طباعة الكل" ,style: TextStyle(
                                          color:Colors.white,
                                          fontSize: 17,
                                        ),),
                                      ],
                                    ),
                                    onPressed: (){
                                      /* showDialog(context: context, builder:(_)=>AlertDialog(
                                          content:  facture(boutique, prixtotal,  element2,  all,prixbene,prixgros,verssement,retour),
                                        ));*/
                                      setState((){
                                        getallcridit().then((value){
                                          printfiche_de_vente();
                                        });
                                      });

                                    },
                                  ),
                                )

                              ],
                            ),
                          ),



                          SizedBox(
                            height: MediaQuery.of(context).size.height*0.03,
                          ),
                          Card(


                            child: SingleChildScrollView(
                              child: Column(
                                children: [

                                 Column(
                                   children: [
                                     StreamBuilder(
                                       stream: Stream.fromFuture(Future(() {
                                         return data();
                                       })),
                                       builder: (context, snapshot) {
                                         if (nom_de_produit.isEmpty) {
                                           return SingleChildScrollView(
                                             child: Container(
                                               margin: EdgeInsets.all(0),

                                               height:MediaQuery.of(context).size.height*0.55,
                                               child: SingleChildScrollView(
                                                 child: Container(
                                                   height:MediaQuery.of(context).size.height*0.55,
                                                   child: DataTable(
                                                       columnSpacing: 0,
                                                       headingRowHeight: 30,
                                                       dataRowHeight: 38,
                                                       horizontalMargin: 0,
                                                        
                                                       headingRowColor: MaterialStateProperty.all(Color.fromRGBO(reed, greeen, bluee, 180)),
                                                       dividerThickness: 2,


                                                       //showBottomBorder: true
                                                       sortAscending: false,



                                                       columns: [
                                                         DataColumn(

                                                           label:  Container(


                                                             child: Center(
                                                               child: Text(langage2=="Francer"?"le nom ":" الإسم واللقب",style: TextStyle(
                                                                   fontSize: 18
                                                               ),),
                                                             ),
                                                             width: double.infinity,

                                                           ),
                                                           numeric: true,
                                                           onSort: onSort,



                                                         ),


                                                         DataColumn(
                                                           label:  Container(

                                                             child: Center(
                                                               child: Text(langage2=="Francer"?"Prix:":"السعر",style: TextStyle(
                                                                   fontSize:18
                                                               ),),
                                                             ),
                                                           ),
                                                           onSort: onSort,
                                                         ),
                                                         DataColumn(
                                                           label: Container(

                                                             child: Center(
                                                               child: Text(langage2=="Francer"?"Versement":"الدفع",style: TextStyle(
                                                                   fontSize: 18
                                                               ),),
                                                             ),

                                                           ),
                                                           numeric: true,
                                                           onSort: onSort,
                                                         ),
                                                         DataColumn(
                                                           label: Container(

                                                             child: Center(
                                                               child: Text(langage2=="Francer"?"Crèdit:":"الديون",style: TextStyle(
                                                                   fontSize:18
                                                               ),),
                                                             ),
                                                           ),
                                                           numeric: true,
                                                           onSort: onSort,
                                                         ),
                                                         DataColumn(
                                                           label: Container(

                                                             child: Center(
                                                               child: Text(langage2=="Francer"?"D/péimont:":"تاريخ.دفع",style: TextStyle(
                                                                   fontSize: 18
                                                               ),),
                                                             ),
                                                           ),
                                                           numeric: true,
                                                           onSort: onSort,
                                                         ),
                                                         DataColumn(
                                                           label:  Container(

                                                             child: Center(
                                                               child: Text(langage2=="Francer"?"D/Crèdit:":"تاريخ الديون",style: TextStyle(
                                                                   fontSize: 18
                                                               ),),
                                                             ),
                                                           ),
                                                           numeric: true,
                                                           onSort: onSort,
                                                         ),


                                                       ],
                                                       rows: List<DataRow>.generate(
                                                          test.length, (index) => DataRow(


                                                           onSelectChanged: (b){


                                                           },

                                                           cells: [
                                                             DataCell(
                                                               Center(
                                                                 child: Text((test[index]['nom']).toString(),style: TextStyle(
                                                                     fontSize: 15,
                                                                     fontWeight: FontWeight.w500,
                                                                     color: Colors.black
                                                                 ),),
                                                               ),

                                                             ),



                                                             DataCell(Center(
                                                               child: Text((double.parse(test[index]['prixt'])).toString() ,style: TextStyle(
                                                                   fontSize: 15,
                                                                   fontWeight: FontWeight.w500,
                                                                   color: Colors.black
                                                               ),),
                                                             )),
                                                             DataCell(Center(
                                                               child: Text((double.parse(test[index]['cridii'])).toString() ,style: TextStyle(
                                                                   fontSize: 15,
                                                                   fontWeight: FontWeight.w500,
                                                                   color: Colors.black
                                                               ),),
                                                             )),
                                                             DataCell(Container(

                                                               child: Center(
                                                                 child: Text("${double.parse(test[index]['prixt'])-double.parse(test[index]['cridii'])}",style: TextStyle(
                                                                   fontSize: MediaQuery.of(context).size.width*0.013,
                                                                 ),),
                                                               ),
                                                               color:test[index]['prixt']==test[index]['cridii']?Colors.green:Colors.red ,
                                                             ),),
                                                             DataCell(Center(
                                                               child: Text("${test[index]['datecridi']}",style: TextStyle(
                                                                   fontSize: 15,
                                                                   fontWeight: FontWeight.w500,
                                                                   color: Colors.black
                                                               ),),
                                                             ),),
                                                             DataCell(Center(
                                                               child: Text("${test[index]['date']}",style: TextStyle(
                                                                   fontSize: 15,
                                                                   fontWeight: FontWeight.w500,
                                                                   color: Colors.black
                                                               ),),
                                                             )),



                                                           ])))
                                                 ),
                                               ),
                                             ),
                                           );
                                         }
                                         return SingleChildScrollView(
                                           child: Container(
                                             margin: EdgeInsets.all(0),

                                             height:MediaQuery.of(context).size.height*0.55,
                                             child: SingleChildScrollView(
                                               child: Container(
                                                 height:MediaQuery.of(context).size.height*0.55,
                                                 child: DataTable(
                                                     columnSpacing: 0,
                                                     headingRowHeight: 30,
                                                     dataRowHeight: 38,
                                                     horizontalMargin: 0,

                                                     headingRowColor: MaterialStateProperty.all(Color.fromRGBO(reed, greeen, bluee, 180)),
                                                     dividerThickness: 2,


                                                     //showBottomBorder: true
                                                     sortAscending: false,



                                                     columns: [
                                                       DataColumn(

                                                         label:  Container(


                                                           child: Center(
                                                             child: Text(langage2=="Francer"?"le nom ":" الإسم واللقب",style: TextStyle(
                                                                 fontSize: 18
                                                             ),),
                                                           ),
                                                           width: double.infinity,

                                                         ),
                                                         numeric: true,
                                                         onSort: onSort,



                                                       ),


                                                       DataColumn(
                                                         label:  Container(

                                                           child: Center(
                                                             child: Text(langage2=="Francer"?"Prix:":"السعر",style: TextStyle(
                                                                 fontSize:18
                                                             ),),
                                                           ),
                                                         ),
                                                         onSort: onSort,
                                                       ),
                                                       DataColumn(
                                                         label: Container(

                                                           child: Center(
                                                             child: Text(langage2=="Francer"?"Versement":"الدفع",style: TextStyle(
                                                                 fontSize: 18
                                                             ),),
                                                           ),

                                                         ),
                                                         numeric: true,
                                                         onSort: onSort,
                                                       ),
                                                       DataColumn(
                                                         label: Container(

                                                           child: Center(
                                                             child: Text(langage2=="Francer"?"Crèdit:":"الديون",style: TextStyle(
                                                                 fontSize:18
                                                             ),),
                                                           ),
                                                         ),
                                                         numeric: true,
                                                         onSort: onSort,
                                                       ),
                                                       DataColumn(
                                                         label: Container(

                                                           child: Center(
                                                             child: Text(langage2=="Francer"?"D/péimont:":"تاريخ.دفع",style: TextStyle(
                                                                 fontSize: 18
                                                             ),),
                                                           ),
                                                         ),
                                                         numeric: true,
                                                         onSort: onSort,
                                                       ),
                                                       DataColumn(
                                                         label:  Container(

                                                           child: Center(
                                                             child: Text(langage2=="Francer"?"D/Crèdit:":"تاريخ الديون",style: TextStyle(
                                                                 fontSize: 18
                                                             ),),
                                                           ),
                                                         ),
                                                         numeric: true,
                                                         onSort: onSort,
                                                       ),
                                                       DataColumn(
                                                         label:  Container(

                                                           child: Center(
                                                             child: Text(langage2=="Francer"?"Paramaitre:":"الخصائص",style: TextStyle(
                                                                 fontSize: 18
                                                             ),),
                                                           ),
                                                         ),
                                                         numeric: true,
                                                         onSort: onSort,
                                                       ),


                                                     ],
                                                     rows: List<DataRow>.generate(
                                                         nom_de_produit.length, (index) => DataRow(


                                                         onSelectChanged: (b){


                                                         },

                                                         cells: [
                                                           DataCell(
                                                             Center(
                                                               child: Text((nom_de_produit[index]['nom']).toString(),style: TextStyle(
                                                                   fontSize: 15,
                                                                   fontWeight: FontWeight.w500,
                                                                   color: Colors.black
                                                               ),),
                                                             ),

                                                           ),

                                                           DataCell(Center(
                                                             child: Text((double.parse(nom_de_produit[index]['prixt'])).toString() ,style: TextStyle(
                                                                 fontSize: 15,
                                                                 fontWeight: FontWeight.w500,
                                                                 color: Colors.black
                                                             ),),
                                                           )),
                                                           DataCell(Center(
                                                             child: Text((double.parse(nom_de_produit[index]['cridii'])).toString() ,style: TextStyle(
                                                                 fontSize: 15,
                                                                 fontWeight: FontWeight.w500,
                                                                 color: Colors.black
                                                             ),),
                                                           )),
                                                           DataCell(Container(

                                                             child: Center(
                                                               child: Text("${double.parse(nom_de_produit[index]['prixt'])-double.parse(nom_de_produit[index]['cridii'])}",style: TextStyle(
                                                                 fontSize: MediaQuery.of(context).size.width*0.013,
                                                               ),),
                                                             ),
                                                             color:nom_de_produit[index]['prixt']==nom_de_produit[index]['cridii']?Colors.green:Colors.red ,
                                                           ),),
                                                           DataCell(Center(
                                                             child: Text("${nom_de_produit[index]['datecridi']}",style: TextStyle(
                                                                 fontSize: 15,
                                                                 fontWeight: FontWeight.w500,
                                                                 color: Colors.black
                                                             ),),
                                                           ),),
                                                           DataCell(Center(
                                                             child: Text("${nom_de_produit[index]['date']}",style: TextStyle(
                                                                 fontSize: 15,
                                                                 fontWeight: FontWeight.w500,
                                                                 color: Colors.black
                                                             ),),
                                                           )),

                                                           DataCell(PopupMenuButton(
                                                             itemBuilder:(context)=> [
                                                               PopupMenuItem(

                                                                   child:  Row(
                                                                     children: [
                                                                       InkWell(
                                                                         child: Row(
                                                                           children: [
                                                                             Icon(
                                                                               Icons.money,
                                                                               color: Colors.green,
                                                                             ),
                                                                             Text(langage2=="Francer"?"Peimont de Crèdit:":"تسديد الديون"),
                                                                           ],
                                                                         ),
                                                                         onTap:() {
                                                                           text33.text=(nom_de_produit[index]['id']).toString();
                                                                           cridito= int.parse(nom_de_produit[index]['cridii']);
                                                                           indexe=i;
                                                                           print(indexe);
                                                                           showDialog(context: context, builder:(_)=>AlertDialog(
                                                                             content: Container(
                                                                               child: Column(
                                                                                 children: [
                                                                                   TextFormField(
                                                                                     controller: text33,
                                                                                     enabled: false,
                                                                                     decoration: InputDecoration(
                                                                                       focusColor: Colors.red,
                                                                                       fillColor: Colors.red,
                                                                                       icon: Icon(
                                                                                         Icons.monetization_on_sharp,
                                                                                       ),
                                                                                       border: OutlineInputBorder(
                                                                                         borderRadius: BorderRadius.all(
                                                                                           Radius.circular(7),
                                                                                         ),
                                                                                       ),
                                                                                       hoverColor: Colors.red,
                                                                                       hintText:langage2=="Farncer"? "id de cridi":"معرف الديون",
                                                                                       helperText: langage2=="Farncer"? "id de cridi":"معرف الديون",
                                                                                       labelText: langage2=="Farncer"? "id de cridi":"معرف الديون",
                                                                                     ),
                                                                                   ),
                                                                                   TextFormField(
                                                                                     controller: text44,
                                                                                     decoration: InputDecoration(
                                                                                       focusColor: Colors.red,
                                                                                       fillColor: Colors.red,
                                                                                       icon: Icon(
                                                                                         Icons.monetization_on_sharp,
                                                                                       ),
                                                                                       border: OutlineInputBorder(
                                                                                         borderRadius: BorderRadius.all(
                                                                                           Radius.circular(7),
                                                                                         ),
                                                                                       ),
                                                                                       hoverColor: Colors.red,
                                                                                       hintText: langage2=="Francer"?"Versement":"المبلغ الدفع",
                                                                                       helperText: langage2=="Francer"?"Versement":"المبلغ الدفع",
                                                                                       labelText: langage2=="Francer"?"Versement":"المبلغ الدفع",
                                                                                     ),
                                                                                   ),
                                                                                 ],
                                                                               ),
                                                                             ),
                                                                             actions: [
                                                                               CupertinoButton(child: Text("OK"),color: Colors.red ,onPressed: (){
                                                                                 setState(() {
                                                                                   gedata();
                                                                                   cri(text33.text,(int.parse(text44.text)+cridito).toString()).then((value) {
                                                                                     print("jes suis $j j");
                                                                                     print("je suis $user");
                                                                                     print("je suis ${text44.text}");
                                                                                     addataa("Verrsement", "0", "0", "0", "Verrsement"," 0", (j + 1).toString(),user, "null","0012457545421",text44.text,"0","0","1","0","0").then((value) {
                                                                                       element2[indexe]['cridii']=(int.parse(text44.text)+cridito).toString();
                                                                                       text33.clear();
                                                                                       text44.clear();

                                                                                       Navigator.pop(context);

                                                                                     });
                                                                                     for(var i=0;i<=test.length-1;i++){
                                                                                       if(test[i]["id"]==text33.text){
                                                                                         if(test[i]["prixt"]==text44.text){
                                                                                           setState(() {
                                                                                             addata(0, test[i]["nomproduit"], test[i]["prixg"], test[i]["prixt"], test[i]["prixbene"]).then((value) {
                                                                                               print("sssssss");
                                                                                               cri2(text33.text);


                                                                                             });
                                                                                           });
                                                                                           text33.clear();
                                                                                           text44.clear();
                                                                                           Navigator.pop(context);
                                                                                         }

                                                                                       }
                                                                                     }

                                                                                   });





                                                                                 });
                                                                               }),
                                                                               CupertinoButton(child: Text("anuler"),color: Colors.indigo ,onPressed: (){
                                                                                 text33.clear();
                                                                                 text44.clear();
                                                                                 Navigator.pop(context);
                                                                               })
                                                                             ],
                                                                           ));

                                                                         },
                                                                       )

                                                                      /* IconButton(
                                                                         icon: Icon(
                                                                           Icons.money,
                                                                           color: Colors.green,
                                                                         ),
                                                                         onPressed: () {
                                                                         text33.text=(nom_de_produit[index]['id']).toString();
                                                                         cridito= int.parse(nom_de_produit[index]['cridii']);
                                                                         indexe=i;
                                                                         print(indexe);
                                                                         showDialog(context: context, builder:(_)=>AlertDialog(
                                                                           content: Container(
                                                                             child: Column(
                                                                               children: [
                                                                                 TextFormField(
                                                                                   controller: text33,
                                                                                   enabled: false,
                                                                                   decoration: InputDecoration(
                                                                                     focusColor: Colors.red,
                                                                                     fillColor: Colors.red,
                                                                                     icon: Icon(
                                                                                       Icons.monetization_on_sharp,
                                                                                     ),
                                                                                     border: OutlineInputBorder(
                                                                                       borderRadius: BorderRadius.all(
                                                                                         Radius.circular(7),
                                                                                       ),
                                                                                     ),
                                                                                     hoverColor: Colors.red,
                                                                                     hintText:langage2=="Farncer"? "id de cridi":"معرف الديون",
                                                                                     helperText: langage2=="Farncer"? "id de cridi":"معرف الديون",
                                                                                     labelText: langage2=="Farncer"? "id de cridi":"معرف الديون",
                                                                                   ),
                                                                                 ),
                                                                                 TextFormField(
                                                                                   controller: text44,
                                                                                   decoration: InputDecoration(
                                                                                     focusColor: Colors.red,
                                                                                     fillColor: Colors.red,
                                                                                     icon: Icon(
                                                                                       Icons.monetization_on_sharp,
                                                                                     ),
                                                                                     border: OutlineInputBorder(
                                                                                       borderRadius: BorderRadius.all(
                                                                                         Radius.circular(7),
                                                                                       ),
                                                                                     ),
                                                                                     hoverColor: Colors.red,
                                                                                     hintText: langage2=="Francer"?"Versement":"المبلغ الدفع",
                                                                                     helperText: langage2=="Francer"?"Versement":"المبلغ الدفع",
                                                                                     labelText: langage2=="Francer"?"Versement":"المبلغ الدفع",
                                                                                   ),
                                                                                 ),
                                                                               ],
                                                                             ),
                                                                           ),
                                                                           actions: [
                                                                             CupertinoButton(child: Text("OK"),color: Colors.red ,onPressed: (){
                                                                               setState(() {
                                                                                 gedata();
                                                                                 cri(text33.text,(int.parse(text44.text)+cridito).toString()).then((value) {
                                                                                   print("jes suis $j j");
                                                                                   print("je suis $user");
                                                                                   print("je suis ${text44.text}");
                                                                                   addataa("Verrsement", "0", "0", "0", "Verrsement"," 0", (j + 1).toString(),user, "null","0012457545421",text44.text,"0","0","1","0","0").then((value) {
                                                                                     element2[indexe]['cridii']=(int.parse(text44.text)+cridito).toString();
                                                                                     text33.clear();
                                                                                     text44.clear();

                                                                                     Navigator.pop(context);

                                                                                   });
                                                                                   for(var i=0;i<=test.length-1;i++){
                                                                                     if(test[i]["id"]==text33.text){
                                                                                       if(test[i]["prixt"]==text44.text){
                                                                                         setState(() {
                                                                                           addata(0, test[i]["nomproduit"], test[i]["prixg"], test[i]["prixt"], test[i]["prixbene"]).then((value) {
                                                                                             print("sssssss");
                                                                                             cri2(text33.text);


                                                                                           });
                                                                                         });
                                                                                         text33.clear();
                                                                                         text44.clear();
                                                                                         Navigator.pop(context);
                                                                                       }

                                                                                     }
                                                                                   }

                                                                                 });





                                                                               });
                                                                             }),
                                                                             CupertinoButton(child: Text("anuler"),color: Colors.indigo ,onPressed: (){
                                                                               text33.clear();
                                                                               text44.clear();
                                                                               Navigator.pop(context);
                                                                             })
                                                                           ],
                                                                         ));

                                                                       },
                                                                       ),
                                                                       Text(langage2=="Francer"?"Peimont de Crèdit:":"تسديد الديون"),*/
                                                                     ],
                                                                   ),),
                                                               PopupMenuItem(child:   Row(
                                                                 children: [
                                                                      InkWell(
                                                                        child: Row(
                                                                          children: [
                                                                            Icon(
                                                                              Icons.change_circle_outlined,
                                                                              color: Colors.orange,),
                                                                            Text(langage2=="Francer"?"chegement de Crèdit:":"تغير الديون"),
                                                                          ],

                                                                        ),
                                                                        onTap:() {
                                                                          text33.text=(nom_de_produit[index]['id']).toString();
                                                                          cridito= int.parse(nom_de_produit[index]['cridii']);
                                                                          indexe=i;
                                                                          print(indexe);

                                                                          showDialog(context: context, builder:(_)=>AlertDialog(
                                                                            content: Container(
                                                                              child: Column(
                                                                                children: [
                                                                                  TextFormField(
                                                                                    controller: text33,
                                                                                    enabled: false,
                                                                                    decoration: InputDecoration(
                                                                                      focusColor: Colors.red,
                                                                                      fillColor: Colors.red,
                                                                                      icon: Icon(
                                                                                        Icons.monetization_on_sharp,
                                                                                      ),
                                                                                      border: OutlineInputBorder(
                                                                                        borderRadius: BorderRadius.all(
                                                                                          Radius.circular(7),
                                                                                        ),
                                                                                      ),
                                                                                      hoverColor: Colors.red,
                                                                                      hintText:langage2=="Farncer"? "id de cridi":"معرف الديون",
                                                                                      helperText: langage2=="Farncer"? "id de cridi":"معرف الديون",
                                                                                      labelText: langage2=="Farncer"? "id de cridi":"معرف الديون",
                                                                                    ),
                                                                                  ),
                                                                                  TextFormField(
                                                                                    controller: text55,
                                                                                    decoration: InputDecoration(
                                                                                      focusColor: Colors.red,
                                                                                      fillColor: Colors.red,
                                                                                      icon: Icon(
                                                                                        Icons.monetization_on_sharp,
                                                                                      ),
                                                                                      border: OutlineInputBorder(
                                                                                        borderRadius: BorderRadius.all(
                                                                                          Radius.circular(7),
                                                                                        ),
                                                                                      ),
                                                                                      hoverColor: Colors.red,
                                                                                      hintText: langage2=="Francer"?" la somme Versement":"المبلغ الدفع الكلي",
                                                                                      helperText: langage2=="Francer"?" la somme Versement":"المبلغ الدفع الكلي",
                                                                                      labelText: langage2=="Francer"?" la somme Versement":"المبلغ الدفع الكلي",
                                                                                    ),
                                                                                  ),
                                                                                ],
                                                                              ),
                                                                            ),
                                                                            actions: [
                                                                              CupertinoButton(child: Text("OK"),color: Colors.red ,onPressed: (){
                                                                                setState(() {
                                                                                  gedata();
                                                                                  cri(text33.text,text55.text).then((value){
                                                                                    nom_de_produit[index]["cridii"]=text55.text;

                                                                                    text33.clear();
                                                                                    text44.clear();
                                                                                    Navigator.pop(context);
                                                                                  });





                                                                                });
                                                                              }),
                                                                              CupertinoButton(child: Text("anuler"),color: Colors.indigo ,onPressed: (){
                                                                                text33.clear();
                                                                                text44.clear();
                                                                                Navigator.pop(context);
                                                                              })
                                                                            ],
                                                                          ));

                                                                        },
                                                                      ),
                                                                  /* IconButton(
                                                                     icon: Icon(
                                                                       Icons.change_circle_outlined,
                                                                       color: Colors.orange,
                                                                     ),
                                                                     onPressed: () {
                                                                     text33.text=(nom_de_produit[index]['id']).toString();
                                                                     cridito= int.parse(nom_de_produit[index]['cridii']);
                                                                     indexe=i;
                                                                     print(indexe);

                                                                     showDialog(context: context, builder:(_)=>AlertDialog(
                                                                       content: Container(
                                                                         child: Column(
                                                                           children: [
                                                                             TextFormField(
                                                                               controller: text33,
                                                                               enabled: false,
                                                                               decoration: InputDecoration(
                                                                                 focusColor: Colors.red,
                                                                                 fillColor: Colors.red,
                                                                                 icon: Icon(
                                                                                   Icons.monetization_on_sharp,
                                                                                 ),
                                                                                 border: OutlineInputBorder(
                                                                                   borderRadius: BorderRadius.all(
                                                                                     Radius.circular(7),
                                                                                   ),
                                                                                 ),
                                                                                 hoverColor: Colors.red,
                                                                                 hintText:langage2=="Farncer"? "id de cridi":"معرف الديون",
                                                                                 helperText: langage2=="Farncer"? "id de cridi":"معرف الديون",
                                                                                 labelText: langage2=="Farncer"? "id de cridi":"معرف الديون",
                                                                               ),
                                                                             ),
                                                                             TextFormField(
                                                                               controller: text55,
                                                                               decoration: InputDecoration(
                                                                                 focusColor: Colors.red,
                                                                                 fillColor: Colors.red,
                                                                                 icon: Icon(
                                                                                   Icons.monetization_on_sharp,
                                                                                 ),
                                                                                 border: OutlineInputBorder(
                                                                                   borderRadius: BorderRadius.all(
                                                                                     Radius.circular(7),
                                                                                   ),
                                                                                 ),
                                                                                 hoverColor: Colors.red,
                                                                                 hintText: langage2=="Francer"?" la somme Versement":"المبلغ الدفع الكلي",
                                                                                 helperText: langage2=="Francer"?" la somme Versement":"المبلغ الدفع الكلي",
                                                                                 labelText: langage2=="Francer"?" la somme Versement":"المبلغ الدفع الكلي",
                                                                               ),
                                                                             ),
                                                                           ],
                                                                         ),
                                                                       ),
                                                                       actions: [
                                                                         CupertinoButton(child: Text("OK"),color: Colors.red ,onPressed: (){
                                                                           setState(() {
                                                                             gedata();
                                                                             cri(text33.text,text55.text).then((value){
                                                                               nom_de_produit[index]["cridii"]=text55.text;

                                                                               text33.clear();
                                                                               text44.clear();
                                                                               Navigator.pop(context);
                                                                             });





                                                                           });
                                                                         }),
                                                                         CupertinoButton(child: Text("anuler"),color: Colors.indigo ,onPressed: (){
                                                                           text33.clear();
                                                                           text44.clear();
                                                                           Navigator.pop(context);
                                                                         })
                                                                       ],
                                                                     ));

                                                                   },
                                                                   ),
                                                                   Text(langage2=="Francer"?"chegement de Crèdit:":"تغير الديون"),*/
                                                                 ],
                                                               ),),
                                                               PopupMenuItem(child:  Row(
                                                                 children: [
                                                                   InkWell(
                                                                     child: Row(
                                                                       children: [
                                                                         Icon(Icons.delete ,color: Colors.red),
                                                                         Text(langage2=="Francer"?"Suprimer:":"حذف الديون"),
                                                                       ],
                                                                     ),
                                                                     onTap: (){
                                                                       cri2((nom_de_produit[index]['id']).toString()).then((value){
                                                                         print(i);
                                                                         setState((){
                                                                           element2.removeAt(i);

                                                                         });
                                                                       });
                                                                     },
                                                                   )

                                                                 /*  IconButton(

                                                                       onPressed: (){
                                                                         cri2((nom_de_produit[index]['id']).toString()).then((value){
                                                                           print(i);
                                                                           setState((){
                                                                             element2.removeAt(i);

                                                                           });
                                                                         });
                                                                       }, icon:Icon(Icons.delete ,color: Colors.red)),
                                                                   Text(langage2=="Francer"?"Suprimer:":"حذف الديون"),*/
                                                                 ],
                                                               )  )
                                                             ],
                                                           ),),
                                                         ]))),
                                               ),
                                             ),
                                           ),
                                         );
                                       },
                                     )

                                   ],
                                 )

                                 /* Column(
                                    children: [
                                      Row(
                                        children: [
                                          Expanded(child: Center(
                                            child: Text(langage2=="Francer"?"Produit:":"منتج",style: TextStyle(
                                              fontSize: MediaQuery.of(context).size.width*0.015,
                                            ),),
                                          ), flex:2,),
                                          Expanded(child: Center(
                                            child: Text(langage2=="Francer"?"QT:":"الكمية",style: TextStyle(
                                              fontSize: MediaQuery.of(context).size.width*0.015,
                                            ),),
                                          )),
                                          Expanded(                                            flex: 1,
                                              child: Center(
                                            child: Text(langage2=="Francer"?"Prix:":"السعر",style: TextStyle(
                                              fontSize: MediaQuery.of(context).size.width*0.015,
                                            ),),
                                          )),
                                          Expanded(
                                            flex: 1,
                                              child: Center(
                                            child: Text(langage2=="Francer"?"Versement":"الدفع",style: TextStyle(
                                              fontSize: MediaQuery.of(context).size.width*0.015,
                                            ),),
                                          )),
                                          Expanded(child: Center(
                                            child: Text(langage2=="Francer"?"Crèdit:":"الديون",style: TextStyle(
                                              fontSize: MediaQuery.of(context).size.width*0.015,
                                            ),),
                                          )),
                                          Expanded(
                                              flex: 1,
                                              child: Center(

                                                child: Text(langage2=="Francer"?"D/péimont:":"تاريخ.دفع",style: TextStyle(
                                                  fontSize: MediaQuery.of(context).size.width*0.015,
                                                ),),
                                              )),
                                          Expanded(
                                              flex: 1,
                                              child: Center(
                                            child: Text(langage2=="Francer"?"D/Crèdit:":"تاريخ الديون",style: TextStyle(
                                              fontSize: MediaQuery.of(context).size.width*0.015,
                                            ),),
                                          )),


                                          Expanded(child: Center(
                                            child: Text("Op",style: TextStyle(
                                              fontSize: MediaQuery.of(context).size.width*0.015,
                                            ),),
                                          ),
                                            flex:2,
                                          ),
                                        ],
                                      ),
                                      Divider(
                                        color: Colors.black,
                                      ),
                                      Container(

                                        child: Center(
                                          child: SingleChildScrollView(
                                            child: Container(


                                              height:MediaQuery.of(context).size.height*0.4,
                                              child: FutureBuilder(
                                                future:data() ,
                                                builder:(BuildContext context , AsyncSnapshot snapshot){
                                                  return  StreamBuilder(stream:Stream.fromFuture(Future((){
                                                    return snapshot.data;
                                                  })),
                                                    builder: (context,snapshott){
                                                      if(!snapshott.hasData){
                                                        return Text("actve votre exmp ou wapserveur");
                                                      }return ListView.builder(
                                                        itemCount: snapshot.data.length,
                                                        itemBuilder: (context, i) {
                                                          return Container(
                                                            child:Column(
                                                              children: [
                                                                ListTile(
                                                                  title:Row(
                                                                    children: [
                                                                      Expanded(child:  Center(
                                                                        child: Text("${snapshot.data[i]['nomproduit']}",style: TextStyle(
                                                                          fontSize: MediaQuery.of(context).size.width*0.013,
                                                                        ),),
                                                                      ), flex:2,),
                                                                      Expanded(child:  Center(
                                                                        child: Text("${snapshot.data[i]['qt']}",style: TextStyle(
                                                                          fontSize: MediaQuery.of(context).size.width*0.013,
                                                                        ),),
                                                                      ),),
                                                                      Expanded(child:Center(
                                                                        child: Text("${snapshot.data[i]['prixt']}",style: TextStyle(
                                                                          fontSize: MediaQuery.of(context).size.width*0.013,
                                                                        ),),
                                                                      ), ),



                                                                      Expanded(
                                                                        flex: 1,
                                                                        child: Center(
                                                                        child: Text("${snapshot.data[i]['cridii']}",style: TextStyle(
                                                                          fontSize: MediaQuery.of(context).size.width*0.013,
                                                                        ),),
                                                                      ),),
                                                                      Expanded(child:  Container(

                                                                        child: Center(
                                                                          child: Text("${int.parse(snapshot.data[i]['prixt'])-int.parse(snapshot.data[i]['cridii'])}",style: TextStyle(
                                                                            fontSize: MediaQuery.of(context).size.width*0.013,
                                                                          ),),
                                                                        ),
                                                                        color:snapshot.data[i]['prixt']==snapshot.data[i]['cridii']?Colors.green:Colors.red ,
                                                                      ),),
                                                                      Expanded(
                                                                        flex: 1,
                                                                        child:Center(
                                                                        child: Text("${snapshot.data[i]['datecridi']}",style: TextStyle(
                                                                          fontSize: MediaQuery.of(context).size.width*0.013,
                                                                        ),),
                                                                      ), ),
                                                                      Expanded(
                                                                        flex: 1,
                                                                        child:Center(
                                                                        child: Text("${snapshot.data[i]['date']}",style: TextStyle(
                                                                          fontSize: MediaQuery.of(context).size.width*0.013,
                                                                        ),),
                                                                      ), ),

                                                                      Expanded(
                                                                        flex:2,


                                                                          child: Row(
                                                                            children: [
                                                                              SizedBox(
                                                                                width: MediaQuery.of(context).size.width*0.04,
                                                                              ),
                                                                              IconButton(
                                                                                onPressed: () {
                                                                                  setState(() {
                                                                                    ventetest = 0;
                                                                                    recupiration.clear();
                                                                                    all2 = 0.0;
                                                                                    cridi2 = 0.0;


                                                                                    recupe(snapshot.data[i]['numbon']).then((value) {
                                                                                      print(recupiration);
                                                                                      print(all2);
                                                                                      print("ssssss");

                                                                                      recupecridi(snapshot.data[i]['numbon']).then((value) {
                                                                                        print(cridi2);

                                                                                        if (all2 >= 0) {

                                                                                          showDialog(
                                                                                              context: context,
                                                                                              builder: (_) => AlertDialog(
                                                                                                content: Container(
                                                                                                    width: MediaQuery.of(context).size.width*0.15,
                                                                                                    child: typeboytique == "vetement" ? codebou(boutique, all2, recupiration, (all2 - cridi2) == all2 ? 0.0 : (all2 - cridi2), cridi2, name2, prenom, num, int.parse(snapshot.data[i]['numbon']))
                                                                                                        : code(boutique, all2, recupiration, (all2 - cridi2) == all2 ? 0.0 : (all2 - cridi2), cridi2, name2, prenom, num, int.parse(snapshot.data[i]['numbon']))),



                                                                                                actions: [
                                                                                                  CupertinoButton(
                                                                                                      child: Text("ok"),
                                                                                                      color: Colors.red,
                                                                                                      onPressed: () {
                                                                                                        setState(() {
                                                                                                          ventetest = 0;
                                                                                                          recupiration.clear();
                                                                                                          all2 = 0.0;
                                                                                                          cridi2 = 0.0;
                                                                                                          ;
                                                                                                          ventelist2
                                                                                                              .clear();
                                                                                                          gedata2();
                                                                                                          ventedetale
                                                                                                              .clear();

                                                                                                          Navigator.of(
                                                                                                              context)
                                                                                                              .pop();
                                                                                                        });
                                                                                                      })
                                                                                                ],
                                                                                              ));
                                                                                        }
                                                                                      });

                                                                                    });
                                                                                  });


                                                                                },
                                                                                icon: Icon(CupertinoIcons.printer,color: Colors.blue,),
                                                                                tooltip: langage2=="Francer"?"Recupiration des bons":"تحصيل القسائم",
                                                                              ),
                                                                              IconButton(
                                                                                icon: Icon(
                                                                                  Icons.money,
                                                                                  color: Colors.green,
                                                                                ), onPressed: () {
                                                                                text33.text=(snapshot.data[i]['id']).toString();
                                                                                cridito= int.parse(snapshot.data[i]['cridii']);
                                                                                indexe=i;
                                                                                print(indexe);
                                                                                showDialog(context: context, builder:(_)=>AlertDialog(
                                                                                  content: Container(
                                                                                    child: Column(
                                                                                      children: [
                                                                                        TextFormField(
                                                                                          controller: text33,
                                                                                          enabled: false,
                                                                                          decoration: InputDecoration(
                                                                                            focusColor: Colors.red,
                                                                                            fillColor: Colors.red,
                                                                                            icon: Icon(
                                                                                              Icons.monetization_on_sharp,
                                                                                            ),
                                                                                            border: OutlineInputBorder(
                                                                                              borderRadius: BorderRadius.all(
                                                                                                Radius.circular(7),
                                                                                              ),
                                                                                            ),
                                                                                            hoverColor: Colors.red,
                                                                                            hintText:langage2=="Farncer"? "id de cridi":"معرف الديون",
                                                                                            helperText: langage2=="Farncer"? "id de cridi":"معرف الديون",
                                                                                            labelText: langage2=="Farncer"? "id de cridi":"معرف الديون",
                                                                                          ),
                                                                                        ),
                                                                                        TextFormField(
                                                                                          controller: text44,
                                                                                          decoration: InputDecoration(
                                                                                            focusColor: Colors.red,
                                                                                            fillColor: Colors.red,
                                                                                            icon: Icon(
                                                                                              Icons.monetization_on_sharp,
                                                                                            ),
                                                                                            border: OutlineInputBorder(
                                                                                              borderRadius: BorderRadius.all(
                                                                                                Radius.circular(7),
                                                                                              ),
                                                                                            ),
                                                                                            hoverColor: Colors.red,
                                                                                            hintText: langage2=="Francer"?"Versement":"المبلغ الدفع",
                                                                                            helperText: langage2=="Francer"?"Versement":"المبلغ الدفع",
                                                                                            labelText: langage2=="Francer"?"Versement":"المبلغ الدفع",
                                                                                          ),
                                                                                        ),
                                                                                      ],
                                                                                    ),
                                                                                  ),
                                                                                  actions: [
                                                                                    CupertinoButton(child: Text("OK"),color: Colors.red ,onPressed: (){
                                                                                      setState(() {
                                                                                        gedata();
                                                                                        cri(text33.text,(int.parse(text44.text)+cridito).toString()).then((value) {
                                                                                          print("jes suis $j j");
                                                                                          print("je suis $user");
                                                                                          print("je suis ${text44.text}");
                                                                                          addataa("Verrsement", "0", "0", "0", "Verrsement"," 0", (j + 1).toString(),user, "null","0012457545421",text44.text,"0","0","1","0","0").then((value) {
                                                                                            element2[indexe]['cridii']=(int.parse(text44.text)+cridito).toString();
                                                                                            text33.clear();
                                                                                            text44.clear();

                                                                                            Navigator.pop(context);

                                                                                          });
                                                                                          for(var i=0;i<=test.length-1;i++){
                                                                                            if(test[i]["id"]==text33.text){
                                                                                              if(test[i]["prixt"]==text44.text){
                                                                                                setState(() {
                                                                                                  addata(0, test[i]["nomproduit"], test[i]["prixg"], test[i]["prixt"], test[i]["prixbene"]).then((value) {
                                                                                                    print("sssssss");
                                                                                                    cri2(text33.text);


                                                                                                  });
                                                                                                });
                                                                                                text33.clear();
                                                                                                text44.clear();
                                                                                                Navigator.pop(context);
                                                                                              }

                                                                                            }
                                                                                          }

                                                                                        });





                                                                                      });
                                                                                    }),
                                                                                    CupertinoButton(child: Text("anuler"),color: Colors.indigo ,onPressed: (){
                                                                                      text33.clear();
                                                                                      text44.clear();
                                                                                      Navigator.pop(context);
                                                                                    })
                                                                                  ],
                                                                                ));

                                                                              },
                                                                              ),
                                                                              IconButton(
                                                                                icon: Icon(
                                                                                  Icons.change_circle_outlined,
                                                                                  color: Colors.orange,
                                                                                ), onPressed: () {
                                                                                text33.text=(snapshot.data[i]['id']).toString();
                                                                                cridito= int.parse(snapshot.data[i]['cridii']);
                                                                                indexe=i;
                                                                                print(indexe);

                                                                                showDialog(context: context, builder:(_)=>AlertDialog(
                                                                                  content: Container(
                                                                                    child: Column(
                                                                                      children: [
                                                                                        TextFormField(
                                                                                          controller: text33,
                                                                                          enabled: false,
                                                                                          decoration: InputDecoration(
                                                                                            focusColor: Colors.red,
                                                                                            fillColor: Colors.red,
                                                                                            icon: Icon(
                                                                                              Icons.monetization_on_sharp,
                                                                                            ),
                                                                                            border: OutlineInputBorder(
                                                                                              borderRadius: BorderRadius.all(
                                                                                                Radius.circular(7),
                                                                                              ),
                                                                                            ),
                                                                                            hoverColor: Colors.red,
                                                                                            hintText:langage2=="Farncer"? "id de cridi":"معرف الديون",
                                                                                            helperText: langage2=="Farncer"? "id de cridi":"معرف الديون",
                                                                                            labelText: langage2=="Farncer"? "id de cridi":"معرف الديون",
                                                                                          ),
                                                                                        ),
                                                                                        TextFormField(
                                                                                          controller: text55,
                                                                                          decoration: InputDecoration(
                                                                                            focusColor: Colors.red,
                                                                                            fillColor: Colors.red,
                                                                                            icon: Icon(
                                                                                              Icons.monetization_on_sharp,
                                                                                            ),
                                                                                            border: OutlineInputBorder(
                                                                                              borderRadius: BorderRadius.all(
                                                                                                Radius.circular(7),
                                                                                              ),
                                                                                            ),
                                                                                            hoverColor: Colors.red,
                                                                                            hintText: langage2=="Francer"?" la somme Versement":"المبلغ الدفع الكلي",
                                                                                            helperText: langage2=="Francer"?" la somme Versement":"المبلغ الدفع الكلي",
                                                                                            labelText: langage2=="Francer"?" la somme Versement":"المبلغ الدفع الكلي",
                                                                                          ),
                                                                                        ),
                                                                                      ],
                                                                                    ),
                                                                                  ),
                                                                                  actions: [
                                                                                    CupertinoButton(child: Text("OK"),color: Colors.red ,onPressed: (){
                                                                                      setState(() {
                                                                                        gedata();
                                                                                        cri(text33.text,text55.text).then((value){
                                                                                          element2[indexe]["cridii"]=text55.text;

                                                                                          text33.clear();
                                                                                          text44.clear();
                                                                                          Navigator.pop(context);
                                                                                        });





                                                                                      });
                                                                                    }),
                                                                                    CupertinoButton(child: Text("anuler"),color: Colors.indigo ,onPressed: (){
                                                                                      text33.clear();
                                                                                      text44.clear();
                                                                                      Navigator.pop(context);
                                                                                    })
                                                                                  ],
                                                                                ));

                                                                              },
                                                                              ),
                                                                              IconButton(

                                                                                  onPressed: (){
                                                                                    cri2((snapshot.data[i]['id']).toString()).then((value){
                                                                                      print(i);
                                                                                      setState((){
                                                                                        element2.removeAt(i);

                                                                                      });
                                                                                    });
                                                                                  }, icon:Icon(Icons.delete ,color: Colors.red))
                                                                            ],
                                                                          ),

                                                                      ),

                                                                      Divider(
                                                                        color: Colors.black,
                                                                        height: 6,
                                                                      )
                                                                    ],
                                                                  ),





                                                                ),
                                                                Divider(
                                                                  color: Colors.black54,
                                                                )
                                                              ],
                                                            ),


                                                          );
                                                        },

                                                      );
                                                    },

                                                  ) ;


                                                },

                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),*/
                                ],
                              ),
                            ),
                          ),
                          Center(
                            child: Column(
                              children: [

                                Row(
                                  children: [

                                    Column(
                                      children: [
                                        Container(
                                          child: StreamBuilder(
                                            stream: Stream.fromFuture(Future(() {
                                              return all;
                                            })),
                                            builder: (context, snapshot) {
                                              if (!snapshot.hasData) {
                                                return CircularProgressIndicator();
                                              }
                                              return Center(
                                                  child: Row(
                                                    children: [
                                                      Text(langage2=="Francer"?"crèdit actuellement:" + (all.toString()) + "DA":"االديون  حاليا " + (all.toString()) + "دج",
                                                        style: TextStyle(fontSize: MediaQuery.of(context).size.width*0.02,
                                                        color: Colors.red),
                                                      ),
                                                    ],
                                                  ));
                                            },
                                          ),
                                        ),
                                        Container(
                                          child: StreamBuilder(
                                            stream: Stream.fromFuture(Future(() {
                                              return versement1;
                                            })),
                                            builder: (context, snapshot) {
                                              if (!snapshot.hasData) {
                                                return CircularProgressIndicator();
                                              }
                                              return Center(
                                                  child: Row(
                                                    children: [
                                                      Text(
                                                       langage2=="Francer"? "versement actuellement:" + (versement1.toString()) + "DA":"الدفع حاليا" + (versement1.toString()) + "دج",
                                                        style: TextStyle(fontSize: MediaQuery.of(context).size.width*0.02,
                                                            color: Colors.red),
                                                      ),
                                                    ],
                                                  ));
                                            },
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(
                                      width: MediaQuery.of(context).size.width*0.1,
                                    ),
                                    Column(
                                      children: [
                                        Container(
                                          child: StreamBuilder(
                                            stream: Stream.fromFuture(Future(() {
                                              return total;
                                            })),
                                            builder: (context, snapshot) {
                                              if (!snapshot.hasData) {
                                                return CircularProgressIndicator();
                                              }
                                              return Center(
                                                  child: Row(
                                                    children: [
                                                      Text(
                                                        langage2=="Francer"?"crèdit de client :" + (alll.toString()) + "DA":"ديون الزبون " + (alll.toString()) + "دج",
                                                        style: TextStyle(fontSize: MediaQuery.of(context).size.width*0.02,
                                                            color: Colors.green),
                                                      ),
                                                    ],
                                                  ));
                                            },
                                          ),
                                        ),
                                        Container(
                                          child: StreamBuilder(
                                            stream: Stream.fromFuture(Future(() {
                                              return versement;
                                            })),
                                            builder: (context, snapshot) {
                                              if (!snapshot.hasData) {
                                                return CircularProgressIndicator();
                                              }
                                              return Center(
                                                  child: Row(
                                                    children: [
                                                      Text(
                                                       langage2=="Francer"?"versement de client :" + (versement.toString()) + "DA":" أقساط الزبون " + (versement.toString()) + "دج",
                                                        style: TextStyle(fontSize: MediaQuery.of(context).size.width*0.02,
                                                            color: Colors.green),
                                                      ),
                                                    ],
                                                  ));
                                            },
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),

                              ],
                            ),
                          ),
                        ],
                      )
                  ),

                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
