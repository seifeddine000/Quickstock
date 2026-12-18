import 'dart:convert';

import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/src/services/asset_manifest.dart' as flutter_asset;
import 'package:google_fonts/src/asset_manifest.dart' as google_fonts_asset;

class userh extends StatefulWidget {
  const userh({Key? key}) : super(key: key);

  @override
  _userhState createState() => _userhState();
}

class _userhState extends State<userh> {
  Future getdata()async{

    var response= await http.get(Uri.parse("http://localhost/jam3iya/user.php"));
    var responsebody= jsonDecode(response.body);
    return responsebody;
  }
  @override
  void initState() {
    // TODO: implement initState
    getboutique();
    getall();
    super.initState();
  }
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
  TextEditingController text1 = TextEditingController();
  TextEditingController text2 = TextEditingController();
  TextEditingController text3 = TextEditingController();
  TextEditingController text4 = TextEditingController();
  TextEditingController text5 = TextEditingController();
  Future edit_user(nom,prenom,date,card,mot_de_pass,id_user) async {
    print("oki");
    var response = await http.post(Uri.parse("http://localhost/jam3iya/modefie_user.php"), body: {

      "nom":nom,
      "prenom":prenom,
      "date":date,
      "card": card,
      "mot_de_pass":mot_de_pass,
      "id_user":id_user

    });
  }
  Future delet_user(id_user) async {
    print("oki");
    var response = await http.post(Uri.parse("http://localhost/jam3iya/supuser.php"), body: {
      "id_user":id_user

    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(

              children: [
                Container(
                  height: MediaQuery.of(context).size.height*1,
                  width:MediaQuery.of(context).size.width*1,
                  color: Colors.white,
                  child: Image.asset("image/Sans.gif",fit: BoxFit.fill ,),

                ),
                Container(
                  margin: EdgeInsets.only(top: MediaQuery.of(context).size.height*0.00,right: MediaQuery.of(context).size.width*0.2),
                  width:MediaQuery.of(context).size.width*0.4,
                  child:  Center(
                    child: Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.all(Radius.circular(20))
                      ),
                      elevation: 18,

                      child: SingleChildScrollView(
                        child: Column(
                          children: [
                            SizedBox(
                              height: MediaQuery.of(context).size.height*0.02
                            ),
                            Row(
                              children: [
                                SizedBox(
                                  width: MediaQuery.of(context).size.width*0.05,
                                ),
                                Container(
                                  width: MediaQuery.of(context).size.width*0.25 ,
                                  child: Center(
                                    child: CupertinoSearchTextField(

                                      placeholder: "telephone",
                                      style: TextStyle(
                                          fontSize: 15
                                      ),

                                    ),

                                  ),

                                ),
                                SizedBox(
                                  width: MediaQuery.of(context).size.width*0.02,
                                ),
                                CupertinoButton(child:Text("recherch"), color: Colors.green,padding: EdgeInsets.only(top:MediaQuery.of(context).size.height*0.001,bottom: MediaQuery.of(context).size.height*0.001,left: MediaQuery.of(context).size.height*0.03,right: MediaQuery.of(context).size.height*0.03),onPressed:(){

                                })
                              ],
                            ),

                            Container(


                              height:MediaQuery.of(context).size.height*0.75,
                              width: MediaQuery.of(context).size.height*0.9,
                              child: FutureBuilder(
                                future: getdata(),
                                builder:(BuildContext context , AsyncSnapshot snapshot){

                                  return  StreamBuilder(stream:Stream.fromFuture(Future((){
                                    return snapshot.data;
                                  })) ,


                                    builder: (context,snapshott){
                                      if(!snapshott.hasData){
                                        return Text("actve votre exmp ou wapserveur");
                                      }return ListView.builder(
                                        itemCount: snapshot.data.length,
                                        itemBuilder: (context, i) {
                                          return Column(
                                            children: [
                                              Container(
                                                child: ListTile(
                                                  title:  Row(
                                                    children: [
                                                      Text("nom: ${snapshot.data[i]['nom']}"),
                                                      SizedBox(
                                                        height: MediaQuery.of(context).size.height*0.02,
                                                      ),
                                                      Text(" prenom: ${snapshot.data[i]['prenom']}"),
                                                      SizedBox(
                                                        height: MediaQuery.of(context).size.height*0.02,
                                                      ),
                                                      IconButton(onPressed: (){
                                                       setState(() {
                                                         delet_user((snapshot.data[i]['id_user']).toString());
                                                       });
                                                      }, icon: Icon(FluentIcons.delete_12_filled,size: 20,color: Colors.red,)),
                                                      SizedBox(
                                                        height: MediaQuery.of(context).size.height*0.02,
                                                      ),
                                                      IconButton(onPressed: (){
                                                        showDialog(context: context, builder: (_)=>AlertDialog(
                                                          content: Container(
                                                            width: MediaQuery.of(context).size.width * 0.4,
                                                            child: Column(
                                                              children: [
                                                                SizedBox(
                                                                  height: MediaQuery.of(context).size.height * 0.02,
                                                                ),
                                                                Form(
                                                                    child: Container(
                                                                      width: MediaQuery.of(context).size.width * 0.3,
                                                                      child: Column(
                                                                        children: [
                                                                          SizedBox(
                                                                            height: MediaQuery.of(context).size.height*0.03,
                                                                          ),
                                                                          Center(
                                                                              child: StreamBuilder(stream:Stream.fromFuture(Future((){
                                                                                return num;
                                                                              })) ,


                                                                                builder: (context,snapshott){
                                                                                  if(!snapshott.hasData){
                                                                                    return Text("actve votre exmp ou wapserveur");
                                                                                  }return Center(
                                                                                    child: Text("information",style:TextStyle(
                                                                                      fontSize: 25,
                                                                                    ),),
                                                                                  );
                                                                                },

                                                                              )



                                                                          ),
                                                                          SizedBox(
                                                                            height: MediaQuery.of(context).size.height*0.02,
                                                                          ),
                                                                          TextFormField(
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
                                                                              hintText: "le prenom de persone",
                                                                              helperText: "le prenom de persone",
                                                                              labelText: "le prenom de persone",
                                                                            ),
                                                                            controller: text2,
                                                                          ),
                                                                          SizedBox(
                                                                            height:
                                                                            MediaQuery.of(context).size.height * 0.02,
                                                                          ),
                                                                          TextFormField(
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
                                                                              hintText: "le nom de persone",
                                                                              helperText: "nom de persone",
                                                                              labelText: "Nom",
                                                                            ),
                                                                            controller: text1,
                                                                          ),
                                                                          SizedBox(
                                                                            height:
                                                                            MediaQuery.of(context).size.height * 0.02,
                                                                          ),
                                                                          TextFormField(
                                                                            controller: text5,
                                                                            decoration: InputDecoration(
                                                                              focusColor: Colors.red,
                                                                              fillColor: Colors.red,
                                                                              icon: Icon(
                                                                                Icons.keyboard_control_sharp,
                                                                              ),
                                                                              border: OutlineInputBorder(
                                                                                borderRadius: BorderRadius.all(
                                                                                  Radius.circular(7),
                                                                                ),
                                                                              ),
                                                                              hoverColor: Colors.red,
                                                                              hintText: "mot de pass",
                                                                              helperText: "mot de pass",
                                                                              labelText: "mot de pass",
                                                                            ),
                                                                          ),
                                                                          SizedBox(
                                                                            height:
                                                                            MediaQuery.of(context).size.height * 0.02,
                                                                          ),
                                                                          TextFormField(
                                                                            controller: text3,
                                                                            decoration: InputDecoration(
                                                                              focusColor: Colors.red,
                                                                              fillColor: Colors.red,
                                                                              icon: Icon(
                                                                                Icons.date_range,
                                                                              ),
                                                                              border: OutlineInputBorder(
                                                                                borderRadius: BorderRadius.all(
                                                                                  Radius.circular(7),
                                                                                ),
                                                                              ),
                                                                              hoverColor: Colors.red,
                                                                              hintText: "date de naissance",
                                                                              helperText: "date de naissance",
                                                                              labelText: "date de naissance",
                                                                            ),
                                                                          ),
                                                                          SizedBox(
                                                                            height:
                                                                            MediaQuery.of(context).size.height * 0.02,
                                                                          ),
                                                                          TextFormField(
                                                                            controller: text4,
                                                                            decoration: InputDecoration(
                                                                              focusColor: Colors.red,
                                                                              fillColor: Colors.red,
                                                                              icon: Icon(
                                                                                Icons.phone_android,
                                                                              ),
                                                                              border: OutlineInputBorder(
                                                                                borderRadius: BorderRadius.all(
                                                                                  Radius.circular(7),
                                                                                ),
                                                                              ),
                                                                              hoverColor: Colors.red,
                                                                              hintText: "telephone",
                                                                              helperText: "telephonee",
                                                                              labelText: "telephone",
                                                                            ),
                                                                          ),
                                                                          SizedBox(
                                                                            height:
                                                                            MediaQuery.of(context).size.height * 0.02,
                                                                          ),
                                                                          CupertinoButton(
                                                                              child: Text("ajouter"),
                                                                              color: Colors.deepPurple,
                                                                              onPressed: () {
                                                                                setState(() {
                                                                                 edit_user(text1.text,text2.text,text3.text,text4.text,text5.text,(snapshot.data[i]['id_user']).toString()).then((value){
                                                                                    text1.clear();
                                                                                    text2.clear();
                                                                                    text3.clear();
                                                                                    text4.clear();
                                                                                    text5.clear();
                                                                                    print(snapshot.data[i]['id_user']);
                                                                                  });
                                                                                });

                                                                              }),
                                                                          SizedBox(
                                                                            height:
                                                                            MediaQuery.of(context).size.height * 0.01,
                                                                          ),

                                                                        ],
                                                                      ),
                                                                    ))
                                                              ],
                                                            ),
                                                          ),
                                                        ));

                                                      }, icon: Icon(FluentIcons.edit_16_filled,size: 20,color: Colors.orange,)),
                                                      SizedBox(
                                                        height: MediaQuery.of(context).size.height*0.02,
                                                      ),
                                                      IconButton(onPressed: (){
                                                        showDialog(context: context, builder: (_)=>AlertDialog(
                                                          content:Container(
                                                            height:MediaQuery.of(context).size.height*0.45 ,
                                                            width: MediaQuery.of(context).size.width*0.45 ,
                                                            child: Column(
                                                              children: [
                                                              Icon(
                                                                  FluentIcons.people_16_filled,
                                                                size:  MediaQuery.of(context).size.height*0.17,
                                                              ),
                                                                Row(
                                                                  children: [
                                                                    Text("Nom: ${snapshot.data[i]['nom']}",style: TextStyle(
                                                                      fontSize: MediaQuery.of(context).size.height*0.035 ,
                                                                    ),),
                                                                    SizedBox(
                                                                      width: MediaQuery.of(context).size.width*0.15,
                                                                    ),
                                                                    Text(" Prenom: ${snapshot.data[i]['prenom']}",style: TextStyle(
                                                                      fontSize: MediaQuery.of(context).size.height*0.035 ,
                                                                    )),
                                                                  ],
                                                                ),
                                                                Row(
                                                                  children: [
                                                                    Text("téléphone: ${snapshot.data[i]['card']}",style: TextStyle(
                                                                      fontSize: MediaQuery.of(context).size.height*0.035 ,
                                                                    ),),
                                                                    SizedBox(
                                                                      width: MediaQuery.of(context).size.width*0.1,
                                                                    ),
                                                                    Text("Mot de pass: ${snapshot.data[i]['mot_de_pass']}",style: TextStyle(
                                                                      fontSize: MediaQuery.of(context).size.height*0.035 ,
                                                                    )),
                                                                  ],
                                                                ),
                                                                Row(
                                                                  children: [
                                                                    Text("Role: ${snapshot.data[i]['role']}",style: TextStyle(
                                                                      fontSize: MediaQuery.of(context).size.height*0.035 ,
                                                                    ),),

                                                                  ],
                                                                ),
                                                              ],
                                                            ),
                                                          ) ,
                                                        ));

                                                      }, icon: Icon(FluentIcons.people_list_16_filled,size: 20,color: Colors.blueAccent,))

                                                    ],
                                                  ),
                                                  leading: CircleAvatar(
                                                    backgroundColor: Colors.deepOrange,
                                                    radius: MediaQuery.of(context).size.width * 0.017,
                                                    backgroundImage: AssetImage("image/homme.png"),
                                                  ),


                                                  onTap: (){

                                                  },


                                                ),

                                              ),
                                              Divider(),
                                            ],
                                          );
                                        },

                                      );
                                    },

                                  ) ;


                                },

                              ),


                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}
