import 'package:ecowheelex/edit_profile.dart';
import 'package:ecowheelex/user_edit_profile.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';
// import 'package:fluttertoast/fluttertoast.dart';

// import 'package:shared_preferences/shared_preferences.dart';

// import 'editprofile.dart';
void main() {
  runApp(const ViewProfile());
}

class ViewProfile extends StatelessWidget {

  const ViewProfile({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'View Profile',
      theme: ThemeData(

        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const ViewProfilePage(title: 'View Profile'),
    );
  }
}

class ViewProfilePage extends StatefulWidget {
  const ViewProfilePage({super.key, required this.title});

  final String title;

  @override
  State<ViewProfilePage> createState() => _ViewProfilePageState();
}

class _ViewProfilePageState extends State<ViewProfilePage> {

  _ViewProfilePageState()
  {
    _send_data();
  }
  @override
  Widget build(BuildContext context) {



    return WillPopScope(
      onWillPop: () async{ return true; },
      child: Scaffold(
        appBar: AppBar(
          leading: BackButton( ),
          backgroundColor: Theme.of(context).colorScheme.primary,
          title: Text(widget.title),
        ),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[


              CircleAvatar(radius: 50,),
              Column(
                children: [
                  Image(image: NetworkImage(photo_),height: 200,width: 200,),
                  Image(image: NetworkImage(photo1_),height: 200,width: 200,),
                  Padding(
                    padding: EdgeInsets.all(5),
                    child: Text(name_),
                  ),Padding(
                    padding: EdgeInsets.all(5),
                    child: Text(sname_),
                  ),
                  Padding(
                    padding: EdgeInsets.all(5),
                    child: Text(dob_),
                  ),
                  Padding(
                    padding: EdgeInsets.all(5),
                    child: Text(gender_),
                  ),
                  Padding(
                    padding: EdgeInsets.all(5),
                    child: Text(email_),
                  ),
                  Padding(
                    padding: EdgeInsets.all(5),
                    child: Text(phone_),
                  ), Padding(
                    padding: EdgeInsets.all(5),
                    child: Text(buildingno_),
                  ),
                  Padding(
                    padding: EdgeInsets.all(5),
                    child: Text(housename_),
                  ),
                  Padding(
                    padding: EdgeInsets.all(5),
                    child: Text(taluk_),
                  ),Padding(
                    padding: EdgeInsets.all(5),
                    child: Text(village_),
                  ),
                  Padding(
                    padding: EdgeInsets.all(5),
                    child: Text(post_),
                  ),
                  Padding(
                    padding: EdgeInsets.all(5),
                    child: Text(pin_),
                  ),
                  Padding(
                    padding: EdgeInsets.all(5),
                    child: Text(district_),
                  ), Padding(
                    padding: EdgeInsets.all(5),
                    child: Text(state_),
                  ),
                  Padding(
                    padding: EdgeInsets.all(5),
                    child: Text(adaarno_),
                  ),

                ],
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(
                    builder: (context) => const MyEditPage(title: '',),));
                },
                child: Text("Edit Profile"),
              ),

            ],
          ),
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
