import 'dart:convert';
import 'package:flutter/src/services/asset_manifest.dart' as flutter_asset;
import 'package:google_fonts/src/asset_manifest.dart' as google_fonts_asset;
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
class notifc1 extends StatefulWidget {
  const notifc1({Key? key}) : super(key: key);

  @override
  State<notifc1> createState() => _notifc1State();
}

class _notifc1State extends State<notifc1> {
  late List datavente=[];
  late List test=[];
  late List rest=[];
  Future gedata() async {
    var response =
    await http.get(Uri.parse("http://localhost/jam3iya/vessale.php"));
    var responsebody = jsonDecode(response.body);
    test = responsebody;
    setState(() {
      getvente();
    });






    return responsebody;
  }
  Future ged() async {
    var response =
    await http.get(Uri.parse("http://localhost/jam3iya/vessale.php"));
    var responsebody = jsonDecode(response.body);
    test = responsebody;





    return responsebody;
  }
  Future getdate()async{
    SharedPreferences datee = await SharedPreferences.getInstance();
    date=datee.getInt("date");
  }
  getvente() async {
    var response = await http.get(
        Uri.parse("http://localhost/jam3iya/venteh.php"));
    var responsebody = jsonDecode(response.body);
    datavente = responsebody;
    setState(() {
      calcule();
    });


  }
 var date;
  var sommestock=0;
  Future  calcule() async{
    for(int j=0;j<=test.length-1;j++){
      // print("je suis test"+(test[j]).toString());
      if((int.parse("${DateFormat("MM").format(DateTime.now())}")+date)>12){
        date=(int.parse("${DateFormat("MM").format(DateTime.now())}")+date)-12;
        if(test[j]["exp"]=='${int.parse(DateFormat("yyyy").format(DateTime.now()))+1}-${date}-${DateFormat("dd").format(DateTime.now())}'){
          rest.add(test[j]);
        }

      }else{
        if(test[j]["exp"]=='${DateFormat("yyyy").format(DateTime.now())}-${int.parse("${DateFormat("MM").format(DateTime.now())}")+date}-${DateFormat("dd").format(DateTime.now())}'){
          rest.add(test[j]);
        }
      }

      print(sommestock);
      sommestock=0;
      print("/////////");
    }
    print("fin");
    print(rest);


  }
  @override
  void initState() {
    gedata();
    getdate();
    

    // TODO: implement initState
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(

      ),
      backgroundColor: Colors.white,
      body:SingleChildScrollView(
        child: Column(
          children: [
            Card(
              elevation: 0,
              child: SingleChildScrollView(
                child: Container(
                  child: SingleChildScrollView(
                    child: Container(
                      height:
                      MediaQuery
                          .of(context)
                          .size
                          .height * 0.99,
                      child: FutureBuilder(
                        future: ged(),
                        builder: (BuildContext context,
                            AsyncSnapshot snapshot) {
                          return StreamBuilder(
                            stream: Stream.fromFuture(
                                Future(() {
                                  return snapshot.data;
                                })),
                            builder: (context, snapshott) {
                              if (!snapshott.hasData) {
                                return Text(
                                    "activez votre exmp ou wapserveur");
                              }
                              return ListView.builder(
                                itemCount: rest.length,
                                itemBuilder: (context, i) {
                                  return Column(
                                    children: [


                                      Container(
                                        child: ListTile(
                                          title: Row(
                                            children: [
                                              Container(


                                                child: InkWell(
                                                  child: Center(
                                                      child:StreamBuilder(
                                                        stream: Stream.fromFuture(Future(() {
                                                          return sommestock;
                                                        })),
                                                        builder: (context, snapshot) {
                                                          if (!snapshot.hasData) {
                                                            return CircularProgressIndicator();
                                                          }
                                                          return Center(
                                                              child: Row(
                                                                children: [
                                                                  Text(" vérifié la date de vous produit  ${rest[i]['nomproduit']}",
                                                                    style: TextStyle(
                                                                        fontSize: 20
                                                                    ),),

                                                                ],
                                                              ));
                                                        },
                                                      )
                                                  ),
                                                ),
                                              ),




                                              SizedBox(
                                                width: MediaQuery
                                                    .of(
                                                    context)
                                                    .size
                                                    .width *
                                                    0.05,
                                              ),


                                            ],
                                          ),



                                        ),
                                      ),
                                      Divider(
                                        height: 5,
                                        color: Colors
                                            .black54,
                                      )
                                    ],
                                  );
                                },
                              );
                            },
                          );
                        },
                      ),
                    ),
                  ),
                ),
              ),
            ),

          ],
        ),
      ),
    );
  }
}
