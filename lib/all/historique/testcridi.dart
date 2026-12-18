import 'dart:convert';

import 'package:flutter/src/services/asset_manifest.dart' as flutter_asset;
import 'package:google_fonts/src/asset_manifest.dart' as google_fonts_asset;
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';



import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:quickcounts/inscri/enter.dart';
/// The home page of the application which hosts the datagrid.
class MyHomePage extends StatefulWidget {
  /// Creates the home page.
  var testtt;
  MyHomePage(this.testtt) ;

  @override
  _MyHomePageState createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  List<Employee> employees = <Employee>[];



  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [

        ],
      ),
    );
  }
 adddata(){
   setState(() {
     for(var i=0;i<=widget.testtt.length-1;i++){
       getEmployeeData.add(Employee((widget.testtt[i]["nom"]+widget.testtt[i]["prenom"]),widget.testtt[i]["nomproduit"],widget.testtt[i]["telephone"],widget.testtt[i]["cridii"],widget.testtt[i]["prixt"],widget.testtt[i]["datecridi"],((int.parse(widget.testtt[i]["prixt"])-int.parse(widget.testtt[i]["cridii"]))>0?(int.parse(widget.testtt[i]["prixt"])-int.parse(widget.testtt[i]["cridii"])):0)
       ));
     }
   });
 }
  late List<Employee> getEmployeeData=[];
}

/// Custom business object class which contains properties to hold the detailed
/// information about the employee which will be rendered in datagrid.
class Employee {
  /// Creates the employee class with required details.
  Employee(this.id, this.name, this.designation, this.salary,this.total,this.date,this.rest);

  /// Id of an employee.
  final String id;

  /// Name of an employee.
  final String name;

  /// Designation of an employee.
  final String designation;

  /// Salary of an employee.
  final String salary;
  final String total;
  final String date;
  final int rest;

}

/// An object to set the employee collection data source to the datagrid. This
/// is used to map the employee data to the datagrid widget.
