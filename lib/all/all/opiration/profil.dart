import 'dart:convert';



import 'package:file_picker/file_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:quickcounts/inscri/enter.dart';
import 'package:flutter/src/services/asset_manifest.dart' as flutter_asset;
import 'package:google_fonts/src/asset_manifest.dart' as google_fonts_asset;

import 'package:http/http.dart' as http;

import 'dart:async';


import 'dart:io';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:quickcounts/inscri/inscrption.dart';

class pro extends StatefulWidget {
  const pro({Key? key}) : super(key: key);

  @override
  _proState createState() => _proState();
}

class _proState extends State<pro> {
  addinforamtion()async{
    SharedPreferences inf= await SharedPreferences.getInstance();
    SharedPreferences inff= await SharedPreferences.getInstance();
    SharedPreferences infff= await SharedPreferences.getInstance();
    SharedPreferences logo= await SharedPreferences.getInstance();
    SharedPreferences NIF= await SharedPreferences.getInstance();
    SharedPreferences SIF= await SharedPreferences.getInstance();
    SharedPreferences RCN= await SharedPreferences.getInstance();
    SharedPreferences Adrasse= await SharedPreferences.getInstance();

    inf.setString("boutique",Text1.text);
    inff.setString("telephone",Text2.text);
    infff.setString("facebook",Text3.text);
    logo.setString("logo",photo);
    RCN.setString("RCN",RCN1.text);
    NIF.setString("NIF", NIF1.text);
    SIF.setString("SIF", SIF1.text);
    Adrasse.setString("adrasse",adrasse.text);

  }


  var vir;
  ent()async{
    vir="yes";
    SharedPreferences inf= await SharedPreferences.getInstance();
    inf.setString("vir",vir);

  }
  var photo;

  bool pass=true;
  late List test ;
  Future gedata()async{

    var response= await http.get(Uri.parse("http://localhost/jam3iya/user.php"));
    var responsebody= jsonDecode(response.body);
    test=responsebody;


    return responsebody;
  }
  Future adddata( text1,text2,text4) async {

  }
  var valuechose;
  List listitem = ["telphone",'vetement',"Cosmitique"];
//  Client client=Client();

  // create some values
  Color pickerColor = const Color(0xff443a49);
  var currentColor ;
  void changeColor(Color color) {
    setState(() => pickerColor = color);
  }
  getboutique()async{
    SharedPreferences boutiquee= await SharedPreferences.getInstance() ;
    vir=boutiquee.getString("vir");
    if(vir=="yes"){
      Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) =>  LoginScreen()));
    }
  }

  @override
  void initState() {
    // TODO: implement initState


    super.initState();
  }
  TextEditingController Text1=TextEditingController();
  TextEditingController Text2=TextEditingController();
  TextEditingController Text3=TextEditingController();
  TextEditingController NIF1=TextEditingController();
  TextEditingController SIF1=TextEditingController();
  TextEditingController RCN1=TextEditingController();
  TextEditingController adrasse=TextEditingController();
  final formkey = GlobalKey<FormState>();
  int carrentStepss=0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("profile de boutique"),
      ),
        body:SingleChildScrollView(
          child: Stack(
            children: [
              SizedBox(
                width: MediaQuery.of(context).size.width*1,
                height: MediaQuery.of(context).size.height*1,
                child: Image.asset("image/inss2.gif",fit: BoxFit.cover,),
              ),
              Container(
                margin: EdgeInsets.only(top: MediaQuery.of(context).size.height*0.2,left: MediaQuery.of(context).size.width*0.3),
                width: MediaQuery.of(context).size.width*0.4,
                height: MediaQuery.of(context).size.height*0.75,
                child: Card(
                  semanticContainer: true,
                  color: Colors.white54,
                  elevation: 10,
                  shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.all(Radius.circular(20))
                  ),
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        SizedBox(
                          width: MediaQuery.of(context).size.width*0.23,


                          child: Form(
                              key: formkey,
                              child:Column(
                                children: [
                                  SizedBox(
                                    height: MediaQuery.of(context).size.height*0.04,
                                  ),
                                  TextFormField(
                                    textInputAction: TextInputAction.continueAction,


                                    decoration: const InputDecoration(
                                      focusColor: Colors.red,
                                      fillColor: Colors.red,
                                      icon: Icon(
                                        Icons.add_business_rounded,

                                      ),
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.all(Radius.circular(7),

                                        ),


                                      ),
                                      hoverColor: Colors.red,
                                      hintText: "le nom de boutique",


                                      labelText: "le nom de boutique",





                                    ),
                                    controller:Text1 ,
                                    validator: (val){
                                      if (val!.isEmpty){
                                        return "enter votre nom de boutique";
                                      }else{
                                        return null;
                                      }
                                    },


                                  ),
                                  SizedBox(
                                    height: MediaQuery.of(context).size.height*0.02,
                                  ),

                                  SizedBox(
                                    height: MediaQuery.of(context).size.height*0.02,
                                  ),
                                  TextFormField(
                                    textInputAction: TextInputAction.continueAction,


                                    decoration: const InputDecoration(
                                      focusColor: Colors.red,
                                      fillColor: Colors.red,
                                      icon: Icon(
                                        Icons.phone,

                                      ),
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.all(Radius.circular(7),

                                        ),


                                      ),
                                      hoverColor: Colors.red,
                                      hintText: "telephone",


                                      labelText: "telephone",





                                    ),
                                    controller:Text2 ,
                                    validator: (val){
                                      if (val!.isEmpty){
                                        return "enter votre nom de boutique";
                                      }else{
                                        return null;
                                      }
                                    },


                                  ),
                                  SizedBox(
                                    height: MediaQuery.of(context).size.height*0.02,
                                  ),
                                  TextFormField(
                                    textInputAction: TextInputAction.continueAction,


                                    decoration: const InputDecoration(
                                      focusColor: Colors.red,
                                      fillColor: Colors.red,
                                      icon: Icon(
                                        Icons.facebook,

                                      ),
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.all(Radius.circular(7),

                                        ),


                                      ),
                                      hoverColor: Colors.red,
                                      hintText: "le lien de facebook",


                                      labelText: "le lien de facebook",





                                    ),
                                    controller:Text3 ,
                                    validator: (val){
                                      if (val!.isEmpty){
                                        return "enter votre nom de boutique";
                                      }else{
                                        return null;
                                      }
                                    },


                                  ),
                                  SizedBox(
                                    height: MediaQuery.of(context).size.height*0.02,
                                  ),
                                  TextFormField(
                                    textInputAction: TextInputAction.continueAction,


                                    decoration: const InputDecoration(
                                      focusColor: Colors.red,
                                      fillColor: Colors.red,
                                      icon: Icon(
                                        Icons.add_business_rounded,

                                      ),
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.all(Radius.circular(7),

                                        ),


                                      ),
                                      hoverColor: Colors.red,
                                      hintText: "le SIF de boutique",


                                      labelText: "le SIF de boutique",





                                    ),
                                    controller:SIF1 ,
                                    validator: (val){
                                      if (val!.isEmpty){
                                        return "enter votre nom de boutique";
                                      }else{
                                        return null;
                                      }
                                    },


                                  ),
                                  SizedBox(
                                    height: MediaQuery.of(context).size.height*0.02,
                                  ),
                                  TextFormField(
                                    textInputAction: TextInputAction.continueAction,


                                    decoration: const InputDecoration(
                                      focusColor: Colors.red,
                                      fillColor: Colors.red,
                                      icon: Icon(
                                        Icons.add_business_rounded,

                                      ),
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.all(Radius.circular(7),

                                        ),


                                      ),
                                      hoverColor: Colors.red,
                                      hintText: "NIF de votre boutique",


                                      labelText: "NIF de votre boutique",





                                    ),
                                    controller:NIF1 ,
                                    validator: (val){
                                      if (val!.isEmpty){
                                        return "enter votre NIF de votre boutique";
                                      }else{
                                        return null;
                                      }
                                    },


                                  ),
                                  SizedBox(
                                    height: MediaQuery.of(context).size.height*0.02,
                                  ),
                                  TextFormField(
                                    textInputAction: TextInputAction.continueAction,


                                    decoration: const InputDecoration(
                                      focusColor: Colors.red,
                                      fillColor: Colors.red,
                                      icon: Icon(
                                        Icons.add_business_rounded,

                                      ),
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.all(Radius.circular(7),

                                        ),


                                      ),
                                      hoverColor: Colors.red,
                                      hintText: "votre adrasse ",


                                      labelText: "votre adrasse ",





                                    ),
                                    controller:adrasse ,
                                    validator: (val){
                                      if (val!.isEmpty){
                                        return "enter votre Adrasse";
                                      }else{
                                        return null;
                                      }
                                    },


                                  ),
                                  SizedBox(
                                    height: MediaQuery.of(context).size.height*0.02,
                                  ),
                                  TextFormField(
                                    textInputAction: TextInputAction.continueAction,


                                    decoration: const InputDecoration(
                                      focusColor: Colors.red,
                                      fillColor: Colors.red,
                                      icon: Icon(
                                        Icons.add_business_rounded,

                                      ),
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.all(Radius.circular(7),

                                        ),


                                      ),
                                      hoverColor: Colors.red,
                                      hintText: "votre RCN ",


                                      labelText: "votre RCN ",





                                    ),
                                    controller:RCN1 ,
                                    validator: (val){
                                      if (val!.isEmpty){
                                        return "enter votre RCN";
                                      }else{
                                        return null;
                                      }
                                    },


                                  ),

                                  SizedBox(
                                    height: MediaQuery.of(context).size.height*0.03,
                                  ),
                                  CupertinoButton(

                                      color: Colors.red ,onPressed:()async{
                                    /* Account account = Account(client);

                                  User user = await account
                                      .create(
                                      userId: 'unique()',
                                      email: 'me@appwrite.io',
                                      password: 'password',
                                      name: 'My Name'
                                  );*/
                                    addinforamtion();
                                    ent();

                                    Navigator.pushReplacement(
                                        context,
                                        MaterialPageRoute(builder: (context) =>   LoginScreen()));
                                  },

                                      child: const Text("NEXT")),

                                ],
                              )),
                        )

                      ],
                    ),
                  ),
                ),
              ),
              Container(
                margin: EdgeInsets.only(top: MediaQuery.of(context).size.height*0.05,left: MediaQuery.of(context).size.width*0.44),
                child:TextButton(onPressed:()async{
                  FilePickerResult? result = await FilePicker.platform.pickFiles(
                    type: FileType.custom,
                    allowedExtensions: ['jpg', 'png', 'gif'],
                  );
                  setState(() {
                    // photo=File("${result?.paths.first}");
                    photo=result?.paths.first;
                  });

                }, child:Stack(
                  children: [
                    Container(
                        margin: EdgeInsets.only(left: MediaQuery.of(context).size.width*0.02,top: MediaQuery.of(context).size.height*0.0),
                        child: Icon(Icons.add_business_rounded,size: MediaQuery.of(context).size.width*0.07,)),
                    Container(
                      margin: EdgeInsets.only(left: MediaQuery.of(context).size.width*0.0),
                      child: CircleAvatar(
                        backgroundImage: photo==null?null:FileImage(File("$photo")),
                        radius: MediaQuery.of(context).size.width*0.05,
                        backgroundColor: Colors.black38,
                      ),
                    )
                  ],
                )),
              ),
            ],
          ),
        )
    );
  }
}
