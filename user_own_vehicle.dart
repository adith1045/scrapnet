
import 'package:ecowheelex/user_home.dart';
import 'package:ecowheelex/user_view_scrapdealer.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const OwnVehicle());
}

class OwnVehicle extends StatelessWidget {
  const OwnVehicle({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'View Vehicle',
      theme: ThemeData(

        colorScheme: ColorScheme.fromSeed(seedColor: Color.fromARGB(255, 18, 82, 98)),
        useMaterial3: true,
      ),
      home: const ViewOwnVehiclePage(title: 'View Vehicle'),
    );
  }
}

class ViewOwnVehiclePage extends StatefulWidget {
  const ViewOwnVehiclePage({super.key, required this.title});

  final String title;

  @override
  State<ViewOwnVehiclePage> createState() => _ViewOwnVehiclePageState();
}

class _ViewOwnVehiclePageState extends State<ViewOwnVehiclePage> {

  _ViewOwnVehiclePageState(){
    viewreply();
  }

  List<String> id_ = <String>[];
  List<String> vehicleregistrationno_= <String>[];
  List<String> chassisno_= <String>[];
  List<String> engineno_= <String>[];
  List<String> registrationdate_= <String>[];
  List<String> fitnessvaliduptodate_= <String>[];
  List<String> adhaarno_= <String>[];
  List<String> model_= <String>[];
  List<String> vehicleclass_= <String>[];
  List<String> fueltype_= <String>[];
  List<String> rcstatus_= <String>[];
  List<String> color_= <String>[];
  List<String> dpath_= <String>[];


  Future<void> viewreply() async {
    List<String> id = <String>[];
    List<String> vehicleregistrationno = <String>[];
    List<String> chassisno = <String>[];
    List<String> engineno = <String>[];
    List<String> registrationdate = <String>[];
    List<String> fitnessvaliduptodate = <String>[];
    List<String> adhaarno = <String>[];
    List<String> model = <String>[];
    List<String> vehicleclass = <String>[];
    List<String> fueltype = <String>[];
    List<String> rcstatus = <String>[];
    List<String> color = <String>[];
    List<String> dpath = <String>[];


    try {
      SharedPreferences sh = await SharedPreferences.getInstance();
      String urls = sh.getString('url').toString();
      String lid = sh.getString('lid').toString();
      String imgurl = sh.getString('imgurl').toString();
      String url = '$urls/user_own_vehicle/';

      var data = await http.post(Uri.parse(url), body: {

        'lid':lid

      });
      var jsondata = json.decode(data.body);
      String statuss = jsondata['status'];

      var arr = jsondata["data"];

      print(arr.length);

      for (int i = 0; i < arr.length; i++) {
        id.add(arr[i]['id'].toString());
        vehicleregistrationno.add(arr[i]['vehicleregistrationno']);
        chassisno.add(arr[i]['chassisno']);
        engineno.add(arr[i]['engineno']);
        registrationdate.add(arr[i]['registrationdate']);
        fitnessvaliduptodate.add(arr[i]['fitnessvaliduptodate']);
        adhaarno.add(arr[i]['adhaarno']);
        model.add(arr[i]['model']);
        vehicleclass.add(arr[i]['vehicleclass']);
        fueltype.add(arr[i]['fueltype']);
        rcstatus.add(arr[i]['rcstatus']);
        color.add(arr[i]['color']);
        dpath.add(imgurl+arr[i]['dpath']);
      }

      setState(() {
        id_ = id;
        vehicleregistrationno_ = vehicleregistrationno;
        chassisno_ = chassisno;
        engineno_ = engineno;
        registrationdate_ = registrationdate;
        fitnessvaliduptodate_ = fitnessvaliduptodate;
        adhaarno_ = adhaarno;
        model_ = model;
        vehicleclass_ = vehicleclass;
        fueltype_ = fueltype;
        rcstatus_ = rcstatus;
        color_ = color;
        dpath_ = dpath;
      });

      print(statuss);
    } catch (e) {
      print("Error ------------------- " + e.toString());
      //there is error during converting file image to base64 encoding.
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
        body: id_.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.directions_car_outlined, size: 64, color: Colors.grey),
                    const SizedBox(height: 16),
                    const Text(
                      'No vehicles found for your account.',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 16, color: Colors.grey),
                    ),
                  ],
                ),
              ),
            )
          : ListView.builder(
          physics: BouncingScrollPhysics(),
          // padding: EdgeInsets.all(5.0),
          // shrinkWrap: true,
          itemCount: id_.length,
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
                              Text("Aadhar Number"),
                              Text(adhaarno_[index]),
                            ],
                          ),




                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text("Fuel Type"),
                              Text(fueltype_[index]),
                            ],
                          ),


                       a(index)

                          ,
                          b(index)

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
        // floatingActionButton: FloatingActionButton(onPressed: () {
        //
        //   Navigator.push(
        //       context,
        //       MaterialPageRoute(builder: (context) => ViewOwnVehiclePage(title: "",)));
        //
        // },
        //   child: Icon(Icons.plus_one),
        // ),


      ),
    );
  }

  a(int index) {

    if( rcstatus_[index] == "DEACTIVATE")
    {
      return  Row(
        mainAxisAlignment: MainAxisAlignment
            .spaceBetween,
        children: [
          Text("Cerificate"),
          TextButton(onPressed: () {


            launchUrl(Uri.parse(dpath_[index]));

          }, child: Text("Download")),
        ],
      );


    }
    else
    {
      return Row(
        mainAxisAlignment: MainAxisAlignment
            .spaceBetween,
        children: [
          Text("Rc Status"),
          Text(rcstatus_[index]),
        ],
      );
    }

  }

  b(int index) {

    if( rcstatus_[index] != "DEACTIVATE") {
      return ElevatedButton(
        onPressed: () async {
          SharedPreferences sh = await SharedPreferences.getInstance();
          sh.setString('vid', id_[index]);


          Navigator.push(context, MaterialPageRoute(
            builder: (context) => Viewscrapdealer(title: "Scrapdealer"),));
        }, child: Text("REQUEST"),
      );
    }
    else
      {
        return Text("");
      }

  }
}
