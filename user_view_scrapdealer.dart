
import 'package:ecowheelex/user_home.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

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
      home: const Viewscrapdealer(title: 'View Vehicle'),
    );
  }
}

class Viewscrapdealer extends StatefulWidget {
  const Viewscrapdealer({super.key, required this.title});

  final String title;

  @override
  State<Viewscrapdealer> createState() => _ViewscrapdealerState();
}

class _ViewscrapdealerState extends State<Viewscrapdealer> {

  _ViewscrapdealerState(){
    viewreply();
  }

  List<String> id_ = <String>[];
  List<String> firstname_ = <String>[];
  List<String> district_ = <String>[];
  List<String> state_ = <String>[];
  List<String> idproof_ = <String>[];

  Future<void> viewreply() async {
    List<String> id = <String>[];
    List<String> firstname = <String>[];
    List<String> district = <String>[];
    List<String> state = <String>[];
    List<String> idproof = <String>[];



    try {
      SharedPreferences sh = await SharedPreferences.getInstance();
      String urls = sh.getString('url').toString();
      String lid = sh.getString('lid').toString();
      String imgurl = sh.getString('imgurl').toString();
      String url = '$urls/user_view_scrapdealer/';

      var data = await http.post(Uri.parse(url), body: {

        

      });
      var jsondata = json.decode(data.body);
      String statuss = jsondata['status'];

      var arr = jsondata["data"];

      print(arr.length);

      for (int i = 0; i < arr.length; i++) {
        id.add(arr[i]['id'].toString());
        firstname.add(arr[i]['firstname']);
        district.add(arr[i]['district']);
        state.add(arr[i]['state']);
        idproof.add(imgurl+arr[i]['idproof']);
      }

      setState(() {
        id_ = id;
        firstname_ = firstname;
        district_ = district;
        state_ = state;
        idproof_ = idproof;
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
        body: ListView.builder(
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
                          
                          
                          Image.network(idproof_[index]),


                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text("Name"),
                              Text(firstname_[index]),
                            ],
                          ),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text("District"),
                              Text(district_[index]),
                            ],
                          ),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text("State"),
                              Text(state_[index]),
                            ],
                          ),
                        


                    



                       

                          ElevatedButton(
                            onPressed: () async {




                              SharedPreferences sh = await SharedPreferences.getInstance();
                              String url = sh.getString('url').toString();
                              String lid = sh.getString('lid').toString();
                              String vid = sh.getString('vid').toString();

                              final urls = Uri.parse('$url/send_user_request/');
                              try {
                                final response = await http.post(urls, body: {

                                  'vid':vid,
                                  'lid':lid,
                                  'sdid':id_[index],

                                });
                                if (response.statusCode == 200) {
                                  String status = jsonDecode(response.body)['status'];
                                  if (status=='ok') {

                                    Navigator.push(context, MaterialPageRoute(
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



                            },child: Text("REQUEST"),
                          )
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
        //       MaterialPageRoute(builder: (context) => Viewscrapdealer(title: "",)));
        //
        // },
        //   child: Icon(Icons.plus_one),
        // ),


      ),
    );
  }
}
