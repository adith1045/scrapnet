import 'dart:math';



import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:ecowheelex/screens/onboding/onboding_screen.dart';
import 'main_1.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EcoWheelX',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MyIPpage(title: 'IP Settings'),
    );
  }
}

class MyIPpage extends StatefulWidget {
  const MyIPpage({super.key, required this.title});


  final String title;

  @override
  State<MyIPpage> createState() => _MyIPpageState();
}

class _MyIPpageState extends State<MyIPpage> {

  TextEditingController firstname=TextEditingController();

  @override
  void initState() {
    super.initState();
    // Pre-fill with the Host's Actual IP address for guaranteed connectivity
    firstname.text = '127.0.0.1';
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: Colors.red),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Padding(
        padding: EdgeInsets.all(10.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[


            Text("Enter IP Address", style: TextStyle(
              fontSize: 25
            ),),
            
            const SizedBox(height: 8),
            const Text(
              "For emulator: use 10.0.2.2\nFor physical device: use your computer's IP",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),


            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextField(
                controller: firstname,
                decoration: InputDecoration(
                    border: OutlineInputBorder(),labelText: "Enter IP Address "
                ),
              ),
            ),
            Padding(
                padding: const EdgeInsets.all(8.0),
                child: ElevatedButton(
        
                  onPressed: () async {
                    String ip = firstname.text.trim();
                    
                    // Validate IP is not empty
                    if (ip.isEmpty) {
                      _showError('Please enter an IP address');
                      return;
                    }
        
                    SharedPreferences sh = await SharedPreferences.getInstance();
        
                    sh.setString("url","http://"+ ip+":8000/myapp");
                    sh.setString("imgurl","http://"+ ip+":8000");
        
                    Navigator.pushReplacement(context, MaterialPageRoute(
                      builder: (context) => const OnboardingScreen(),));
        
                  },
                  child: Text("Next"),
                )
            ),
          ],
        ),
      ),
    );
  }
}
