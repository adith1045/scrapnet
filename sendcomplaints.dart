import 'dart:convert';

import 'package:ecowheelex/user_home.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MySendcomplaintsPageUU(title: 'Flutter Demo Home Page'),
    );
  }
}

class MySendcomplaintsPageUU extends StatefulWidget {
  const MySendcomplaintsPageUU({super.key, required this.title});

  final String title;

  @override
  State<MySendcomplaintsPageUU> createState() => _MySendcomplaintsPageUUState();
}

class _MySendcomplaintsPageUUState extends State<MySendcomplaintsPageUU> {
  TextEditingController complaintController = TextEditingController();
  final _formKey=GlobalKey<FormState>();


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Container(
        // decoration: BoxDecoration(
        //   image: DecorationImage(
        //       image: AssetImage('assets/Outdoor_99D_B022_100365510.jpg'), fit: BoxFit.cover),
        // ),
        child: Center(

          child: Form(
            key: _formKey,
            child: Column(

              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Padding(

                  padding: EdgeInsets.all(10,),
                  child: TextFormField(
                    maxLines: 8,


                    validator: (value) => Validatecomplaints(value!),
                    keyboardType: TextInputType.text,

                    controller: complaintController,
                    decoration: InputDecoration(border: OutlineInputBorder(),

                      labelText: 'Write your Complaint here',
                      fillColor: Colors.grey.shade300,

                      filled: true,
                    ),
                  ),
                ),

                ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color.fromARGB(255, 18, 82, 98),

                      foregroundColor: Colors.white,
                    ),
                    onPressed: (){
                      if(_formKey.currentState!.validate()){
                        sendata();}}, child: Text('Send'))



              ],
            ),
          ),
        ),
      ),
    );
  }

  void sendata()async{

    SharedPreferences sh = await SharedPreferences.getInstance();
    String url = sh.getString('url').toString();
    String lid = sh.getString('lid').toString();


    final urls = Uri.parse('$url/send_complaint/');
    try {
      final response = await http.post(urls, body: {
        'lid':lid,

        'complaint':complaintController.text,


      });
      print(jsonDecode(response.body));
      if (response.statusCode == 200) {
        String status = jsonDecode(response.body)['status'];
        print(status);
        if (status=='ok') {


          Navigator.pushReplacement(context, MaterialPageRoute(
            builder: (context) => MyHomePage(title: "Home"),));
        }else {
          Fluttertoast.showToast(msg: 'Not Found');
        }
      }
      else {
        Fluttertoast.showToast(msg: 'Network Error');
      }
    }
    catch (e){
      Fluttertoast.showToast(msg: e.toString());
    }

  }
  String? Validatecomplaints(String value){
    if(value.isEmpty){
      return 'please enter your complaints';
    }
    return null;
  }
}
