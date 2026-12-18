import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:quickcounts/inscri/enter.dart';
import 'package:quickcounts/all/historique/userh.dart';
import 'package:quickcounts/all/opiration/parmaitre.dart';
import 'package:flutter/src/services/asset_manifest.dart' as flutter_asset;
import 'package:google_fonts/src/asset_manifest.dart' as google_fonts_asset;

class opp extends StatefulWidget {
  const opp({Key? key}) : super(key: key);

  @override
  _oppState createState() => _oppState();
}

class _oppState extends State<opp> {
  var boutique;

  getboutique()async{
    SharedPreferences boutiquee= await SharedPreferences.getInstance() ;
    boutique=boutiquee.getString("boutique");
    print(boutique);
  }
  double alphaa=100;
  var bluee=12;
  var greeen=142;
  var reed=240;
  getall()async{
    SharedPreferences aplpha= await SharedPreferences.getInstance() ;
    setState(() {
      alphaa=aplpha.getDouble("alpha")!;
      print(alphaa);

      bluee=aplpha.getInt("blue")!;
      print(bluee);
      reed=aplpha.getInt("red")!;
      print(reed);
      greeen=aplpha.getInt("green")!;
      print(greeen);
    });
  }
  @override
  void initState() {
    // TODO: implement initState
    getboutique();
    getall();
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color.fromRGBO(reed, greeen, bluee,alphaa),
        title: Text(
            'paramaitre',
            style: TextStyle(
              color: Colors.white,
              fontSize: 30,
              letterSpacing: 3,
            )

        ),
        centerTitle: true,
      ),
      body:SingleChildScrollView(
        child: Column(
          children: [
            Stack(

              children: [
                Container(
                  height: MediaQuery.of(context).size.height*1,
                  width:MediaQuery.of(context).size.width*1,
                  color: Colors.white,
                  child: Image.asset("image/persone.gif", fit: BoxFit.fill,),

                ),
                Container(
                  margin: EdgeInsets.only(top: MediaQuery.of(context).size.height*0.1,left: MediaQuery.of(context).size.width*0.05),
                  child:  Center(
                    child: Container(
                      child: Card(

                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.all(Radius.circular(15))
                        ),
                        elevation: 20,
                        child:Container(
                          width: MediaQuery.of(context).size.height*0.5,
                          child: Column(
                            children: [
                              SizedBox(
                                height: MediaQuery.of(context).size.height * 0.1,
                              ),
                              CupertinoButton(
                                  disabledColor: Colors.red,
                                  color: Colors.amberAccent,

                                  onPressed: () {
                                    Navigator.push(
                                        context,
                                        MaterialPageRoute(builder: (context) =>paramaitre()));
                                  }, child: Text("ajouter persone")),
                              SizedBox(
                                height: MediaQuery.of(context).size.height * 0.02,
                              ),
                              CupertinoButton(
                                  disabledColor: Colors.black,
                                  color: Colors.black,
                                  onPressed: () {
                                    Navigator.push(
                                        context,
                                        MaterialPageRoute(builder: (context) =>userh()));
                                  }, child: Text("le nembre persone")),
                              SizedBox(
                                height: MediaQuery.of(context).size.height * 0.1,
                              )
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                )
              ],
            )
          ],
        ),
      )




    );
  }
}
