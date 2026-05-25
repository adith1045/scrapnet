import 'package:flutter/material.dart';
import 'package:ecowheelex/screens/onboding/onboding_screen.dart';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:ecowheelex/ippage.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SharedPreferences prefs = await SharedPreferences.getInstance();
  String? url = prefs.getString('url');
  
  runApp(MyAppnew(
    startScreen: const MyIPpage(title: 'IP Settings')
  ));
}

class MyAppnew extends StatelessWidget {
  final Widget startScreen;
  
  const MyAppnew({
    super.key, 
    this.startScreen = const OnboardingScreen()
  });

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'The Flutter Way',
      theme: ThemeData(
        scaffoldBackgroundColor: Color(0xFFEEF1F8),
        primarySwatch: Colors.blue,
        fontFamily: "Intel",
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          errorStyle: TextStyle(height: 0),
          border: defaultInputBorder,
          enabledBorder: defaultInputBorder,
          focusedBorder: defaultInputBorder,
          errorBorder: defaultInputBorder,
        ),
      ),
      home: startScreen,
    );
  }
}

const defaultInputBorder = OutlineInputBorder(
  borderRadius: BorderRadius.all(Radius.circular(16)),
  borderSide: BorderSide(
    color: Color(0xFFDEE3F2),
    width: 1,
  ),
);
