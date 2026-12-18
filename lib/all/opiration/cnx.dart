import 'package:flutter/material.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:overlay_support/overlay_support.dart';


class cnxx extends StatelessWidget {
  const cnxx({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) => OverlaySupport.global(child:MaterialApp(
    title: "seif",
    home: cnx(),
  ));
}

class cnx extends StatefulWidget {
  const cnx({Key? key}) : super(key: key);

  @override
  _cnxState createState() => _cnxState();
}

class _cnxState extends State<cnx> {
  var hascnx;
  @override
  Widget build(BuildContext context)=>Scaffold(
    body:SingleChildScrollView(
      child: Column(
        children: [
          Center(
            child: ElevatedButton(
              child: Text('pk'),
              onPressed: ()async{
                hascnx=  await InternetConnectionChecker().hasConnection;
                final text = hascnx? "yes":"no";
                showSimpleNotification(
                    Text(
                      '$text',style: TextStyle(
                        color: Colors.red,
                        fontSize: 26
                    ),
                    )
                );

              },
            ),
          )
        ],
      ),
    ),
  );
}
