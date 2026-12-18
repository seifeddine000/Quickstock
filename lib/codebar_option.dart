
import 'package:flutter/material.dart';
class codebar_option extends StatefulWidget {
  const codebar_option({Key? key}) : super(key: key);

  @override
  State<codebar_option> createState() => _codebar_optionState();
}

class _codebar_optionState extends State<codebar_option> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Barcode"),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Row(
              children: [

              ],
            )


          ],
        ),
      ),
    );
  }
}
