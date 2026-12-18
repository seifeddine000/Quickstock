import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';
import 'package:shared_preferences/shared_preferences.dart';
class update extends StatefulWidget {
  const update({Key? key}) : super(key: key);

  @override
  State<update> createState() => _updateState();
}

class _updateState extends State<update> {
  var prosantage;
  double alphaa = 100;
  var bluee = 12;
  var greeen = 142;
  var reed = 240;
  getall() async {
    SharedPreferences aplpha = await SharedPreferences.getInstance();
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('type_de_recherche', 'nom');
    setState(() {
      alphaa = aplpha.getDouble("alpha")!;

      bluee = aplpha.getInt("blue")!;

      reed = aplpha.getInt("red")!;

      greeen = aplpha.getInt("green")!;

    });
  }
  bool isDownloading=false;
  Future<void>openExeFile(String filephat)async{
    await Process.start(filephat, ["-t","-l","1000"]).then((value) {


    });
  }
  Future downloadNewVersion(String appPath)async{

    isDownloading=true;
    final fileName=appPath;
    print("${(await getApplicationDocumentsDirectory()).path}/sdb_getion.exe");
    var downloadedFilePath= "${(await getApplicationDocumentsDirectory()).path}/sdb_getion.exe";
    setState(() {



    });
    final dio = Dio();

    setState(() async{

      await dio.download("https://github.com/seif00dinne/sdbfile/blob/main/sdb_gestion.exe?raw=true", downloadedFilePath,
          onReceiveProgress: (recieved, total){
            final progress =(recieved/total)*100;
            setState(() {
              prosantage = (recieved/total);
            });
            debugPrint('rec: $recieved, total: $total, $progress%');
          }
      ).then((value) async{

        await openExeFile(downloadedFilePath).then((value) {
          Navigator.of(context).pop();
        });
      });

    });






  }
  @override
  void initState() {
    getall();
    downloadNewVersion("sdb_getion.exe").then((value) {

    });
    // TODO: implement initState
    super.initState();
  }
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height*0.2,
      width: MediaQuery.of(context).size.width*0.3,
      child: Column(
        children: [

          SizedBox(
            height: MediaQuery.of(context).size.height*0.01,
          ),

          SizedBox(
            height: MediaQuery.of(context).size.height*0.01,
          ),
          Row(
            children: [
              SizedBox(
                width: MediaQuery.of(context).size.width*0.05,
              ),
              Center(
                child: StreamBuilder(
                  stream: Stream.fromFuture(Future(() {
                    return prosantage;
                  })),
                  builder: (context, snapshot) {
                    if (!snapshot.hasData) {
                      return const CircularProgressIndicator();
                    }
                    return Center(
                      child: LinearPercentIndicator(
                        width:MediaQuery.of(context).size.width*0.2,
                        lineHeight: MediaQuery.of(context).size.height*0.032,
                        percent: prosantage,
                        backgroundColor: Colors.grey,
                        center: Text("${(prosantage*100).toStringAsFixed(2)}%"),
                        progressColor: Color.fromRGBO(reed, greeen, bluee, alphaa),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),

        ],
      ),
    );
  }
}
