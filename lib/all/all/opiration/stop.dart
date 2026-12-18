 import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
class stop extends StatefulWidget {
  const stop({Key? key}) : super(key: key);

  @override
  State<stop> createState() => _stopState();
}

class _stopState extends State<stop> {
  var langage2;
  Future get_langage()async {
    SharedPreferences langage = await SharedPreferences.getInstance();
    setState(() {
      langage2=langage.getString("langage");
      print(langage2);
    });
  }
  @override
  void initState() {
    setState(() {
      get_langage();
    });
    // TODO: implement initState
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor: Colors.red,
      body: Column(
        children: [
          Center(
            child: Icon(Icons.dangerous,color: Colors.white,size: 300,),
          ),
          Center(
            child: Text(langage2=="Francer"?"Vous n'êtes pas autorisé à entrer":"غير مسموح لك بالدخول",style: TextStyle(
              fontSize: MediaQuery.of(context).size.width*0.0500, color: Colors.white
            ),),
          )
        ],
      ),
    );
  }
}
