/*import 'dart:convert';
import 'package:flutter/src/services/asset_manifest.dart' as flutter_asset;
import 'package:google_fonts/src/asset_manifest.dart' as google_fonts_asset;
import 'package:flutter/material.dart';
import 'package:http/http.dart'as http;
import 'package:charts_flutter/flutter.dart'as charts;
import 'package:intl/intl.dart';


class moischarts extends StatefulWidget {
  // ignore: prefer_const_constructors_in_immutables
  moischarts({Key? key}) : super(key: key);

  @override
  moischartsState createState() => moischartsState();
}

class moischartsState extends State<moischarts> {
  late List datavente=[];

  static final List<salery>saldata=[];
  late List jour=[];
  Future getventee() async {
    var response =
    await http.get(Uri.parse("http://localhost/jam3iya/venteh.php"));
    var responsebody = jsonDecode(response.body);
    datavente = responsebody;

    setState(() {


    });
  }
  Future getdata()async{

    var response= await http.get(Uri.parse("http://localhost/jam3iya/mois.php"));
    var responsebody= jsonDecode(response.body);
    jour=responsebody;


    setState(() {
      calcule();
    });
    return responsebody;
  }
  var some=0;
  Future calcule()async{
    for(var j=1;j<=31;j++){
      for(var i=0;i<=jour.length-1;i++){

        if(jour[i]["date"]=="${(DateFormat("yyyy-MM").format(DateTime.now()))}-${j>=10?j:"0$j"}"){
          if(int.parse(jour[i]["verssement"])>0){
            some=((int.parse(jour[i]["prixt"])*int.parse(jour[i]["qt"]))+int.parse(jour[i]["verssement"]))+some;
          }else{
            some=((int.parse(jour[i]["prixt"])*int.parse(jour[i]["qt"]))+0)+some;
          }
        }


      }
      if(some>0){
        saldata.add(salery(j.toString(), some));
      }else{
        saldata.add(salery(j.toString(), 0));
      }

      //saldata.add(salery(j.toString(), some));
      some=0;

    }
  }

  @override
  void initState() {
    setState(() {
      getdata();

    });
    // TODO: implement initState
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    List<charts.Series<salery,String>>series=[
      charts.Series(data: saldata,id: "salry",domainFn: (salery pops,_)=>pops.manth,
          measureFn:(salery pops,_)=>pops.sal ,
        colorFn: (_, __) => charts.MaterialPalette.blue.shadeDefault,


      )

    ];
    return Scaffold(

        body: Container(child: charts.BarChart(series,), decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.all(Radius.circular(12))
        ),));
  }
}
class salery{
  final String manth;
  final int sal;

  salery(this.manth, this.sal);

}*/
