import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
class notifc extends StatefulWidget {
  const notifc({Key? key}) : super(key: key);

  @override
  State<notifc> createState() => _notifcState();
}

class _notifcState extends State<notifc> {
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
  var total_stock;
  Future get_stock()async {
    SharedPreferences boutiquee= await SharedPreferences.getInstance() ;
    total_stock=boutiquee.getInt("stock");
  }
  Future ged() async {
    var response =
    await http.get(Uri.parse("http://localhost/jam3iya/vessale.php"));
    var responsebody = jsonDecode(response.body);
    test = responsebody;





    return responsebody;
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
  var sommestock=0;
 Future  calcule() async{
     for(int j=0;j<=test.length-1;j++){
      // print("je suis test"+(test[j]).toString());
       for(int i= 0;i<=datavente.length-1;i++){
         //print("je suis vente"+(datavente[i]).toString());
         if(datavente[i]["codebar"]==test[j]["codebar"]){

         sommestock=sommestock+1;
         print(test[j]);


         }


       }
       if(sommestock<=(int.parse(test[j]["stock"])-total_stock)){
         rest.add(test[j]);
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
   get_stock();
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
                                                                Text(" Il ne reste que ${total_stock} ${rest[i]['nomproduit']} ou MAX",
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
