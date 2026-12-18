import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:quickcounts/all/satate/test.dart';



class barr extends StatefulWidget {
  const barr({Key? key}) : super(key: key);

  @override
  _barrState createState() => _barrState();
}

class _barrState extends State<barr> {
  TextEditingController text1 = TextEditingController();
  TextEditingController text2 = TextEditingController();
  TextEditingController text3 = TextEditingController();
  TextEditingController text4 = TextEditingController();
  TextEditingController text5 = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepOrange,
        title: Text('Code bar',
            style: TextStyle(
              color: Colors.white,
              fontSize: 30,
              letterSpacing: 3,
            )),
        centerTitle: true,

      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              height:
              MediaQuery.of(context).size.height * 0.2,
            ),
            Center(
              child: Container(
                width: MediaQuery.of(context).size.width*0.4,
                  child: Column(
                children: [
                  TextFormField(
                    decoration: InputDecoration(
                      focusColor: Colors.red,
                      fillColor: Colors.red,
                      icon: Icon(
                        Icons.paste_rounded,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(
                          Radius.circular(7),
                        ),
                      ),
                      hoverColor: Colors.red,
                      hintText: "code bar de produit",
                      helperText: "code bar produit ",
                      labelText: "code bar de produit",
                    ),
                    controller: text5,
                  ),
                  TextFormField(
                    decoration: InputDecoration(
                      focusColor: Colors.red,
                      fillColor: Colors.red,
                      icon: Icon(
                        Icons.paste_rounded,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(
                          Radius.circular(7),
                        ),
                      ),
                      hoverColor: Colors.red,
                      hintText: "le nom de produit",
                      helperText: "le nom de produit",
                      labelText: "le nom de produit",
                    ),
                    controller: text1,
                  ),
                  TextFormField(
                    controller: text4,
                    decoration: InputDecoration(
                      focusColor: Colors.red,
                      fillColor: Colors.red,
                      icon: Icon(
                        Icons.monetization_on_sharp,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(
                          Radius.circular(7),
                        ),
                      ),
                      hoverColor: Colors.red,
                      hintText: "le prix avec benefice",
                      helperText: "le prix avec benefice",
                      labelText: "le prix avec benefice",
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
                    height:
                    MediaQuery.of(context).size.height * 0.02,
                  ),
                  CupertinoButton(
                      child: Text("ajouter"),
                      color: Colors.black,
                      onPressed: (){
                        showDialog(context: context, builder:(_)=>AlertDialog(
                          content:CodebareprinterSmall(text5.text,text4.text,text1.text,1,1,"") ,
                          actions: [
                            CupertinoButton(
                                child: Text("anuler"),
                                color: Colors.deepPurple,
                                onPressed: ()async{
                               Navigator.of(context).pop();

                                }),
                          ],
                        ));


                      }),

                ],
              )),
            ),
          ],
        ),
      ),
    );
  }
}
