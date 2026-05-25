
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:fluttertoast/fluttertoast.dart';


import 'main_1.dart';
void main() {
  runApp(const MyChangePassword(title: 'change password',));
}

class MyChangePassword extends StatelessWidget {
  const MyChangePassword({super.key, required String title});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EcoWheelX',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'Change Password'),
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
  TextEditingController currentpassword=TextEditingController();
  TextEditingController newpassword=TextEditingController();
  TextEditingController confirmpassword=TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextField(
                obscureText: true,
                controller: currentpassword,
                decoration: InputDecoration(
                    border: OutlineInputBorder(),labelText: "CURRENT PASSWORD"
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextField(
                obscureText: true,
                controller: newpassword,
                decoration: InputDecoration(
                    border: OutlineInputBorder(),labelText: "NEW PASSWORD"
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextField(
                obscureText: true,
                controller: confirmpassword,
                decoration: InputDecoration(
                    border: OutlineInputBorder(),labelText: "CONFIRM PASSWORD"
                ),
              ),
            ),
            Padding(
                padding: const EdgeInsets.all(8.0),
                child: ElevatedButton(
                  onPressed: () {
_send_data();
                  },child: Text("CONFIRM"),
                )
            ),
          ],
        ),
      ),
    );
  }

  void showMySnackbar(BuildContext context,String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: Duration(seconds: 3), // Adjust the duration as needed
      ),
    );
  }


  void _send_data() async{


    String cpassword=currentpassword.text;
    String npassword=newpassword.text;
    String cfpassword=confirmpassword.text;

    if(cpassword.length==0)
    {
        showMySnackbar(context,"Current password is missing");
    }
    else if(npassword.length==0)
    {
      showMySnackbar(context,"New password is missing");
    }
    else if(npassword.length <8)
    {
        showMySnackbar(context,"New password Must be minumum 8 charcter");
    }
    else if(cfpassword.length==0)
    {
      showMySnackbar(context,"Confirm  password is missing");
    }
    else if(cfpassword.length <8)
    {
      showMySnackbar(context,"Confirm password Must be minumum 8 charcter");
    }
    else if( npassword!= cfpassword)
    {
        showMySnackbar(context,"New password and confirm password must be same");
    }
    else
    {
      SharedPreferences sh = await SharedPreferences.getInstance();
      String url = sh.getString('url').toString();
      String lid = sh.getString('lid').toString();
      String oldpassword = sh.getString('oldpassword').toString();

      if(oldpassword==cpassword) {
        final urls = Uri.parse('$url/user_change_password/');
        try {
          final response = await http.post(urls, body: {
            'current': cpassword,
            'new': npassword,
            'confirm': cfpassword,
            'lid': lid,


          });
          if (response.statusCode == 200) {
            String status = jsonDecode(response.body)['status'];
            if (status == 'ok') {
              Fluttertoast.showToast(msg: "Password changed successfully. Please login with your new password");
              Navigator.push(context, MaterialPageRoute(
                builder: (context) => MyAppnew(),));
            } else {
              Fluttertoast.showToast(msg: 'Failed to change password');
            }
          }
          else {
            Fluttertoast.showToast(msg: 'Network Error');
          }
        }
        catch (e) {
          Fluttertoast.showToast(msg: e.toString());
        }
      }
      else
        {
          showMySnackbar(context,"Current password not match. Please login and try again");
        }
    }
  }
}
