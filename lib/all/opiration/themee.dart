import 'package:quickcounts/all/all/opiration/home.dart';
import 'package:quickcounts/all/opiration/parametres.dart';
import 'package:quickcounts/inscri/enter.dart';
import 'package:adaptive_theme/adaptive_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';
import 'package:flutter/src/services/asset_manifest.dart' as flutter_asset;
import 'package:google_fonts/src/asset_manifest.dart' as google_fonts_asset;
import 'package:shared_preferences/shared_preferences.dart';
class themee extends StatefulWidget {
  const themee({Key? key}) : super(key: key);

  @override
  _themeeState createState() => _themeeState();
}

class _themeeState extends State<themee> {
  Color pickerColor = Color(0xff443a49);
  Color currentColor = Color(0xff443a49);
  void changeColor(Color color) {
    setState(() => pickerColor = color);
  }
setalphacolors(double alpha)async{
  SharedPreferences aplpha= await SharedPreferences.getInstance() ;
  aplpha.setDouble("alpha", alpha);

}
setgreencolors(green)async{
    SharedPreferences aplpha= await SharedPreferences.getInstance() ;
    aplpha.setInt("green",green);

  }
  setblueolors(blue)async{
    SharedPreferences aplpha= await SharedPreferences.getInstance() ;
    aplpha.setInt("blue", blue);

  }
  setalredolors(red)async{
    SharedPreferences aplpha= await SharedPreferences.getInstance() ;
    aplpha.setInt("red", red);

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
    setState(() {
      getall();
      getboutique();
    });
  }
  var boutique;
  getboutique()async{
    SharedPreferences boutiquee= await SharedPreferences.getInstance() ;
    boutique=boutiquee.getString("boutique");
    print("ssssssss$boutique");
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color.fromRGBO(reed, greeen, bluee,alphaa),
        title: Text(
            'Theme',
            style:TextStyle(
              color: Colors.white,
              fontSize: 30,
              letterSpacing: 3,
            )

        ),
        centerTitle: true,

      ),
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              height: MediaQuery.of(context).size.height*0.15,
            ),
            Row(
              children: [ SizedBox(
                width: MediaQuery.of(context).size.width*0.1,
              ),
                ElevatedButton(
                    onPressed: (){
                  print("ssss");
                 setState(() {
                   AdaptiveTheme.of(context).toggleThemeMode();
                 });

                }, child: Container(

                    width: MediaQuery.of(context).size.width*0.2,
                    height: MediaQuery.of(context).size.height*0.3,
                    child: Center(child: Text(
                        'Mode Nuit',
                        style: TextStyle(
                           color:Colors.white,
                          fontSize: 20,
                          letterSpacing: 3,
                        ),


                    )))),
                SizedBox(
                  width: MediaQuery.of(context).size.width*0.1,
                ),
                ElevatedButton(


                    onPressed: (){
                  print("ssss");
                  setState(() {
                    showDialog(context: context, builder:(_)=>AlertDialog(
                      title: const Text('Pick a color!'),
                      content: SingleChildScrollView(
                        child: ColorPicker(
                          pickerColor: pickerColor,
                          onColorChanged: changeColor,
                        ),
                      ),
                      actions: <Widget>[
                        ElevatedButton(

                          child: const Text('Got it'),
                          onPressed: () {
                            setState(() => currentColor = pickerColor);
                            print(pickerColor.alpha);
                           setState(() {
                            setalphacolors(pickerColor.opacity);
                            setalredolors(pickerColor.red);
                            setblueolors(pickerColor.blue);
                            setgreencolors(pickerColor.green);
                            Navigator.of(context).pop();
                          });

                          },
                        ),
                      ],
                    ));
                  });

                }, child: Container(

                    decoration: BoxDecoration(
                        color:  Color.fromARGB(pickerColor.alpha, pickerColor.red, pickerColor.green, pickerColor.blue),
                        borderRadius: BorderRadius.all(Radius.circular(20))
                    ),
                    width: MediaQuery.of(context).size.width*0.2,
                    height: MediaQuery.of(context).size.height*0.3,
                    child: Center(child: Text(
                        'la Couleur du Theme',
                        style: TextStyle(
                          color:Colors.white,

                          fontSize: 20,
                          letterSpacing: 3,
                        )

                    )))),

              ],
            )
          ],
        ),
      ),
    );
  }
}
