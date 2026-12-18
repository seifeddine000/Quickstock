import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/src/services/asset_manifest.dart' as flutter_asset;
import 'package:google_fonts/src/asset_manifest.dart' as google_fonts_asset;
class adclientt extends StatefulWidget {
  const adclientt({Key? key}) : super(key: key);

  @override
  State<adclientt> createState() => _adclienttState();
}

class _adclienttState extends State<adclientt> {
  TextEditingController text0000 = TextEditingController();
  TextEditingController text3300 = TextEditingController();
  TextEditingController text4400 = TextEditingController();
  final formkey00 = GlobalKey<FormState>();

  Future adddataaclient() async {

    var response = await http.post(Uri.parse("http://localhost/jam3iya/addclient.php"), body: {
      "nom": text0000.text,
      "telephone": text3300.text,
    });
  }
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Form(
            key: formkey00,
            child: Column(
          children: [
            SizedBox(
              height: MediaQuery.of(context).size.height*0.005,
            ),
            TextFormField(

              controller: text0000,
              textInputAction: TextInputAction.next,
              decoration: InputDecoration(
                focusColor: Colors.red,
                fillColor: Colors.red,
                icon: Icon(
                  Icons.person,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(
                    Radius.circular(7),
                  ),
                ),
                hoverColor: Colors.red,
                hintText: "le nom et prenom",

                labelText: "le nom et prenom",
              ),

              // Only numbers can be entered
              validator: (text) {
                if (text == null || text.isEmpty) {
                  return 'Text is empty';
                }
                return null;
              },
            ),
            SizedBox(
              height: MediaQuery.of(context).size.height*0.002,
            ),
            TextFormField(

              controller: text3300,
              decoration: InputDecoration(
                focusColor: Colors.red,
                fillColor: Colors.red,
                icon: Icon(
                  Icons.phone,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(
                    Radius.circular(7),
                  ),
                ),
                hoverColor: Colors.red,
                hintText: "Telphone",
                helperText: "Telephone",
                labelText: "telephone",
              ),
              inputFormatters: <TextInputFormatter>[
                FilteringTextInputFormatter.digitsOnly
              ],
              // Only numbers can be entered
              validator: (text) {
                if (text == null || text.isEmpty) {
                  return 'Text is empty';
                }
                return null;
              },
            ),
            SizedBox(
              height: MediaQuery.of(context).size.height*0.01,
            ),

            CupertinoButton(
                child: Text("ajouter"),
                color: Colors.deepPurple,
                onPressed: (){
                  if(formkey00.currentState!.validate()){
                    setState(() {
                      adddataaclient().then((value) => (){
                        text0000.clear();
                        text3300.clear();
                      });
                    });

                  }


                }),
          ],
        ))
      ],
    );
  }
}
