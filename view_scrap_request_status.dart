
import 'package:ecowheelex/user_home.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const Sentrequest());
}

class Sentrequest extends StatelessWidget {
  const Sentrequest({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'View Vehicle',
      theme: ThemeData(

        colorScheme: ColorScheme.fromSeed(seedColor: Color.fromARGB(255, 18, 82, 98)),
        useMaterial3: true,
      ),
      home: const ViewSentrequestPage(title: 'View Vehicle'),
    );
  }
}

class ViewSentrequestPage extends StatefulWidget {
  const ViewSentrequestPage({super.key, required this.title});

  final String title;

  @override
  State<ViewSentrequestPage> createState() => _ViewSentrequestPageState();
}

class _ViewSentrequestPageState extends State<ViewSentrequestPage> {

  _ViewSentrequestPageState(){
    viewreply();
  }

  List<String> date_ = <String>[];
  List<String> reqida_= <String>[];
  List<String> vehno_= <String>[];
  List<String> vehicleregistrationno_= <String>[];
  List<String> chassisno_= <String>[];
  List<String> engineno_= <String>[];
  List<String> registrationdate_= <String>[];
  List<String> fitnessvaliduptodate_= <String>[];
  List<String> adhaarno_= <String>[];
  List<String> model_= <String>[];
  List<String> vehicleclass_= <String>[];
  List<String> fueltype_= <String>[];
  List<String> color_= <String>[];
  String _message = '';


  Future<void> viewreply() async {
    List<String> date = <String>[];
    List<String> reqida= <String>[];
    List<String> vehno= <String>[];
    List<String> vehicleregistrationno= <String>[];
    List<String> chassisno= <String>[];
    List<String> engineno= <String>[];
    List<String> registrationdate= <String>[];
    List<String> fitnessvaliduptodate= <String>[];
    List<String> adhaarno= <String>[];
    List<String> model= <String>[];
    List<String> vehicleclass= <String>[];
    List<String> fueltype= <String>[];
    List<String> color= <String>[];


    try {
      SharedPreferences sh = await SharedPreferences.getInstance();
      String urls = sh.getString('url').toString();
      String lid = sh.getString('lid').toString();
      String url = '$urls/userviewsentrequest/';

      var data = await http.post(Uri.parse(url), body: {

        'lid':lid

      });
      var jsondata = json.decode(data.body);
      String statuss = jsondata['status'];

      var arr = jsondata["data"];
      String msg = jsondata["message"] ?? '';

      print(arr.length);

      for (int i = 0; i < arr.length; i++) {
        date.add(arr[i]['date'].toString());
        reqida.add(arr[i]['reqida'].toString());
        vehno.add(arr[i]['vehno'].toString());
        vehicleregistrationno.add(arr[i]['vehicleregistrationno'].toString());
        chassisno.add(arr[i]['chassisno'].toString());
        engineno.add(arr[i]['engineno'].toString());
        registrationdate.add(arr[i]['registrationdate'].toString());
        fitnessvaliduptodate.add(arr[i]['fitnessvaliduptodate'].toString());
        adhaarno.add(arr[i]['adhaarno'].toString());
        model.add(arr[i]['model'].toString());
        vehicleclass.add(arr[i]['vehicleclass'].toString());
        fueltype.add(arr[i]['fueltype'].toString());
        color.add(arr[i]['color'].toString());

      }

      setState(() {
        date_ = date;
        reqida_ = reqida;
        vehno_ = vehno;
        vehicleregistrationno_ = vehicleregistrationno;
        chassisno_ = chassisno;
        engineno_ = engineno;
        registrationdate_ = registrationdate;
        fitnessvaliduptodate_ = fitnessvaliduptodate;
        adhaarno_ = adhaarno;
        model_ = model;
        vehicleclass_ = vehicleclass;
        fueltype_ = fueltype;
        color_ = color;
        _message = msg;

      });

      print(statuss);
    } catch (e) {
      print("Error ------------------- " + e.toString());
      if (mounted) {
        setState(() {
          _message = 'Failed to load sent requests. Please check your connection.';
        });
      }
    }
  }




  @override
  Widget build(BuildContext context) {



    return WillPopScope(
      onWillPop: () async{ return true; },
      child: Scaffold(
        appBar: AppBar(
          leading: BackButton( onPressed:() {


            Navigator.push(context, MaterialPageRoute(
              builder: (context) => MyHomePage(title: "Home"),));

          },),
          backgroundColor: Theme.of(context).colorScheme.primary,
          title: Text(widget.title),
        ),
        body: reqida_.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.inbox_outlined, size: 64, color: Colors.grey),
                    const SizedBox(height: 16),
                    Text(
                      _message.isNotEmpty ? _message : 'No sent requests found.',
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 16, color: Colors.grey),
                    ),
                  ],
                ),
              ),
            )
          : ListView.builder(
          physics: BouncingScrollPhysics(),
          itemCount: reqida_.length,
          itemBuilder: (BuildContext context, int index) {
            return ListTile(
              onLongPress: () {
                print("long press" + index.toString());
              },
              title: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Card(
                    child:
                    Container(
                      padding: EdgeInsets.all(5.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [


                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text("Date"),
                              Text(date_[index]),
                            ],
                          ),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text("Reg No"),
                              Text(vehicleregistrationno_[index]),
                            ],
                          ),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text("Model"),
                              Text(model_[index]),
                            ],
                          ),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text("Vehicle Class"),
                              Text(vehicleclass_[index]),
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text("Color"),
                              Text(color_[index]),
                            ],
                          ),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text("Chasis Number"),
                              Text(chassisno_[index]),
                            ],
                          ),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text("Engine Number"),
                              Text(engineno_[index]),
                            ],
                          ),


                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text("Registration Date"),
                              Text(registrationdate_[index]),
                            ],
                          ),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text("Fitness Valid Upto"),
                              Text(fitnessvaliduptodate_[index]),
                            ],
                          ),




                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text("Fuel Type"),
                              Text(fueltype_[index]),
                            ],
                          ),




                        ],
                      ),
                    ),

                    elevation: 8,
                    margin: EdgeInsets.all(10),
                  )
              ),
            );

          },
        ),


      ),
    );
  }
}
