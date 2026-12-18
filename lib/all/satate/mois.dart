import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/src/services/asset_manifest.dart' as flutter_asset;
import 'package:google_fonts/src/asset_manifest.dart' as google_fonts_asset;
import 'package:http/http.dart' as http;
import 'package:quickcounts/all/satate/annee.dart';
import 'annee.dart';
class moiss extends StatefulWidget {
  const moiss({Key? key}) : super(key: key);

  @override
  _moissState createState() => _moissState();
}

class _moissState extends State<moiss> {
  @override
  late List jour;
  late List anne;
  var jou=0 ;
  var jou0=0 ;
  var jou1=0;
  var jou2=0;
  var jou3=0;
  var jou4=0;
  var jou5=0;
  var jou22=0;
  var jou33=0;
  var jou44=0;
  var jou55=0;
  var jou11=0;

  Future getdata()async{

    var response= await http.get(Uri.parse("http://localhost/jam3iya/mois.php"));
    var responsebody= jsonDecode(response.body);
    jour=responsebody;
    setState(() {
      add();
      add1();
      add2();
      add3();
      add4();
      add5();
    });
    print(jour);
    return responsebody;
  }

  add(){
    for(var i=0; i<=jour.length-1;i++){
      if(jour[i]["nomproduit"]=="Flixi"){
        jou =int.parse(jour[i]['prixbene'])+jou;
        jou0 =int.parse(jour[i]['prixt'])+jou0;
      }


    }
    print("akkkkkk= $jou");
    print("akkkkkk= $jou1");
  }
  add1(){
    for(var i=0; i<=jour.length-1;i++){
      if(jour[i]["nomproduit"]=="Paysera"){
        jou1 =int.parse(jour[i]['prixbene'])+jou1;
        jou11 =int.parse(jour[i]['prixt'])+jou11;
      }


    }
    print("akkkkkk= $jou");
    print("akkkkkk= $jou1");
  }
  add2(){
    for(var i=0; i<=jour.length-1;i++){
      if(jour[i]["nomproduit"]=="PUBG"){
        jou2 =int.parse(jour[i]['prixbene'])+jou2;
        jou22 =int.parse(jour[i]['prixt'])+jou22;
      }


    }
    print("akkkkkk= $jou");
    print("akkkkkk= $jou1");
  }
  add3(){
    for(var i=0; i<=jour.length-1;i++){
      if(jour[i]["nomproduit"]=="FreeFire"){
        jou3 =int.parse(jour[i]['prixbene'])+jou3;
        jou33 =int.parse(jour[i]['prixt'])+jou33;
      }


    }
    print("akkkkkk= $jou");
    print("akkkkkk= $jou1");
  }
  add4(){
    for(var i=0; i<=jour.length-1;i++){
      if(jour[i]["nomproduit"]=="Photo copie"){
        jou4 =int.parse(jour[i]['prixbene'])+jou4;
        jou44 =int.parse(jour[i]['prixt'])+jou44;
      }


    }
    print("akkkkkk= $jou");
    print("akkkkkk= $jou1");
  }
  add5(){
    for(var i=0; i<=jour.length-1;i++){
      jou5 =int.parse(jour[i]['prixbene'])+jou5;
      jou55 =int.parse(jour[i]['prixt'])+jou55;


    }
    print("akkkkkk= $jou");
    print("akkkkkk= $jou1");
  }

  @override
  void initState() {
    // TODO: implement initState
    getdata();



    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepOrange,
        title: Text(
            'mois',
            style: TextStyle(
              color: Colors.white,
              fontSize: 30,
              letterSpacing: 3,
            )

        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Stack(
          children: [
            Container(
              height: MediaQuery.of(context).size.height*1,
              width:MediaQuery.of(context).size.width*1,
              color: Colors.white,
              child: Image.asset("image/state.gif", fit: BoxFit.fill,),

            ),
            Container(
              margin: EdgeInsets.only(top: MediaQuery.of(context).size.height*0.1,left: MediaQuery.of(context).size.width*0.01),
              child:  Center(
                child: Container(
                  child: Column(
                    children: [
                      Container(
                        child: Row(
                          children: [
                            Card(
                              elevation: 15,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.all(Radius.circular(12))
                              ),
                              child: Container(

                                child:TextButton(

                                    onPressed: (){
                                      Navigator.push(
                                          context,
                                          MaterialPageRoute(builder: (context) =>anneee()));
                                    }, child:Center(
                                  child: Column(
                                    children: [
                                      SizedBox(
                                        height: MediaQuery.of(context).size.height*0.03,
                                      ),
                                      Text("Benefices Flixi",style: TextStyle(
                                          fontSize: 22
                                      ),),
                                      SizedBox(
                                        height: MediaQuery.of(context).size.height*0.03,
                                      ),
                                      Row(
                                        children: [
                                          Container(
                                            child: StreamBuilder(stream:Stream.fromFuture(Future((){
                                              return jou;
                                            })) ,

                                              builder: (context,snapshot){
                                                if(!snapshot.hasData){
                                                  return CircularProgressIndicator();
                                                }return Center(
                                                    child:  Row(
                                                      children: [
                                                        Text("   benefices: "+(jou.toString())+"da",style:TextStyle(

                                                            fontSize: 18
                                                        ),),


                                                      ],
                                                    )
                                                );
                                              },

                                            ),),
                                          Container(
                                            child: StreamBuilder(stream:Stream.fromFuture(Future((){
                                              return jou0;
                                            })) ,

                                              builder: (context,snapshot){
                                                if(!snapshot.hasData){
                                                  return CircularProgressIndicator();
                                                }return Center(
                                                    child:  Row(
                                                      children: [
                                                        Text("   total: "+(jou0.toString())+"da",style:TextStyle(

                                                            fontSize: 18
                                                        ),),


                                                      ],
                                                    )
                                                );
                                              },

                                            ),)
                                        ],
                                      )
                                    ],
                                  ),
                                )),
                                decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.all(Radius.circular(12))
                                ),
                                width: MediaQuery.of(context).size.width*0.25,
                                height:MediaQuery.of(context).size.height*0.2 ,

                              ),
                            ),
                            SizedBox(
                              width: MediaQuery.of(context).size.width*0.015,
                            ),
                            Card(
                              elevation: 15,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.all(Radius.circular(12))
                              ),
                              child: Container(

                                child:TextButton(

                                    onPressed: (){
                                      Navigator.push(
                                          context,
                                          MaterialPageRoute(builder: (context) =>anneee()));
                                    }, child:Center(
                                  child: Column(
                                    children: [
                                      SizedBox(
                                        height: MediaQuery.of(context).size.height*0.03,
                                      ),
                                      Text("benefices Payssera",style: TextStyle(
                                          fontSize: 22
                                      ),),
                                      SizedBox(
                                        height: MediaQuery.of(context).size.height*0.03,
                                      ),
                                      Row(
                                        children: [
                                          Container(
                                            child: StreamBuilder(stream:Stream.fromFuture(Future((){
                                              return jou1;
                                            })) ,

                                              builder: (context,snapshot){
                                                if(!snapshot.hasData){
                                                  return CircularProgressIndicator();
                                                }return Center(
                                                    child:  Row(
                                                      children: [
                                                        Text("   benefices: "+(jou1.toString())+"da",style:TextStyle(

                                                            fontSize: 18
                                                        ),),


                                                      ],
                                                    )
                                                );
                                              },

                                            ),),
                                          Container(
                                            child: StreamBuilder(stream:Stream.fromFuture(Future((){
                                              return jou11;
                                            })) ,

                                              builder: (context,snapshot){
                                                if(!snapshot.hasData){
                                                  return CircularProgressIndicator();
                                                }return Center(
                                                    child:  Row(
                                                      children: [
                                                        Text("   total: "+(jou11.toString())+"da",style:TextStyle(

                                                            fontSize: 18
                                                        ),),


                                                      ],
                                                    )
                                                );
                                              },

                                            ),)
                                        ],
                                      )
                                    ],
                                  ),
                                )),
                                decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.all(Radius.circular(12))
                                ),
                                width: MediaQuery.of(context).size.width*0.25,
                                height:MediaQuery.of(context).size.height*0.2 ,

                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: MediaQuery.of(context).size.height*0.03,
                      ),
                      Container(
                        child: Row(
                          children: [
                            Card(
                              elevation: 15,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.all(Radius.circular(12))
                              ),
                              child: Container(

                                child:TextButton(

                                    onPressed: (){
                                      Navigator.push(
                                          context,
                                          MaterialPageRoute(builder: (context) =>anneee()));
                                    }, child:Center(
                                  child: Column(
                                    children: [
                                      SizedBox(
                                        height: MediaQuery.of(context).size.height*0.03,
                                      ),
                                      Text("benefices pubg",style: TextStyle(
                                          fontSize: 22
                                      ),),
                                      SizedBox(
                                        height: MediaQuery.of(context).size.height*0.03,
                                      ),
                                      Row(
                                        children: [
                                          Container(
                                            child: StreamBuilder(stream:Stream.fromFuture(Future((){
                                              return jou2;
                                            })) ,

                                              builder: (context,snapshot){
                                                if(!snapshot.hasData){
                                                  return CircularProgressIndicator();
                                                }return Center(
                                                    child:  Row(
                                                      children: [
                                                        Text("   benefices: "+(jou2.toString())+"da",style:TextStyle(

                                                            fontSize: 18
                                                        ),),


                                                      ],
                                                    )
                                                );
                                              },

                                            ),),
                                          Container(
                                            child: StreamBuilder(stream:Stream.fromFuture(Future((){
                                              return jou22;
                                            })) ,

                                              builder: (context,snapshot){
                                                if(!snapshot.hasData){
                                                  return CircularProgressIndicator();
                                                }return Center(
                                                    child:  Row(
                                                      children: [
                                                        Text("   total: "+(jou22.toString())+"da",style:TextStyle(

                                                            fontSize: 18
                                                        ),),


                                                      ],
                                                    )
                                                );
                                              },

                                            ),)
                                        ],
                                      )
                                    ],
                                  ),
                                )),
                                decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.all(Radius.circular(12))
                                ),
                                width: MediaQuery.of(context).size.width*0.25,
                                height:MediaQuery.of(context).size.height*0.2 ,

                              ),
                            ),
                            SizedBox(
                              width: MediaQuery.of(context).size.width*0.015,
                            ),
                            Card(
                              elevation: 15,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.all(Radius.circular(12))
                              ),
                              child: Container(

                                child:TextButton(

                                    onPressed: (){
                                      Navigator.push(
                                          context,
                                          MaterialPageRoute(builder: (context) =>anneee()));
                                    }, child:Center(
                                  child: Column(
                                    children: [
                                      SizedBox(
                                        height: MediaQuery.of(context).size.height*0.03,
                                      ),
                                      Text("benefices Free Fire",style: TextStyle(
                                          fontSize: 22
                                      ),),
                                      SizedBox(
                                        height: MediaQuery.of(context).size.height*0.03,
                                      ),
                                      Row(
                                        children: [
                                          Container(
                                            child: StreamBuilder(stream:Stream.fromFuture(Future((){
                                              return jou3;
                                            })) ,

                                              builder: (context,snapshot){
                                                if(!snapshot.hasData){
                                                  return CircularProgressIndicator();
                                                }return Center(
                                                    child:  Row(
                                                      children: [
                                                        Text("   benefices: "+(jou3.toString())+"da",style:TextStyle(

                                                            fontSize: 18
                                                        ),),


                                                      ],
                                                    )
                                                );
                                              },

                                            ),),
                                          Container(
                                            child: StreamBuilder(stream:Stream.fromFuture(Future((){
                                              return jou33;
                                            })) ,

                                              builder: (context,snapshot){
                                                if(!snapshot.hasData){
                                                  return CircularProgressIndicator();
                                                }return Center(
                                                    child:  Row(
                                                      children: [
                                                        Text("   total: "+(jou33.toString())+"da",style:TextStyle(

                                                            fontSize: 18
                                                        ),),


                                                      ],
                                                    )
                                                );
                                              },

                                            ),)
                                        ],
                                      )
                                    ],
                                  ),
                                )),
                                decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.all(Radius.circular(12))
                                ),
                                width: MediaQuery.of(context).size.width*0.25,
                                height:MediaQuery.of(context).size.height*0.2 ,

                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: MediaQuery.of(context).size.height*0.03,
                      ),
                      Container(
                        child: Row(
                          children: [
                            Card(
                              elevation: 15,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.all(Radius.circular(12))
                              ),
                              child: Container(

                                child:TextButton(

                                    onPressed: (){
                                      Navigator.push(
                                          context,
                                          MaterialPageRoute(builder: (context) =>anneee()));
                                    }, child:Center(
                                  child: Column(
                                    children: [
                                      SizedBox(
                                        height: MediaQuery.of(context).size.height*0.03,
                                      ),
                                      Text("benefices photo copie",style: TextStyle(
                                          fontSize: 22
                                      ),),
                                      SizedBox(
                                        height: MediaQuery.of(context).size.height*0.03,
                                      ),
                                      Row(
                                        children: [
                                          Container(
                                            child: StreamBuilder(stream:Stream.fromFuture(Future((){
                                              return jou4;
                                            })) ,

                                              builder: (context,snapshot){
                                                if(!snapshot.hasData){
                                                  return CircularProgressIndicator();
                                                }return Center(
                                                    child:  Row(
                                                      children: [
                                                        Text("   benefices: "+(jou4.toString())+"da",style:TextStyle(

                                                            fontSize: 18
                                                        ),),


                                                      ],
                                                    )
                                                );
                                              },

                                            ),),
                                          Container(
                                            child: StreamBuilder(stream:Stream.fromFuture(Future((){
                                              return jou44;
                                            })) ,

                                              builder: (context,snapshot){
                                                if(!snapshot.hasData){
                                                  return CircularProgressIndicator();
                                                }return Center(
                                                    child:  Row(
                                                      children: [
                                                        Text("   total: "+(jou44.toString())+"da",style:TextStyle(

                                                            fontSize: 18
                                                        ),),


                                                      ],
                                                    )
                                                );
                                              },

                                            ),)
                                        ],
                                      )
                                    ],
                                  ),
                                )),
                                decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.all(Radius.circular(12))
                                ),
                                width: MediaQuery.of(context).size.width*0.25,
                                height:MediaQuery.of(context).size.height*0.2 ,

                              ),
                            ),
                            SizedBox(
                              width: MediaQuery.of(context).size.width*0.015,
                            ),
                            Card(
                              elevation: 15,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.all(Radius.circular(12))
                              ),
                              child: Container(

                                child:TextButton(

                                    onPressed: (){
                                      Navigator.push(
                                          context,
                                          MaterialPageRoute(builder: (context) =>anneee()));
                                    }, child:Center(
                                  child: Column(
                                    children: [
                                      SizedBox(
                                        height: MediaQuery.of(context).size.height*0.03,
                                      ),
                                      Text("autre benefices par  mois",style: TextStyle(
                                          fontSize: 22
                                      ),),
                                      SizedBox(
                                        height: MediaQuery.of(context).size.height*0.03,
                                      ),
                                      Row(
                                        children: [
                                          Container(
                                            child: StreamBuilder(stream:Stream.fromFuture(Future((){
                                              return jou5;
                                            })) ,

                                              builder: (context,snapshot){
                                                if(!snapshot.hasData){
                                                  return CircularProgressIndicator();
                                                }return Center(
                                                    child:  Row(
                                                      children: [
                                                        Text("   benefices: "+(jou5.toString())+"da",style:TextStyle(

                                                            fontSize: 18
                                                        ),),


                                                      ],
                                                    )
                                                );
                                              },

                                            ),),
                                          Container(
                                            child: StreamBuilder(stream:Stream.fromFuture(Future((){
                                              return jou55;
                                            })) ,

                                              builder: (context,snapshot){
                                                if(!snapshot.hasData){
                                                  return CircularProgressIndicator();
                                                }return Center(
                                                    child:  Row(
                                                      children: [
                                                        Text("   total: "+(jou55.toString())+"da",style:TextStyle(

                                                            fontSize: 18
                                                        ),),


                                                      ],
                                                    )
                                                );
                                              },

                                            ),)
                                        ],
                                      )
                                    ],
                                  ),
                                )),
                                decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.all(Radius.circular(12))
                                ),
                                width: MediaQuery.of(context).size.width*0.25,
                                height:MediaQuery.of(context).size.height*0.2 ,

                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                ),
              ),
            )

          ],
        ),
      ),
    );
  }
}
