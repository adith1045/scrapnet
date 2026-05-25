// import 'dart:convert';
// import 'dart:io';
//
// import 'package:eco_wheelx/user_view_profile.dart';
// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:image_picker/image_picker.dart%20';
// import 'package:permission_handler/permission_handler.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
//
//
// void main() {
//   runApp(const MyEdit ());
// }
//
// class MyEdit extends StatelessWidget {
//   const MyEdit({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'EcoWheelX',
//       theme: ThemeData(
//         colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
//         useMaterial3: true,
//       ),
//       home: const MyEditPage(title: 'Flutter Demo Home Page'),
//     );
//   }
// }
//
// class MyEditPage extends StatefulWidget {
//   const MyEditPage({super.key, required this.title});
//
//
//   final String title;
//
//   @override
//   State<MyEditPage> createState() => _MyEditPageState();
// }
//
// class _MyEditPageState extends State<MyEditPage> {
//   _MyEditPageState(){
//     _send_data();
//   }
//   TextEditingController firstname=TextEditingController();
//   TextEditingController secondname=TextEditingController();
//   TextEditingController dateofbirth=TextEditingController();
//   TextEditingController housename=TextEditingController();
//   TextEditingController buildingno=TextEditingController();
//   TextEditingController pincode=TextEditingController();
//   TextEditingController village=TextEditingController();
//   TextEditingController taluk=TextEditingController();
//   TextEditingController post=TextEditingController();
//   TextEditingController district=TextEditingController();
//   TextEditingController state=TextEditingController();
//   TextEditingController adaarno=TextEditingController();
//   TextEditingController emaill=TextEditingController();
//   TextEditingController phone=TextEditingController();
//
//
//   String genderr="Male";
//   String uphoto="";
//   String uphoto1="";
//
//   get phonenumber => null;
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: Theme.of(context).colorScheme.inversePrimary,
//         title: Text(widget.title),
//       ),
//       body: SingleChildScrollView(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: <Widget>[
//             if (_selectedImage != null) ...{
//               InkWell(
//                 child:
//                 Image.file(_selectedImage!, height: 400,),
//                 radius: 399,
//                 onTap: _checkPermissionAndChooseImage,
//                 // borderRadius: BorderRadius.all(Radius.circular(200)),
//               ),
//             } else ...{
//               // Image(image: NetworkImage(),height: 100, width: 70,fit: BoxFit.cover,),
//               InkWell(
//                 onTap: _checkPermissionAndChooseImage,
//                 child:Column(
//                   children: [
//                     Image(image: NetworkImage(uphoto),height: 200,width: 200,),
//                     Text('Select Image',style: TextStyle(color: Colors.cyan))
//                   ],
//                 ),
//               ),
//             }, if (_selectedImage1 != null) ...{
//               InkWell(
//                 child:
//                 Image.file(_selectedImage1!, height: 400,),
//                 radius: 399,
//                 onTap: _checkPermissionAndChooseImage1,
//                 // borderRadius: BorderRadius.all(Radius.circular(200)),
//               ),
//             } else ...{
//               // Image(image: NetworkImage(),height: 100, width: 70,fit: BoxFit.cover,),
//               InkWell(
//                 onTap: _checkPermissionAndChooseImage1,
//                 child:Column(
//                   children: [
//                     Image(image: NetworkImage(uphoto1),height: 200,width: 200,),
//                     Text('Select Image',style: TextStyle(color: Colors.cyan))
//                   ],
//                 ),
//               ),
//             },
//             Padding(
//                 padding: const EdgeInsets.all(8.0),
//                 child: CircleAvatar(radius: 60)
//             ),
//             Padding(
//               padding: const EdgeInsets.all(8.0),
//               child: TextField(
//                 controller: firstname,
//                 decoration: InputDecoration(
//                     border: OutlineInputBorder(),labelText: "First Name"
//                 ),
//               ),
//             ),
//             Padding(
//               padding: const EdgeInsets.all(8.0),
//               child: TextField(
//                 controller: secondname,
//                 decoration: InputDecoration(
//                     border: OutlineInputBorder(),labelText: "Second Name"
//                 ),
//               ),
//             ),
//             Padding(
//               padding: const EdgeInsets.all(8.0),
//               child: TextField(
//                 controller: dateofbirth,
//                 decoration: InputDecoration(
//                     border: OutlineInputBorder(),labelText: "Date of Birth"
//                 ),
//               ),
//             ),
//             Padding(
//                 padding: const EdgeInsets.all(8.0),
//                 child: Column(
//                   children: [
//                     RadioListTile(title: Text("Male"), value: "Male", groupValue: genderr, onChanged: (value) => setState(() {
//                       genderr="Male";
//                     }),),
//                     RadioListTile(title: Text("Female"), value: "Female", groupValue: genderr, onChanged: (value) => setState(() {
//                       genderr="Female";
//                     }),),
//                     RadioListTile(title: Text("Other"), value: "Other", groupValue: genderr, onChanged: (value) => setState(() {
//                       genderr="Other";
//                     }),),
//                   ],
//                 )
//             ),
//             Padding(
//               padding: const EdgeInsets.all(8.0),
//               child: TextField(
//                 decoration: InputDecoration(
//                     border: OutlineInputBorder(),labelText: "ID Proof"
//                 ),
//               ),
//             ),
//             Padding(
//                 padding: const EdgeInsets.all(8.0),
//                 child: CircleAvatar(radius: 60)
//             ),
//             Padding(
//               padding: const EdgeInsets.all(8.0),
//               child: TextField(
//                 controller: adaarno,
//                 decoration: InputDecoration(
//                     border: OutlineInputBorder(),labelText: "Adhaar No"
//                 ),
//               ),
//             ),
//             Padding(
//               padding: const EdgeInsets.all(8.0),
//               child: TextField(
//                 controller: emaill,
//                 decoration: InputDecoration(
//                     border: OutlineInputBorder(),labelText: "Email"
//                 ),
//               ),
//             ),
//             Padding(
//               padding: const EdgeInsets.all(8.0),
//               child: TextField(
//                 controller: state,
//                 decoration: InputDecoration(
//                     border: OutlineInputBorder(),labelText: "State"
//                 ),
//               ),
//             ),
//             Padding(
//               padding: const EdgeInsets.all(8.0),
//               child: TextField(
//                 controller: district,
//                 decoration: InputDecoration(
//                     border: OutlineInputBorder(),labelText: "District"
//                 ),
//               ),
//             ),
//             Padding(
//               padding: const EdgeInsets.all(8.0),
//               child: TextField(
//                 controller: taluk,
//                 decoration: InputDecoration(
//                     border: OutlineInputBorder(),labelText: "Taluk"
//                 ),
//               ),
//             ),
//             Padding(
//               padding: const EdgeInsets.all(8.0),
//               child: TextField(
//                 controller: village,
//                 decoration: InputDecoration(
//                     border: OutlineInputBorder(),labelText: "Village"
//                 ),
//               ),
//             ),
//             Padding(
//               padding: const EdgeInsets.all(8.0),
//               child: TextField(
//                 controller: housename,
//                 decoration: InputDecoration(
//                     border: OutlineInputBorder(),labelText: "House Name"
//                 ),
//               ),
//             ),
//             Padding(
//               padding: const EdgeInsets.all(8.0),
//               child: TextField(
//                 controller: buildingno,
//                 decoration: InputDecoration(
//                     border: OutlineInputBorder(),labelText: "Building No"
//                 ),
//               ),
//             ),
//             Padding(
//               padding: const EdgeInsets.all(8.0),
//               child: TextField(
//                 controller: post,
//                 decoration: InputDecoration(
//                     border: OutlineInputBorder(),labelText: "Post"
//                 ),
//               ),
//             ),
//             Padding(
//               padding: const EdgeInsets.all(8.0),
//               child: TextField(
//                 controller: pincode,
//                 decoration: InputDecoration(
//                     border: OutlineInputBorder(),labelText: "Pin Code"
//                 ),
//               ),
//             ),Padding(
//               padding: const EdgeInsets.all(8.0),
//               child: TextField(
//                 controller: phone,
//                 decoration: InputDecoration(
//                     border: OutlineInputBorder(),labelText: "Pin Code"
//                 ),
//               ),
//             ),
//             Padding(
//                 padding: const EdgeInsets.all(8.0),
//                 child: TextButton(
//                   onPressed: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(builder: (context) => ViewProfilePage(title: '',)),
//                     );
//                   },child: Text("UPDATE"),
//                 )
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//   void _send_data() async{
//
//
//
//     SharedPreferences sh = await SharedPreferences.getInstance();
//     String url = sh.getString('url').toString();
//     String lid = sh.getString('lid').toString();
//     String imgurl=sh.getString('imgurl').toString();
//
//     final urls = Uri.parse('$url/user_view_profile/');
//     try {
//       final response = await http.post(urls, body: {
//         'lid':lid,
//
//
//
//
//
//       });
//       if (response.statusCode == 200) {
//         String status = jsonDecode(response.body)['status'];
//         if (status=='ok') {
//           String name=jsonDecode(response.body)['firstname'].toString();
//           String sname=jsonDecode(response.body)['secondname'].toString();
//           String dob=jsonDecode(response.body)['dateofbirth'].toString();
//           String gender=jsonDecode(response.body)['gender'].toString();
//           String email=jsonDecode(response.body)['email'].toString();
//           String phone=jsonDecode(response.body)['phonenumber'].toString();
//           String Hname=jsonDecode(response.body)['housename'].toString();
//           String buildingnoo=jsonDecode(response.body)['buildingno'].toString();
//           String postt=jsonDecode(response.body)['post'].toString();
//           String pin=jsonDecode(response.body)['pincode'].toString();
//           String districtt=jsonDecode(response.body)['district'].toString();
//           String villagee=jsonDecode(response.body)['village'].toString();
//           String talukk=jsonDecode(response.body)['taluk'].toString();
//           String statee=jsonDecode(response.body)['state'].toString();
//           String adaarnoo=jsonDecode(response.body)['adaarno'].toString();
//           String photoo=sh.getString("imgurl").toString()+jsonDecode(response.body)['photo'];
//           String photoo1=imgurl+jsonDecode(response.body)['photo1'];
//
//           setState(() {
//
//             firstname.text=name;
//             secondname.text=sname;
//             dateofbirth.text= dob;
//             genderr= gender;
//             emaill.text= email;
//             phonenumber.text= phone;
//             housename.text=Hname;
//             buildingno.text=buildingnoo;
//             post.text= postt;
//             pincode.text= pin;
//             district.text= districtt;
//             village.text= villagee;
//             taluk.text= talukk;
//             state.text= statee;
//             adaarno.text= adaarnoo;
//             uphoto= photoo;
//             uphoto1= photoo1;
//           });
//
//
//
//
//
//         }else {
//           Fluttertoast.showToast(msg: 'Not Found');
//         }
//       }
//       else {
//         Fluttertoast.showToast(msg: 'Network Error');
//       }
//     }
//     catch (e){
//       Fluttertoast.showToast(msg: e.toString());
//     }
//   }
//
//   File? _selectedImage;
//   String? _encodedImage;
//   File? _selectedImage1;
//   String? _encodedImage1;
//   Future<void> _chooseAndUploadImage() async {
//     final picker = ImagePicker();
//     final pickedImage = await picker.pickImage(source: ImageSource.gallery);
//
//     if (pickedImage != null) {
//       setState(() {
//         _selectedImage = File(pickedImage.path);
//         _encodedImage = base64Encode(_selectedImage!.readAsBytesSync());
//         photo = _encodedImage.toString();
//       });
//     }
//   }
//
//   Future<void> _checkPermissionAndChooseImage() async {
//     final PermissionStatus status = await Permission.mediaLibrary.request();
//     if (status.isGranted) {
//       _chooseAndUploadImage();
//     } else {
//       showDialog(
//         context: context,
//         builder: (BuildContext context) => AlertDialog(
//           title: const Text('Permission Denied'),
//           content: const Text(
//             'Please go to app settings and grant permission to choose an image.',
//           ),
//           actions: [
//             TextButton(
//               onPressed: () => Navigator.pop(context),
//               child: const Text('OK'),
//             ),
//           ],
//         ),
//       );
//     }
//   }
//
//   String photo = '';
//
//   Future<void> _chooseAndUploadImage1() async {
//     final picker = ImagePicker();
//     final pickedImage = await picker.pickImage(source: ImageSource.gallery);
//
//     if (pickedImage != null) {
//       setState(() {
//         _selectedImage1 = File(pickedImage.path);
//         _encodedImage1 = base64Encode(_selectedImage1!.readAsBytesSync());
//         photo1 = _encodedImage1.toString();
//       });
//     }
//   }
//
//   Future<void> _checkPermissionAndChooseImage1() async {
//     final PermissionStatus status = await Permission.mediaLibrary.request();
//     if (status.isGranted) {
//       _chooseAndUploadImage1();
//     } else {
//       showDialog(
//         context: context,
//         builder: (BuildContext context) => AlertDialog(
//           title: const Text('Permission Denied'),
//           content: const Text(
//             'Please go to app settings and grant permission to choose an image.',
//           ),
//           actions: [
//             TextButton(
//               onPressed: () => Navigator.pop(context),
//               child: const Text('OK'),
//             ),
//           ],
//         ),
//       );
//     }
//   }
//
//   String photo1 = '';
//
// }
