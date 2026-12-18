import 'dart:io';

import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:quickcounts/all/all/opiration/clientachat.dart';

import 'package:quickcounts/inscri/reparation.dart';

import 'package:path_provider/path_provider.dart';
import 'package:quickcounts/veiw/stock/stock.dart';
import 'package:quickcounts/veiw/vente/vente.dart';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:quickcounts/inscri/enter.dart';
import 'package:quickcounts/all/historique/sortie.dart';

import 'package:flutter/src/services/asset_manifest.dart' as flutter_asset;
import 'package:google_fonts/src/asset_manifest.dart' as google_fonts_asset;


class historique extends StatefulWidget {
  const historique({Key? key}) : super(key: key);

  @override
  _historiqueState createState() => _historiqueState();
}

class _historiqueState extends State<historique> {
  var boutique;

  
  Future<File> moveFile(File sourceFile, String newPath) async {
    final newFile = await sourceFile.copy(newPath);
    return newFile;
  }


bool loading =true;
Future <File> saveFile(PlatformFile file)async{
  final winstorage =await getApplicationDocumentsDirectory();
  final newfile=File('${winstorage.path}/${file.name}');
  return File(file.path!).copy(newfile.path);
}
Future <File> saveFilee(PlatformFile file)async{
    final winstorage =await getApplicationDocumentsDirectory();
    final newfile=File('C:/wamp64/bin/mysql/mysql5.7.36/data/jam3iya/${file.name}');
    return File(file.path!).copy(newfile.path);
  }

  getboutique()async{
    SharedPreferences boutiquee= await SharedPreferences.getInstance() ;
    boutique=boutiquee.getString("boutique");
    print(boutique);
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
  var typeboytique;
  var uservende;
  getboutiquelist() async {
    SharedPreferences lit = await SharedPreferences.getInstance();
    typeboytique= lit.getString("typedeboutique")!;
    print("le type de boutique est: $typeboytique");
  }
  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    setState(() {
      getboutique();
      getall();
      getboutiquelist();
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color.fromRGBO(reed, greeen, bluee,alphaa),
        title: Text(langage2=="Francer"?'historique':"الأرشيف",
            style: TextStyle(
              color: Colors.white,
              fontSize: 30,
              letterSpacing: 3,
            )

        ),
        centerTitle: true,
        leadingWidth: MediaQuery.of(context).size.width*0.3,
        leading:Row(
          children: [
            IconButton(
              icon: Icon(Icons.arrow_back),
              onPressed: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (context) => enter(boutique)));
              },
            ),
            IconButton(
              icon: Icon(Icons.upload_file,color: Colors.green,size: MediaQuery.of(context).size.width*0.0155,),
              tooltip: "Export File",
              onPressed:()async{

                FilePickerResult? result = await FilePicker.platform.pickFiles(
                  initialDirectory: 'C:/wamp64/bin/mysql/mysql5.7.36/data/jam3iya',
                  allowMultiple: true
                );
                //print("ssssss$result");
               // print(result?.paths);
                if (result != null) {
                final List file = result.files;
                print(file);
               for(int i=0;i<=file.length-1;i++){
                 late File getfile=  file[i];
                 final newfile=await saveFile(file[i]);
                // print("new new new new new new new new new new new new new new new");

               }
                showDialog(context: context, builder:(_)=> AlertDialog(
                  content:Container(
                    child:SizedBox(
                      width: 250.0,
                      child: TextLiquidFill(
                        text: 'Succès',
                        waveColor: Colors.black,
                        boxBackgroundColor: Colors.white,
                        textStyle: TextStyle(
                          fontSize: 80.0,
                          fontWeight: FontWeight.bold,
                        ),
                        boxHeight: 300.0,
                      ),
                    ),
                  ),
                  actions: [
                    ElevatedButton(onPressed: (){
                      Navigator.of(context).pop();

                    }, child: Text("ok")),
                  ],
                ));
                } else {
                  // User canceled the picker
                }

              }
            ),
            IconButton(
                icon: Icon(Icons.system_update_alt,color: Colors.red,size: MediaQuery.of(context).size.width*0.0155,),
                tooltip: "Import File",
                onPressed:()async{

                  FilePickerResult? result = await FilePicker.platform.pickFiles(

                      allowMultiple: true
                  );
                  print("ssssss$result");
                  print(result?.paths);
                  if (result != null) {
                    final List file = result.files;
                    print(file);
                    for(int i=0;i<=file.length-1;i++){
                      late File getfile=  file[i];
                      final newfile=await saveFilee(file[i]);
                      //print("new new new new new new new new new new new new new new new");
                     // print(newfile.path);
                    }
                    showDialog(context: context, builder:(_)=> AlertDialog(
                      content:Container(
                        child:SizedBox(
                          width: 250.0,
                          child: TextLiquidFill(
                            text: 'Succès',
                            waveColor: Colors.black,
                            boxBackgroundColor: Colors.white,
                            textStyle: TextStyle(
                              fontSize: 80.0,
                              fontWeight: FontWeight.bold,
                            ),
                            boxHeight: 300.0,
                          ),
                        ),
                      ),
                      actions: [
                        ElevatedButton(onPressed: (){
                          Navigator.of(context).pop();

                        }, child: Text("ok")),
                      ],
                    ));
                  } else {
                    // User canceled the picker
                  }

                }
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Stack(
          children: [
            Container(
              height: MediaQuery.of(context).size.height*1,
              width:MediaQuery.of(context).size.width*1,
              color: Colors.white,
              child: Image.asset("image/sdb_ info.jpg",fit: BoxFit.fill ,),

            ),

            Container(
              padding: EdgeInsets.only(top: MediaQuery.of(context).size.height*0.15,left: MediaQuery.of(context).size.width*0.22),
              child: Column(
                children: [
                  Row(
                    children: [
                      Column(
                        children: [
                          ElevatedButton(
                            style:ElevatedButton.styleFrom(
                              backgroundColor: Color.fromRGBO(reed, greeen, bluee, alphaa),
                              shape: RoundedRectangleBorder(
                                  borderRadius:
                                  BorderRadius.circular(
                                      30.0)),

                            ),

                            onPressed: (){

                            Navigator.pushReplacement(
                                context, MaterialPageRoute(builder: (context) =>VenteDetailsView()));;
                          }, child: Image.asset("image/sales.png",width: MediaQuery.of(context).size.width*0.09,),


                          ),
                          Text(langage2=="Francer"?"Vente":"المبيعات",style: TextStyle(
                            fontSize: 30,
                            color: Colors.black,
                          ),)
                        ],
                      ),
                      SizedBox(
                        width: MediaQuery.of(context).size. width*0.09,
                      ),
                      Column(
                        children: [
                          ElevatedButton(
                            style:ElevatedButton.styleFrom(
                              backgroundColor: Color.fromRGBO(reed, greeen, bluee, alphaa),
                              shape: RoundedRectangleBorder(
                                  borderRadius:
                                  BorderRadius.circular(
                                      30.0)),

                            ),
                            onPressed: (){
                              Navigator.push(context,
                                  MaterialPageRoute(builder: (context) =>   StockView()));
                            },

                            child: Image.asset("image/inventory.png",width: MediaQuery.of(context).size.width*0.09,),



                          ),
                          Text(langage2=="Francer"?"Stock":"المخزون",style: TextStyle(
                            fontSize: 30,
                            color:  Colors.black,

                          ),)
                        ],
                      ),
                      SizedBox(
                        width: MediaQuery.of(context).size. width*0.09,
                      ),
                      Column(
                        children: [
                          ElevatedButton(style:ElevatedButton.styleFrom(
                            backgroundColor: Color.fromRGBO(reed, greeen, bluee, alphaa),
                            shape: RoundedRectangleBorder(
                                borderRadius:
                                BorderRadius.circular(
                                    30.0)),

                          ),onPressed: (){
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => riparatione(boutique)));
                          }, child: Image.asset("image/reaparation.png",width: MediaQuery.of(context).size.width*0.09,),

                          ),
                          Text(langage2=="Francer"?"réparations":"الإصلاحات",style: TextStyle(
                            fontSize: 30,
                            color:  Colors.black,
                          ),)
                        ],
                      ),
                      SizedBox(
                        width: MediaQuery.of(context).size. width*0.09,
                      ),

                    ],
                  ),
                  SizedBox(
                    height: MediaQuery.of(context).size.height*0.07,
                  ),
                  Row(
                    children: [
                      Column(
                        children: [
                          ElevatedButton(style:ElevatedButton.styleFrom(
                            backgroundColor: Color.fromRGBO(reed, greeen, bluee, alphaa),
                            shape: RoundedRectangleBorder(
                                borderRadius:
                                BorderRadius.circular(
                                    30.0)),

                          ),onPressed: (){

                          }, child: Image.asset("image/client.png",width: MediaQuery.of(context).size.width*0.09,),


                          ),
                          Text(langage2=="Francer"?"Clients":"الزبائن",style: TextStyle(
                            fontSize: 30,
                            color:  Colors.black,
                          ),)
                        ],
                      ),
                      SizedBox(
                        width: MediaQuery.of(context).size. width*0.09,
                      ),
                     // sortie()
                      Column(
                        children: [
                          ElevatedButton(style:ElevatedButton.styleFrom(
                            backgroundColor: Color.fromRGBO(reed, greeen, bluee, alphaa),
                            shape: RoundedRectangleBorder(
                                borderRadius:
                                BorderRadius.circular(
                                    30.0)),

                          ),onPressed: (){
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) =>sortie()));
                          }, child: Image.asset("image/programmer.png",width: MediaQuery.of(context).size.width*0.09,),


                          ),
                          Text(langage2=="Francer"?"Utilisateur":"المستخدمون",style: TextStyle(
                            fontSize: 30,
                            color:  Colors.black,
                          ),)
                        ],
                      ),
                      SizedBox(
                        width: MediaQuery.of(context).size. width*0.09,
                      ),
                      Column(
                        children: [
                          ElevatedButton(style:ElevatedButton.styleFrom(
                            backgroundColor: Color.fromRGBO(reed, greeen, bluee, alphaa),
                            shape: RoundedRectangleBorder(
                                borderRadius:
                                BorderRadius.circular(
                                    30.0)),

                          ),
                            onPressed: (){

                          }, child: Image.asset("image/truck.png",width: MediaQuery.of(context).size.width*0.09,),



                          ),
                          Text(langage2=="Francer"?"Fournisseur":"الموردين",style: TextStyle(
                            fontSize: 30,

                            color:  Colors.black,
                          ),)
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
