import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/src/services/asset_manifest.dart' as flutter_asset;
import 'package:google_fonts/src/asset_manifest.dart' as google_fonts_asset;


class rd extends StatefulWidget{
  @override
  State<rd> createState() => _rdState();
}

class _rdState extends State<rd> {
  @override
  Widget build(BuildContext context) {
    return Home();
  }
}

class Home extends  StatefulWidget {
  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  String? gender;
  Future getlangage(lanagae)async{
    SharedPreferences langage= await SharedPreferences.getInstance() ;
    langage.setString("langage", lanagae);

  }//no radio button will be selected
  //String gender = "male"; //if you want to set default value
  @override
  Widget build(BuildContext context) {
    return  Container(

      child:
      Column(
        children: [


          RadioListTile(
            title: Text("العربية"),
            value: "arabe",
            groupValue: gender,
            onChanged: (value){
              setState(() {
                gender = value.toString();
                print(value.toString());
                setState(() {
                  getlangage(value.toString());
                });
              });
            },
          ),

          RadioListTile(
            title: Text("Francais"),
            value: "Francer",
            groupValue: gender,
            onChanged: (value){
              setState(() {
                gender = value.toString();
                print(value.toString());
                setState(() {
                  getlangage(value.toString());
                });
              });
            },
          ),


        ],
      ),
    );
  }
}