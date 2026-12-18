import 'dart:async';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_typeahead/flutter_typeahead.dart';
import 'package:quickcounts/all/enter3.dart';
import 'package:quickcounts/all/opiration/clientvoi.dart';
import 'package:quickcounts/all/opiration/reparation2.dart';
import 'package:quickcounts/controleur/Pdfgerater.dart';
import 'package:quickcounts/controleur/dashbord.dart';
import 'package:quickcounts/inscri/TICKETBOUTIQUE.dart';
import 'package:flutter/material.dart ';
import 'package:quickcounts/all/opiration/codebarrrr.dart';
import 'datarecherche.dart';
import '../all/opiration/add.dart';
import 'package:quickcounts/inscri/numiro.dart';

class enter extends StatefulWidget {
  late Color color;

  var boutique;

  enter(this.boutique);

  @override
  _enterState createState() => _enterState();
}

class _enterState extends State<enter> {
  DashController dashbordcontroleur= Get.put(DashController());
  generatpdf pdfcontroleur =Get.put(generatpdf());
  final formkey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) => RawKeyboardListener(
      focusNode: FocusNode(),
      autofocus: false,
      onKey: (event) {
        if (event.isKeyPressed(LogicalKeyboardKey.f1)) {
          setState(() {

            dashbordcontroleur. getventee();
          //  dashbordcontroleur.testbuton = "false";

            setState(() {

            });
          });
          setState(() {
            dashbordcontroleur.  testbuton = "true";
            dashbordcontroleur.  element2.clear();
            dashbordcontroleur.  nom_de_produit.clear();
            dashbordcontroleur.  element.clear();
            dashbordcontroleur.  r = 0;
            dashbordcontroleur. qtprod.clear();
            dashbordcontroleur. all .value= 0;
            dashbordcontroleur. crid.value  = 0;
            // print("test");

            dashbordcontroleur. focusNode1.requestFocus();
            dashbordcontroleur. focusNode2.requestFocus();
            //print(testbuton);
          });
        }
        if (event.isKeyPressed(LogicalKeyboardKey.f2)) {
          //print("bon recu");
        }
        if (event.isKeyPressed(LogicalKeyboardKey.f3)) {
          // print("seif");

          showDialog(
              context: context,
              builder: (_) => AlertDialog(
                    title: const Text("Retour"),
                    content: SizedBox(
                      width: MediaQuery.of(context).size.width * 0.25,
                      child: TextFormField(
                          decoration: InputDecoration(
                            hintText: dashbordcontroleur. langage2 == "Francer"
                                ? "enter le code bar de produit"
                                : "أدخل الرمز الشريطي للمنتج",
                          ),
                          controller: dashbordcontroleur. ventedetale,
                          onChanged: (text) {
                            boucle_rtour:
                            for (var i = 0; i <= dashbordcontroleur. ventelist2.length - 1; i++) {
                              if (dashbordcontroleur. ventelist2[i]["codebar"] == text) {
                                try {
                                  if (dashbordcontroleur. ventelist2[i]["codebar"] == text &&
                                      double.parse(dashbordcontroleur. ventelist2[i]['retour']) <=
                                          0) {
                                   /* setState(() {
                                      dashbordcontroleur. addata(
                                              "${dashbordcontroleur. ventelist2[i]['nomproduit']}(R)",
                                              (dashbordcontroleur. ventelist2[i]['prixg']),
                                          dashbordcontroleur.  ventelist2[i]['prixt'],
                                          dashbordcontroleur.  ventelist2[i]['prixbene'],
                                          dashbordcontroleur. ventelist2[i]['id'],
                                          dashbordcontroleur.  ventelist2[i]['codebar'],
                                              (i + 1).toString(),
                                          dashbordcontroleur. userb,
                                          dashbordcontroleur. typeboytique == "vetement"
                                                  ? dashbordcontroleur. ventelist2[i]['taille']
                                                  : "null",
                                          dashbordcontroleur.  ventelist2[i]['codebar'],
                                          dashbordcontroleur.  ventelist2[i]['verssement'],
                                          dashbordcontroleur.  ventelist2[i]['cridi'],
                                          dashbordcontroleur. ventelist2[i]['prixt'],
                                          dashbordcontroleur. ventelist2[i]['qt'],
                                          dashbordcontroleur. nom_de_produit[i]['prixg2'],
                                          dashbordcontroleur. nom_de_produit[i]['prixbini2'])
                                          .then((value) {
                                        dashbordcontroleur.  cri2((dashbordcontroleur. ventelist2[i]["idd"]).toString())
                                            .then((value) {
                                          dashbordcontroleur. ventedetale.clear();

                                          dashbordcontroleur. text33.clear();
                                        });
                                      });
                                    });*/
                                    break boucle_rtour;
                                  }
                                } on Exception catch (e) {}

                                //;
                              }
                            }
                          }),
                    ),
                  ));
          dashbordcontroleur.  focusNode1.requestFocus();
        }
        if (event.isKeyPressed(LogicalKeyboardKey.f4)) {
          //print("bouragbi");
          setState(() {
            showDialog(
                context: context,
                builder: (_) => AlertDialog(
                      content: SizedBox(
                        width: MediaQuery.of(context).size.width * 0.25,
                        child: SingleChildScrollView(
                          child: Form(
                            child: Column(
                              children: [
                                SizedBox(
                                  width:
                                      MediaQuery.of(context).size.width * 0.02,
                                ),
                                SizedBox(
                                  width:
                                      MediaQuery.of(context).size.width * 0.2,
                                  child: TextFormField(
                                    textInputAction: TextInputAction.next,
                                    validator: (text) {
                                      if (text == null || text.isEmpty) {
                                        return dashbordcontroleur. langage2 == "Francer"
                                            ? 'Text est vide'
                                            : "النص فارغ";
                                      }
                                      return null;
                                    },
                                    onTap: () {
                                      setState(() {});
                                    },
                                    onChanged: (text) {
                                      // print(text);
                                      setState(() {
                                        for (int i = 0;
                                            i <= dashbordcontroleur. Clinet.length - 1;
                                            i++) {
                                          if (text ==
                                              dashbordcontroleur. Clinet[i]["numtelephone"]) {
                                            dashbordcontroleur.  nom = dashbordcontroleur. Clinet[i]["nom"];
                                            dashbordcontroleur.  telephone =
                                            dashbordcontroleur.  Clinet[i]["numtelephone"];
                                            Navigator.of(context).pop();
                                            setState(() {
                                              if (dashbordcontroleur. element2.isNotEmpty) {
                                                setState(() {
                                                  for (var i = 0;
                                                      i <=dashbordcontroleur.  element2.length - 1;
                                                      i++) {
                                                    dashbordcontroleur.  addataclient(
                                                        dashbordcontroleur. element2[i]
                                                                ['nomproduit'],
                                                        dashbordcontroleur.  element2[i]
                                                                ['prixg'],
                                                        dashbordcontroleur. element2[i]
                                                                ['prixt'],
                                                        dashbordcontroleur. element2[i]
                                                                ['priixbini'],
                                                        dashbordcontroleur.  element2[i]['id'],
                                                        dashbordcontroleur. element2[i]
                                                                ['codebar'],
                                                        dashbordcontroleur. nom,
                                                        dashbordcontroleur.  telephone)
                                                        .then((value) => {
                                                      dashbordcontroleur.   datavente.clear(),
                                                            });
                                                    if (dashbordcontroleur. qtprod.contains(
                                                        dashbordcontroleur.  element2[i]) ==
                                                        false) {
                                                      dashbordcontroleur. qtprod.add(dashbordcontroleur. element2[i]);

                                                      for (var x = 0;
                                                          x <=
                                                              dashbordcontroleur. qtprod.length - 1;
                                                          x++) {
                                                        dashbordcontroleur.  r = 0;
                                                        for (var z = 0;
                                                            z <=
                                                                dashbordcontroleur. element2.length -
                                                                    1;
                                                            z++) {
                                                          if (dashbordcontroleur. qtprod[x] ==
                                                              dashbordcontroleur.  element2[z]) {
                                                            dashbordcontroleur.  r = dashbordcontroleur. r + 1;
                                                          }
                                                        }
                                                        dashbordcontroleur. qtprod[x]["qt"] =
                                                            dashbordcontroleur.   r.toString();
                                                      }
                                                      //print("ssssssqt$r");
                                                    }
                                                  }
                                                });
                                              } else {
                                                setState(() {
                                                  dashbordcontroleur. all .value= 0;
                                                  dashbordcontroleur. sub .value= 0;
                                                  dashbordcontroleur. element2.clear();
                                                  dashbordcontroleur. element.clear();
                                                  dashbordcontroleur.  crid.value  = 0;
                                                  dashbordcontroleur. rest .value= 0;
                                                  dashbordcontroleur. r = 0;
                                                  dashbordcontroleur. qtprod.clear();
                                                });
                                                //  print("goddd");
                                              }
                                            });
                                            showDialog(
                                                context: context,
                                                builder: (_) => AlertDialog(
                                                      content: dashbordcontroleur. typeboytique ==
                                                              "vetement"
                                                          ? codebou(
                                                              widget.boutique,
                                                          dashbordcontroleur. all,
                                                          dashbordcontroleur. qtprod,
                                                              (dashbordcontroleur. all -dashbordcontroleur.  crid.value ) ==
                                                                  dashbordcontroleur.  all
                                                                  ? 0.0
                                                                  : (dashbordcontroleur. all -
                                                                  dashbordcontroleur. crid.value ),
                                                          dashbordcontroleur.  crid.value ,
                                                          dashbordcontroleur.  nom,
                                                          dashbordcontroleur. prenom,
                                                          dashbordcontroleur. telephone,
                                                          dashbordcontroleur.   num1 *
                                                                  99 *
                                                                  98 *
                                                                  09 *
                                                                  07)
                                                          : code(
                                                              widget.boutique,
                                                          dashbordcontroleur.  all,
                                                          dashbordcontroleur. qtprod,
                                                              (dashbordcontroleur. all -dashbordcontroleur.  crid.value ) ==
                                                                  dashbordcontroleur.   all
                                                                  ? 0.0
                                                                  : (dashbordcontroleur. all -
                                                                  dashbordcontroleur.  crid.value ),
                                                          dashbordcontroleur.  crid.value ,
                                                          dashbordcontroleur.  nom,
                                                          dashbordcontroleur.  prenom,
                                                          dashbordcontroleur. telephone,
                                                          dashbordcontroleur. num1 *
                                                                  99 *
                                                                  98 *
                                                                  09 *
                                                                  07),
                                                      actions: [
                                                        CupertinoButton(
                                                            color: Colors.amber,
                                                            onPressed: () {
                                                              setState(() {
                                                                dashbordcontroleur.  element2
                                                                    .clear();
                                                                dashbordcontroleur.  element.clear();
                                                                dashbordcontroleur.  all.value = 0;
                                                                dashbordcontroleur.  crid.value = 0;
                                                                dashbordcontroleur.  r = 0;
                                                                dashbordcontroleur. qtprod.clear();
                                                                Navigator.of(
                                                                        context)
                                                                    .pop();
                                                              });
                                                            },
                                                            child: Text(
                                                                dashbordcontroleur. langage2 ==
                                                                        "Francer"
                                                                    ? "vente"
                                                                    : "بيع"))
                                                      ],
                                                    ));
                                          }
                                        }
                                      });
                                    },
                                    controller:dashbordcontroleur.  text001,
                                    decoration: InputDecoration(
                                      focusColor: Colors.red,
                                      fillColor: Colors.red,
                                      icon: const Icon(
                                        Icons.phone,
                                      ),
                                      border: const OutlineInputBorder(
                                        borderRadius: BorderRadius.all(
                                          Radius.circular(7),
                                        ),
                                      ),
                                      hoverColor: Colors.red,
                                      hintText: dashbordcontroleur. langage2 == "Francer"
                                          ? "telephone"
                                          : "هاتف",
                                      helperText: dashbordcontroleur. langage2 == "Francer"
                                          ? "telephone"
                                          : "هاتف",
                                      labelText: dashbordcontroleur. langage2 == "Francer"
                                          ? "telephone"
                                          : "هاتف",
                                    ),
                                    // Only numbers can be entered
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ));
          });
        }
        if (event.isKeyPressed(LogicalKeyboardKey.f5)) {
          // print("seif");
          // print(testbuton);
          setState(() {
            //  getventee();
            dashbordcontroleur.  testbuton = "false";

            setState(() {
              if (dashbordcontroleur. element2.isNotEmpty) {
               /* setState(() {
                  for (var i = 0; i <= dashbordcontroleur. element2.length - 1; i++) {
                    dashbordcontroleur. addata(
                        dashbordcontroleur. nom_de_produit[i]['nomproduit'],
                        dashbordcontroleur. nom_de_produit[i]['prixg'],
                        dashbordcontroleur. nom_de_produit[i]['prixt'],
                        dashbordcontroleur. nom_de_produit[i]['priixbini'],
                        dashbordcontroleur. nom_de_produit[i]['id'],
                        dashbordcontroleur. nom_de_produit[i]['codebar'],
                            (i + 1).toString(),
                        dashbordcontroleur. userb,
                        dashbordcontroleur. typeboytique == "vetement"
                                ? dashbordcontroleur. nom_de_produit[i]['taille']
                                : "null",
                            (dashbordcontroleur. num1 * 99 * 98 * 09 * 07).toString(),
                        dashbordcontroleur. nom_de_produit[i]['verssement'],
                        dashbordcontroleur. nom_de_produit[i]['cridi'],
                            "0",
                        dashbordcontroleur. nom_de_produit[i]['qt'],
                        dashbordcontroleur. nom_de_produit[i]['prixg2'],
                        dashbordcontroleur. nom_de_produit[i]['prixbini2'])
                        .then((value) {
                      dashbordcontroleur. text33.clear();
                    });
                    ;
                    if (dashbordcontroleur. testcnx == "oki") {
                      setState(() {
                        dashbordcontroleur. cloud(
                            dashbordcontroleur.  element2[i]['nomproduit'],
                            dashbordcontroleur. element2[i]['prixg'],
                            dashbordcontroleur. element2[i]['prixt'],
                            dashbordcontroleur. element2[i]['priixbini'],
                            dashbordcontroleur.  element2[i]['id'],
                            dashbordcontroleur. element2[i]['codebar'],
                            (i + 1).toString(),
                            dashbordcontroleur.  userb,
                            dashbordcontroleur.  typeboytique == "vetement"
                                ? dashbordcontroleur. element2[i]['taille']
                                : "null");
                      });
                      if (dashbordcontroleur. listnomenvoi.isNotEmpty) {
                        for (var s = 0; s <= dashbordcontroleur. listnomenvoi.length - 1; s++) {
                          dashbordcontroleur. cloud(
                              dashbordcontroleur. listnomenvoi[i]['nomproduit'],
                              dashbordcontroleur.  listnomenvoi[i]['prixg'],
                              dashbordcontroleur.  listnomenvoi[i]['prixt'],
                              dashbordcontroleur.  listnomenvoi[i]['priixbini'],
                              dashbordcontroleur.  listnomenvoi[i]['id'],
                              dashbordcontroleur.  listnomenvoi[i]['codebar'],
                              (i + 1).toString(),
                              dashbordcontroleur. userb,
                              dashbordcontroleur. typeboytique == "vetement"
                                  ? dashbordcontroleur. element2[i]['taille']
                                  : "null");
                        }
                      }
                      dashbordcontroleur. datavente.clear();
                    }
                    if (dashbordcontroleur. testcnx == "notoki") {
                      dashbordcontroleur.  listnomenvoi.add(dashbordcontroleur. element2[i]);
                    }
                    dashbordcontroleur. datavente.clear();
                  }
                });*/
              } else {
                setState(() {
                  dashbordcontroleur.   all.value = 0;
                  dashbordcontroleur.  sub.value = 0;
                  dashbordcontroleur. element2.clear();
                  dashbordcontroleur. element.clear();
                  dashbordcontroleur. r = 0;
                  dashbordcontroleur.  qtprod.clear();
                  dashbordcontroleur.  crid.value  = 0;
                  dashbordcontroleur.  rest.value = 0;
                  // print(sub);
                  //print(all);
                });
                // print("goddd");
              }
            });
            showDialog(
                context: context,
                builder: (_) => AlertDialog(
                      content:dashbordcontroleur.  typeboytique == "vetement"
                          ? codebou(
                              widget.boutique,
                          dashbordcontroleur. all,
                          dashbordcontroleur. element2,
                              (dashbordcontroleur. all - dashbordcontroleur. crid.value ) == dashbordcontroleur. all ? 0.0 : (dashbordcontroleur. all - dashbordcontroleur. crid.value),
                          dashbordcontroleur. crid.value,
                          dashbordcontroleur. name,
                          dashbordcontroleur. prenom,
                              num,
                          dashbordcontroleur. num1 * 99 * 98 * 09 * 07)
                          : code(
                              widget.boutique,
                          dashbordcontroleur. all,
                          dashbordcontroleur.  element2,
                              (dashbordcontroleur. all - dashbordcontroleur. crid.value) ==dashbordcontroleur.  all ? 0.0 : (dashbordcontroleur.all - dashbordcontroleur.crid.value),
                          dashbordcontroleur. crid.value,
                          dashbordcontroleur. name,
                          dashbordcontroleur.prenom,
                              num,
                          dashbordcontroleur. num1 * 99 * 98 * 09 * 07),
                      actions: [
                        CupertinoButton(
                            color: Colors.amber,
                            onPressed: () {
                              setState(() {
                                dashbordcontroleur.getventee();

                                dashbordcontroleur.element2.clear();
                                dashbordcontroleur.nom_de_produit.clear();
                                dashbordcontroleur.element.clear();
                                dashbordcontroleur. r = 0;
                                dashbordcontroleur. qtprod.clear();
                                dashbordcontroleur.all.value = 0;
                                dashbordcontroleur. crid.value = 0;

                                Navigator.of(context).pop();
                                dashbordcontroleur.focusNode1.requestFocus();
                                dashbordcontroleur.focusNode2.requestFocus();
                              });
                            },
                            child:
                                Text(dashbordcontroleur.langage2 == "Francer" ? "vente" : "بيع"))
                      ],
                    ));
          });
          setState(() {
            dashbordcontroleur.testbuton = "true";
            // print(testbuton);
          });
        }
        if (event.isKeyPressed(LogicalKeyboardKey.f6)) {
          setState(() {
            setState(() {
              showDialog(
                  context: context,
                  builder: (_) => AlertDialog(
                        content: Container(
                          width: MediaQuery.of(context).size.width * 0.8,
                          child: enter3(),
                        ),
                      ));
            });
          });
        }
        if (event.isKeyPressed(LogicalKeyboardKey.controlRight)) {
          setState(() {
            dashbordcontroleur.focusNode1.requestFocus();
            dashbordcontroleur. getventee();
            if (dashbordcontroleur.element2.isNotEmpty) {
             /* setState(() {
                for (var i = 0; i <= dashbordcontroleur.element2.length - 1; i++) {
                  dashbordcontroleur. addata(dashbordcontroleur.nom_de_produit[i]['nomproduit'], dashbordcontroleur.nom_de_produit[i]['prixg'], dashbordcontroleur.nom_de_produit[i]['prixt'], dashbordcontroleur.nom_de_produit[i]['priixbini'], dashbordcontroleur.nom_de_produit[i]['id'],dashbordcontroleur. nom_de_produit[i]['codebar'], (i + 1).toString(),
                      dashbordcontroleur.userb,
                      dashbordcontroleur.typeboytique == "vetement"
                          ? dashbordcontroleur.nom_de_produit[i]['taille']
                          : "NO",
                      (dashbordcontroleur.num1 * 99 * 98 * 09 * 07).toString(),
                      dashbordcontroleur. nom_de_produit[i]['verssement'],
                      dashbordcontroleur. nom_de_produit[i]['cridi'],
                      "0",
                      dashbordcontroleur. nom_de_produit[i]['qt'],
                      dashbordcontroleur.nom_de_produit[i]['prixg2'],
                      dashbordcontroleur.nom_de_produit[i]['prixbini2'])
                      .then((value) {
                    dashbordcontroleur.text33.clear();

                  });
                  if(dashbordcontroleur. crid.value !=0){



                    dashbordcontroleur. cri(dashbordcontroleur.text33.text,dashbordcontroleur.text33.text, dashbordcontroleur.all.toString(), dashbordcontroleur.text99.text,(dashbordcontroleur.num1 * 99 * 98 * 09 * 07).toString()).then((value) {
                      dashbordcontroleur.text44.clear();
                      dashbordcontroleur.text55.clear();
                      dashbordcontroleur.text66.clear();
                      dashbordcontroleur. text77.clear();
                      dashbordcontroleur. text88.clear();
                      dashbordcontroleur.text99.clear();
                    });
                  }
                  if (dashbordcontroleur.testcnx == "oki") {
                    setState(() {
                      dashbordcontroleur.cloud(
                          dashbordcontroleur.  element2[i]['nomproduit'],
                          dashbordcontroleur.element2[i]['prixg'],
                          dashbordcontroleur. element2[i]['prixt'],
                          dashbordcontroleur. element2[i]['priixbini'],
                          dashbordcontroleur. element2[i]['id'],
                          dashbordcontroleur. element2[i]['codebar'],
                          (i + 1).toString(),
                          dashbordcontroleur.userb,
                          dashbordcontroleur.typeboytique == "vetement"
                              ? dashbordcontroleur.element2[i]['taille']
                              : "null");
                    });
                    if (dashbordcontroleur.listnomenvoi.isNotEmpty) {
                      for (var s = 0; s <=dashbordcontroleur. listnomenvoi.length - 1; s++) {
                        dashbordcontroleur. cloud(
                            dashbordcontroleur. listnomenvoi[i]['nomproduit'],
                            dashbordcontroleur. listnomenvoi[i]['prixg'],
                            dashbordcontroleur. listnomenvoi[i]['prixt'],
                            dashbordcontroleur.listnomenvoi[i]['priixbini'],
                            dashbordcontroleur. listnomenvoi[i]['id'],
                            dashbordcontroleur. listnomenvoi[i]['codebar'],
                            (i + 1).toString(),
                            dashbordcontroleur. userb,
                            dashbordcontroleur.typeboytique == "vetement"
                                ? dashbordcontroleur.element2[i]['taille']
                                : "null");
                      }
                    }
                    dashbordcontroleur. datavente.clear();
                  }
                  if (dashbordcontroleur.testcnx == "notoki") {
                    dashbordcontroleur. listnomenvoi.add(dashbordcontroleur.element2[i]);
                  }
                  //  print("ssssssssmohcen$listnomenvoi");
                  dashbordcontroleur.datavente.clear();

                }
              });*/
            } else {
              setState(() {
                dashbordcontroleur.all.value = 0;
                dashbordcontroleur.sub .value= 0;
                dashbordcontroleur.element2.clear();
                dashbordcontroleur.element.clear();
                dashbordcontroleur.r = 0;
                dashbordcontroleur.qtprod.clear();
                dashbordcontroleur.crid.value = 0;
                dashbordcontroleur.rest.value = 0;
              });
              //print("goddd");
            }
          });

          if (dashbordcontroleur.typeboytique == "vetement") {
            pdfcontroleur.bon_de_vente_sans_taille1("","","","").then((value) {
              setState(() {
                dashbordcontroleur.getventee();
                dashbordcontroleur.testbuton = "true";
                dashbordcontroleur.element2.clear();
                dashbordcontroleur.element.clear();
                dashbordcontroleur. r = 0;
                dashbordcontroleur. qtprod.clear();
                dashbordcontroleur.all.value = 0;
                dashbordcontroleur.crid.value = 0;
                // print("test");

                dashbordcontroleur. focusNode1.requestFocus();
              });
            });
          }
          if (dashbordcontroleur.typeboytique != "vetement") {
            pdfcontroleur.bon_de_vente_sans_taille1("","","","").then((value) {
              setState(() {
                dashbordcontroleur. testbuton = "true";
                dashbordcontroleur. getventee();
                dashbordcontroleur. element2.clear();
                dashbordcontroleur. element.clear();
                dashbordcontroleur. all.value = 0;
                dashbordcontroleur. crid.value = 0;
                // print("test");

                dashbordcontroleur.focusNode1.requestFocus();
                dashbordcontroleur.focusNode2.requestFocus();
              });
            });
          }
        }
        if (event.isKeyPressed(LogicalKeyboardKey.controlLeft)) {
          setState(() {
            dashbordcontroleur.focusNode1.requestFocus();
            dashbordcontroleur. getventee();
            if (dashbordcontroleur.element2.isNotEmpty) {
              setState(() {

              });
            } else {
              setState(() {
                dashbordcontroleur. all.value = 0;
                dashbordcontroleur. sub.value = 0;
                dashbordcontroleur.element2.clear();
                dashbordcontroleur.element.clear();
                dashbordcontroleur. r = 0;
                dashbordcontroleur. qtprod.clear();
                dashbordcontroleur. crid.value = 0;
                dashbordcontroleur. rest.value = 0;
              });
              // print("goddd");
            }
          });

        }
        if (event.isKeyPressed(LogicalKeyboardKey.enter)) {
          setState(() {
            dashbordcontroleur.testbuton = "true";
            dashbordcontroleur.nembre_de_produit = 0;
            dashbordcontroleur. lire().then((value) {
              dashbordcontroleur.  num1 = (int.parse("${DateTime.now().year}") *
                  int.parse("${DateTime.now().month}") *
                  int.parse("${DateTime.now().day}") *
                  int.parse("${DateTime.now().minute}") *
                  int.parse('${DateTime.now().second}') *
                  int.parse('${DateTime.now().hour}'));

              // print( "${(int.parse("${DateTime.now().year}")*int.parse("${DateTime.now().month}")*int.parse("${DateTime.now().day}")*int.parse("${DateTime.now().minute}")*int.parse('${DateTime.now().second}')*int.parse('${DateTime.now().hour}'))}");
              // print(num1);
              if (dashbordcontroleur.formkey.currentState!.validate()) {
                //print("sss ikram");

                dashbordcontroleur.ent = true;

                for (int j = 0; j <= dashbordcontroleur.test.length - 1; j++) {
                  // print("je suis test"+(test[j]).toString());

                  if (dashbordcontroleur.test[j]["codebar"] == dashbordcontroleur.text00.text) {
                    for (int s = 0; s <= dashbordcontroleur.datavente.length - 1; s++) {
                      if (dashbordcontroleur.datavente[s]["codebar"] == dashbordcontroleur.text00.text &&
                          dashbordcontroleur. datavente[s]["etat"] == "treu") {
                        dashbordcontroleur. sommestockkk = dashbordcontroleur.sommestockkk + 1;
                      }
                    }
                    if (dashbordcontroleur.sommestockkk == (int.parse(dashbordcontroleur.test[j]["stock"]) - 1)) {
                      showDialog(
                          context: context,
                          builder: (_) => AlertDialog(
                            title: Text(dashbordcontroleur.langage2 == "Francer"
                                ? "Remarque!!"
                                : "ملاحظات"),
                            content: Text(dashbordcontroleur.langage2 == "Francer"
                                ? "Il reste que une seul peice "
                                : "بقي قطعة واحدة فقط"),
                            actions: [
                              ElevatedButton(
                                  onPressed: () {
                                    Navigator.of(context).pop();
                                  },
                                  child: Text(dashbordcontroleur.langage2 == "Francer"
                                      ? "oki"
                                      : "نعم"))
                            ],
                          ));
                    }
                    //print(sommestockkk);
                    dashbordcontroleur. sommestockkk = 0;
                    //print("/////////");
                  }
                }

                for (var i = 0; i <= dashbordcontroleur.test.length - 1; i++) {
                  if (dashbordcontroleur.test[i]["codebar"] == dashbordcontroleur.text00.text) {
                    //print("seif");
                    if (dashbordcontroleur.nom_de_produit.isEmpty) {
                      dashbordcontroleur. test[i]["qt"] = "1";
                      dashbordcontroleur.test[i]["versement"]="0";
                      dashbordcontroleur.test[i]["cridi"]="0";
                      dashbordcontroleur.nom_de_produit.add(dashbordcontroleur.test[i]);
                      dashbordcontroleur.element.add(int.parse(dashbordcontroleur.test[i]["prixt"]));
                    } else {
                      for (var z = 0; z <= dashbordcontroleur.nom_de_produit.length - 1; z++) {
                        if (dashbordcontroleur.nom_de_produit[z]["codebar"] == dashbordcontroleur.test[i]["codebar"]) {
                          //print("je suis no") ;
                          //print("test$existe") ;
                          dashbordcontroleur. existe = "no";

                            setState(() {
                              dashbordcontroleur. nom_de_produit[z]['qt'] = (int.parse(dashbordcontroleur.nom_de_produit[z]['qt']) + 1).toString();
                              dashbordcontroleur.text00.clear();
                              dashbordcontroleur.element[z] =dashbordcontroleur. element[z] + (int.parse(dashbordcontroleur.nom_de_produit[z]['prixt']));
                              ///
                              //fin();
                              dashbordcontroleur. focusNode2.requestFocus();
                              dashbordcontroleur.focusNode1.requestFocus();
                            });


                        }
                      }
                      for (var z = 0; z <= dashbordcontroleur.nom_de_produit.length - 1; z++) {
                        if (dashbordcontroleur.nom_de_produit[z]["codebar"] ==
                            dashbordcontroleur. test[i]["codebar"]) {
                          dashbordcontroleur.u = 0;
                          //print("seif existe");
                          // print(" le nombre de la list  nnos et $u");
                        } else {
                          dashbordcontroleur.u = dashbordcontroleur.u + 1;
                          // print(" le nombre de la list  nno et $u");
                        }
                      }

                      if (dashbordcontroleur.u == dashbordcontroleur.nom_de_produit.length) {
                        dashbordcontroleur.u = 0;
                        dashbordcontroleur.test[i]["qt"] = "1";
                        dashbordcontroleur. test[i]["versement"]="0";
                        dashbordcontroleur.nom_de_produit.add(dashbordcontroleur.test[i]);
                        // element.add(int.parse(test[i]['prixt']));
                      }
                    }

                    dashbordcontroleur.focusNode2.requestFocus();
                    if (dashbordcontroleur.typeboytique == "vetement") {
                      dashbordcontroleur. focusNode2.requestFocus();
                      showDialog(
                          context: context,
                          builder: (_) => AlertDialog(
                            content: TextFormField(
                              decoration: InputDecoration(
                                  labelText:dashbordcontroleur. langage2 == "Francer"
                                      ? "la taille de produit"
                                      : "حجم المنتج"),
                              controller: dashbordcontroleur.taille,
                              focusNode: dashbordcontroleur.focusNode2,
                            ),
                            actions: [
                              Center(
                                child: ElevatedButton(
                                  child: Text(
                                      dashbordcontroleur. langage2 == "Francer" ? "ok" : "نعم"),
                                  onPressed: () {
                                    setState(() {
                                      dashbordcontroleur.element2[dashbordcontroleur.element2.length - 1]
                                      ["taille"] = dashbordcontroleur.taille.text;
                                      dashbordcontroleur.taille.clear();
                                      Navigator.of(context).pop();
                                    });
                                  },
                                ),
                              )
                            ],
                          ));
                    }
                    //element.add(int.parse(test[i]["prixt"]));

                    //fin();
                    setState(() {
                      dashbordcontroleur.text00.clear();
                    });
                  } else {
                    dashbordcontroleur.nembre_de_produit = dashbordcontroleur.nembre_de_produit + 1;
                    if (dashbordcontroleur.nembre_de_produit == dashbordcontroleur.test.length) {
                      showDialog(
                          context: context,
                          builder: (_) => AlertDialog(
                            title: Container(
                              child: Text(dashbordcontroleur.langage2 == "Francer"
                                  ? "ce produit n'existe pas "
                                  : "هذا المنتوج غير موجود"),
                            ),
                            content: Icon(
                              Icons.search_off_sharp,
                              color: Colors.red,
                              size:
                              MediaQuery.of(context).size.width * 0.05,
                            ),
                            actions: [
                              TextButton(
                                  onPressed: () {
                                    Navigator.of(context).pop();
                                    showDialog(
                                        context: context,
                                        builder: (_) => AlertDialog(
                                          content: Container(
                                            width:
                                            MediaQuery.of(context)
                                                .size
                                                .width *
                                                0.9,
                                            child: add(),
                                          ),
                                        ));
                                  },
                                  child: Text(dashbordcontroleur.langage2 == "Francer"
                                      ? "Ajouter  le produit"
                                      : "إضافة المنتوج ")),
                              TextButton(
                                  onPressed: () {
                                    Navigator.of(context).pop();
                                  },
                                  child: Text(dashbordcontroleur.langage2 == "Francer"
                                      ? "annuler"
                                      : "إلغاء "))
                            ],
                          ));
                    }
                  }
                }
              }
            });
          });
        }
      },
      child: Scaffold(

        body: SingleChildScrollView(
            child: Container(
              height: MediaQuery.of(context).size.height*1,
          child: Card(

              elevation: 5,
              child: Form(
                key: dashbordcontroleur.formkey,
                child: Column(
                  children: [




                  ],
                ),
              )),
        )),
      ));
}
