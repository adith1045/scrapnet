import 'dart:convert';


import 'package:ecowheelex/main_1.dart';
import 'package:ecowheelex/predict_Damage.dart';
import 'package:ecowheelex/predictprice.dart';
import 'package:ecowheelex/user_change_password.dart';
import 'package:ecowheelex/user_own_vehicle.dart';
import 'package:ecowheelex/user_view_complaint.dart';
import 'package:ecowheelex/user_view_profile.dart';
import 'package:ecowheelex/view_scrap_request_status.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

import 'edit_profile.dart';

import 'package:http/http.dart' as http;
void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  static const appTitle = 'Drawer Demo';

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: appTitle,
      home: MyHomePage(title: appTitle),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {

  @override
  void initState() {
    super.initState();
    _send_data();
  }


  int _selectedIndex = 0;
  static const TextStyle optionStyle =
  TextStyle(fontSize: 30, fontWeight: FontWeight.bold);
  static const List<Widget> _widgetOptions = <Widget>[
    Text(
      'Index 0: Home',
      style: optionStyle,
    ),
    Text(
      'Index 1: Business',
      style: optionStyle,
    ),
    Text(
      'Index 2: School',
      style: optionStyle,
    ),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body:  SingleChildScrollView(
        child: Stack(
          children: [
            SizedBox(
              height: 280,
              width: double.infinity,
              child: photo_.startsWith('http') ? Image.network(
                photo_,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(color: Colors.grey.shade300, child: Icon(Icons.person, size: 80, color: Colors.grey)),
              ) : Container(
                color: Colors.grey.shade300,
                child: Icon(Icons.person, size: 80, color: Colors.grey),
              ),
            ),
            Container(
              margin: EdgeInsets.fromLTRB(16.0, 180.0, 16.0, 16.0),
              child: Column(
                children: [
                  Stack(
                    children: [
                      Container(
                        padding: EdgeInsets.all(16.0),
                        margin: EdgeInsets.only(top: 16.0),
                        decoration: BoxDecoration(
                          // color: kGinColor,
                            borderRadius: BorderRadius.circular(20.0)),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                                margin: const EdgeInsets.only(left: 110.0),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment:
                                  CrossAxisAlignment.start,
                                  children: [
                                    Column(
                                      crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                      mainAxisAlignment:
                                      MainAxisAlignment.start,
                                      children: [
                                        SizedBox(height: 20,),
                                        Text(
                                          name_+" "+ sname_,

                                        ),
                                        SizedBox(
                                          height: 40,
                                        )
                                      ],
                                    ),
                                    Spacer(),
                                  ],
                                )),
                            SizedBox(height: 10.0),
                            Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    children: [Text("Gender"),
                                      Text(gender_)],
                                  ),
                                ),
                                Expanded(
                                  child: Column(
                                    children: [Text("DOB"),
                                      Text(dob_)],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      Container(
                        height: 90,
                        width: 90,
                        decoration: BoxDecoration(
                            color: Colors.grey.shade300,
                            borderRadius: BorderRadius.circular(20.0),
                            image: photo_.startsWith('http') ? DecorationImage(
                                image: NetworkImage(photo_),
                                fit: BoxFit.cover) : null),
                        child: !photo_.startsWith('http') ? Icon(Icons.person, size: 50, color: Colors.grey.shade600) : null,
                        margin: EdgeInsets.only(left: 20.0),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20.0),
                  Container(
                    decoration: BoxDecoration(
                      // color: kGinColor,
                      borderRadius: BorderRadius.circular(20.0),
                    ),
                    child: Column(
                      children: [


                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                             Text("Profile Information"),
                            IconButton(onPressed: () async{
                              Navigator.push(context, MaterialPageRoute(builder: (context) => MyEditPage(title: ""),));

                            }, icon: Icon(Icons.edit)),
                          ],
                        ),
                        Divider(),
                        ListTile(
                          title: Text("Email"),
                          subtitle: Text(email_),
                          leading: Icon(Icons.mail_outline),
                        ),
                        ListTile(
                          title: Text("Phone"),
                          subtitle: Text(phone_),
                          leading: Icon(Icons.phone),
                        ),
                        ListTile(
                          title: Text("Address"),
                          subtitle: Text('$housename_,$buildingno_,$post_, $pin_, $village_,$taluk_,$district_$state_'),
                          leading: Icon(Icons.map),
                        ),
                        SizedBox(
                          height: 10,
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
      drawer: Drawer(
        width: 340,
        // Add a ListView to the drawer. This ensures the user can scroll
        // through the options in the drawer if there isn't enough vertical
        // space to fit everything.
        child: ListView(
          // Important: Remove any padding from the ListView.
          padding: EdgeInsets.zero,
          children: [
            UserAccountsDrawerHeader(
              currentAccountPicture: CircleAvatar(
                backgroundColor: Colors.white,
                backgroundImage: photo_.startsWith('http') ? NetworkImage(photo_) : null,
                child: !photo_.startsWith('http') ? Icon(Icons.person, size: 40) : null,
              ),
              accountEmail: Text(email_),
              accountName: Text(
                name_,
                style: TextStyle(fontSize: 18.0),
              ),
              decoration: BoxDecoration(
                color: Colors.black87,
              ),
              // child: Text('Drawer Header'),
            ),
            ListTile(
              title: const Text('Home', style: TextStyle(fontSize: 18.0),),
              leading: Icon(Icons.home),
              selected: _selectedIndex == 0,
              onTap: () {
                // Update the state of the app
                _onItemTapped(0);
                // Then close the drawer
                Navigator.pop(context);
              },
            ),



            ListTile(
              title: const Text('Own Vehicles', style: TextStyle(fontSize: 18.0),),
              leading: Icon(Icons.car_repair_sharp),

              selected: _selectedIndex == 1,
              onTap: () {
                // Update the state of the app
                _onItemTapped(1);
                // Then close the drawer
                Navigator.push(context, MaterialPageRoute(
                  builder: (context) => ViewOwnVehiclePage(title: "Home"),));


              },
            ),

            ListTile(
              title: const Text('Sent Requests', style: TextStyle(fontSize: 18.0),),
              leading: Icon(Icons.request_page_outlined),

              selected: _selectedIndex == 2,
              onTap: () {
                _onItemTapped(2);
                Navigator.pop(context);
                Navigator.push(context, MaterialPageRoute(
                  builder: (context) => ViewSentrequestPage(title: "Sent requests"),));

              },
            ),


            ListTile(
              title: const Text('Price Prediction', style: TextStyle(fontSize: 18.0),),
              leading: Icon(Icons.price_change),

              selected: _selectedIndex == 1,
              onTap: () async {
                // Update the state of the app
                _onItemTapped(1);
                // Then close the drawer
                Navigator.pop(context);
                Navigator.push(context, MaterialPageRoute(
                  builder: (context) => PredictpricePage(title: "Price Prediction"),));
              },
            ),
            ListTile(
              title: const Text('Ai Based Damage Detection', style: TextStyle(fontSize: 18.0),),
              leading: Icon(Icons.engineering),

              selected: _selectedIndex == 1,
              onTap: () {
                // Update the state of the app
                _onItemTapped(1);
                // Then close the drawer
                Navigator.pop(context);
                Navigator.push(context, MaterialPageRoute(
                  builder: (context) => PredictDamagePage(title: "Ai Based Damaage Checking"),));


              },
            ),


            ListTile(
              title: const Text('View Complaints', style: TextStyle(fontSize: 18.0),),
              leading: Icon(Icons.report_problem_outlined),

              selected: _selectedIndex == 5,
              onTap: () {
                _onItemTapped(5);
                Navigator.pop(context);
                Navigator.push(context, MaterialPageRoute(
                  builder: (context) => Viewcomplaint(title:"Complaints"),));

              },
            ),
            ListTile(
              title: const Text('Change Password', style: TextStyle(fontSize: 18.0),),
              leading: Icon(Icons.lock_outline),

              selected: _selectedIndex == 6,
              onTap: () {
                _onItemTapped(6);
                Navigator.pop(context);
                Navigator.push(context, MaterialPageRoute(
                  builder: (context) => MyChangePassword(title:"Change Password"),));

              },
            ),
            ListTile(
              title: const Text('Logout', style: TextStyle(fontSize: 18.0),),
              leading: Icon(Icons.logout),

              selected: _selectedIndex == 7,
              onTap: () {
                _onItemTapped(7);
                Navigator.pop(context);
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => MyAppnew()),
                  (Route<dynamic> route) => false,
                );
              },
            ),




          ],
        ),
      ),
    );
  }
  String name_="firstname";
  String sname_="secondname";
  String dob_="dateofbirth";
  String gender_="gender";
  String email_="email";
  String phone_="phonenumber";
  String housename_="housename";
  String buildingno_="buildingno";
  String post_="post";
  String pin_="pincode";
  String village_="village";
  String taluk_="taluk";
  String state_="state";
  String district_="district";
  String adaarno_="adaarno";
  String photo_="photo";
  String photo1_="idproof";

  void _send_data() async{



    SharedPreferences sh = await SharedPreferences.getInstance();
    String url = sh.getString('url').toString();
    String lid = sh.getString('lid').toString();
    String imgurl=sh.getString('imgurl').toString();

    final urls = Uri.parse('$url/user_view_profile/');
    try {
      final response = await http.post(urls, body: {
        'lid':lid,





      });
      if (response.statusCode == 200) {
        String status = jsonDecode(response.body)['status'];
        if (status=='ok') {
          String name=jsonDecode(response.body)['firstname'];
          String sname=jsonDecode(response.body)['secondname'];
          String dob=jsonDecode(response.body)['dateofbirth'];
          String gender=jsonDecode(response.body)['gender'];
          String email=jsonDecode(response.body)['email'];
          String phone=jsonDecode(response.body)['phonenumber'];
          String housename=jsonDecode(response.body)['housename'];
          String buildingno=jsonDecode(response.body)['buildingno'];
          String post=jsonDecode(response.body)['post'];
          String pin=jsonDecode(response.body)['pincode'];
          String district=jsonDecode(response.body)['district'];
          String village=jsonDecode(response.body)['village'];
          String taluk=jsonDecode(response.body)['taluk'];
          String state=jsonDecode(response.body)['state'];
          String adaarno=jsonDecode(response.body)['adaarno'];
          String photo=imgurl+jsonDecode(response.body)['photo'];
          String photo1=imgurl+jsonDecode(response.body)['idproof'];

          setState(() {

            name_= name;
            sname_=sname;
            dob_= dob;
            gender_= gender;
            email_= email;
            phone_= phone;
            housename_= housename;
            buildingno_=buildingno;
            post_= post;
            pin_= pin;
            district_= district;
            village_= village;
            taluk_= taluk;
            state_= state;
            adaarno_= adaarno;
            photo_= photo;
            photo1_= photo1;
          });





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

}
