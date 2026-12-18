import 'dart:convert';


import 'package:flutter/material.dart';
import 'package:quickcounts/inscri/enter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/cupertino.dart';

import 'package:flutter/services.dart';
import 'package:flutter/src/services/asset_manifest.dart' as flutter_asset;
import 'package:google_fonts/src/asset_manifest.dart' as google_fonts_asset;


import 'package:http/http.dart' as http;

class wind extends StatefulWidget {
  const wind({Key? key}) : super(key: key);

  @override
  _windState createState() => _windState();
}

class _windState extends State<wind> {
  bool pass=true;
  late List test=[] ;
  late Color color ;
  var boutique;

  getboutique()async{
    SharedPreferences boutiquee= await SharedPreferences.getInstance() ;
    boutique=boutiquee.getString("boutique");
    print(boutique);
  }
  var mott;
  setmotdepas(no)async{
    SharedPreferences mot= await SharedPreferences.getInstance();
    mot.setString("motdepass", no);
  }
  Future gedata()async{

    var response= await http.get(Uri.parse("http://localhost/jam3iya/user.php"));
    var responsebody= jsonDecode(response.body);
    test=responsebody;
    print(responsebody.toString());
    print("5555555555555555");

    return responsebody;
  }
  Future adddata( text1,text2,text4) async {

    var response = await http.post(Uri.parse("http://localhost/jam3iya/historique.php"), body: {

      "nom":text1,
      "prenom":text2,
      "card":text4,


    });
  }
  virifi()async{
    if (formkey.currentState!.validate()){
      for(int i=0;i<=test.length-1;i++){
        if(test[i]["card"]==Text1.text && test[i]["mot_de_pass"]==Text2.text ){
          var nom=test[i]["nom"];
          var prenom=test[i]["prenom"];
          var card=test[i]["card"];
          var role=test[i]["role"];
          print("******************");
          print(nom);
          print(prenom);
          print(card);
          print("******************");
          adddata(nom,prenom,card).then((value)async {
            if(role=="sdb"){
              print("yes");
              SharedPreferences mot= await SharedPreferences.getInstance();
              mot.setString("motdepass", "yes").then((value){
                Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) =>enter(boutique)));
              });


            }
            if(role!="sdb"){
              SharedPreferences mot= await SharedPreferences.getInstance();
              mot.setString("motdepass", "no").then((value){
                Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) =>enter(boutique)));
              });

            }
          });


        }
      }
    }
  }
  @override
  void initState() {
    // TODO: implement initState
    gedata();
    getboutique();

    super.initState();
  }
  final _formKey = GlobalKey<FormState>();
  TextEditingController Text1=TextEditingController();
  TextEditingController Text2=TextEditingController();
  final formkey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:  Container(
        child: SingleChildScrollView(
          child: Column(
            children: [

              Stack(
                children: [
                  Container(
                    width: MediaQuery.of(context).size.width*1,
                    height: MediaQuery.of(context).size.height*1,
                    child: Image.asset("image/entt.gif",fit: BoxFit.fill,),
                  ),
                  Container(
                    width: MediaQuery.of(context).size.width*0.3,
                    margin: EdgeInsets.only(top: MediaQuery.of(context).size.height*0.33,left: MediaQuery.of(context).size.width*0.35),

                    child: Card(
                      semanticContainer: true,

                      elevation: 10,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.all(Radius.circular(20))
                      ),
                      child: Column(
                        children: [
                          Container(
                            width: MediaQuery.of(context).size.width*0.23,


                            child: Form(
                                key: formkey,
                                child:Column(
                                  children: [
                                    SizedBox(
                                      height: MediaQuery.of(context).size.height*0.04,
                                    ),
                                    TextFormField(
                                      keyboardType: TextInputType.phone,
                                      textInputAction: TextInputAction.next,

                                      controller:Text1 ,
                                      validator: (val){
                                        if (val!.isEmpty){
                                          return "enter votre num de telephone";
                                        }else{
                                          return null;
                                        }
                                      },


                                    ),
                                    SizedBox(
                                      height: MediaQuery.of(context).size.height*0.02,
                                    ),
                                    TextFormField(

                                      textInputAction: TextInputAction.go,
                                      onTap: (){
                                        if (formkey.currentState!.validate()){
                                          for(int i=0;i<=test.length-1;i++){
                                            if(test[i]["card"]==Text1.text && test[i]["mot_de_pass"]==Text2.text ){
                                              var nom=test[i]["nom"];
                                              var prenom=test[i]["prenom"];
                                              var card=test[i]["card"];
                                              var role=test[i]["role"];
                                              print("******************");
                                              print(nom);
                                              print(prenom);
                                              print(card);
                                              print("******************");
                                              adddata(nom,prenom,card).then((value)async {
                                                if(role=="sdb"){
                                                  print("yesss");
                                                  SharedPreferences mot= await SharedPreferences.getInstance();
                                                  mot.setString("motdepass", "yes").then((value){
                                                    Navigator.pushReplacement(
                                                        context,
                                                        MaterialPageRoute(builder: (context) =>enter(boutique)));
                                                  });

                                                }
                                                if(role!="sdb"){
                                                  print("no");
                                                  SharedPreferences mot= await SharedPreferences.getInstance();
                                                  mot.setString("motdepass", "no").then((value){
                                                    Navigator.pushReplacement(
                                                        context,
                                                        MaterialPageRoute(builder: (context) =>enter(boutique)));
                                                  });

                                                }
                                              });


                                            }
                                          }
                                        }
                                      },



                                      controller:Text2 ,
                                      obscureText: pass,
                                      validator: (val){
                                        if (val!.isEmpty){
                                          return "enter votre mot de pass";
                                        }else{
                                          return null;
                                        }
                                      },
                                    ),
                                    SizedBox(
                                      height: MediaQuery.of(context).size.height*0.03,
                                    ),



                                    SizedBox(
                                      height: MediaQuery.of(context).size.height*0.07,
                                    ),
                                  ],
                                )),
                          )

                        ],
                      ),
                    ),
                  )
                ],
              ),
            ],
          ),
        ),
      ),
    );


  }
}
