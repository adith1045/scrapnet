

import 'dart:typed_data';
import 'package:flutter/foundation.dart' show kIsWeb;

import 'package:http/http.dart' as http;
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:image_picker/image_picker.dart';


void main() {
  runApp(const MyMySignup());
}

class MyMySignup extends StatelessWidget {
  const MyMySignup({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MySignup',
      theme: ThemeData(

        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MyMySignupPage(title: 'User Signup'),
    );
  }
}

class MyMySignupPage extends StatefulWidget {
  const MyMySignupPage({super.key, required this.title});

  final String title;

  @override
  State<MyMySignupPage> createState() => _MyMySignupPageState();
}

class _MyMySignupPageState extends State<MyMySignupPage> {

  String gender = "Male";
  
  // Web-compatible image storage using bytes instead of File
  Uint8List? _selectedImageBytes;
  Uint8List? _selectedImageBytes1;
  String photo = '';
  String photo1 = '';
  bool _isLoading = false;

  TextEditingController firstnameController = TextEditingController();
  TextEditingController secondnameController = TextEditingController();
  TextEditingController dateofbirthController = TextEditingController();
  TextEditingController phonenumberController = TextEditingController();
  TextEditingController housenameController = TextEditingController();
  TextEditingController buildingnoController = TextEditingController();
  TextEditingController pincodeController = TextEditingController();
  TextEditingController villageController = TextEditingController();
  TextEditingController talukController = TextEditingController();
  TextEditingController postController = TextEditingController();
  TextEditingController districtController = TextEditingController();
  TextEditingController stateController = TextEditingController();
  TextEditingController adaarnoController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmpasswordController = TextEditingController();

  @override
  void dispose() {
    firstnameController.dispose();
    secondnameController.dispose();
    dateofbirthController.dispose();
    phonenumberController.dispose();
    housenameController.dispose();
    buildingnoController.dispose();
    pincodeController.dispose();
    villageController.dispose();
    talukController.dispose();
    postController.dispose();
    districtController.dispose();
    stateController.dispose();
    adaarnoController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmpasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return PopScope(
      canPop: true,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Theme.of(context).colorScheme.inversePrimary,
          title: Text(widget.title),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              // Profile Photo
              const Text('Profile Photo', style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              _buildImagePicker(
                imageBytes: _selectedImageBytes,
                onTap: _chooseProfileImage,
                label: 'Select Profile Photo',
              ),
              
              const SizedBox(height: 20),
              
              // ID Proof Photo
              const Text('ID Proof Photo', style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              _buildImagePicker(
                imageBytes: _selectedImageBytes1,
                onTap: _chooseIdProofImage,
                label: 'Select ID Proof',
              ),
              
              const SizedBox(height: 20),
              
              _buildTextField(firstnameController, "First Name"),
              _buildTextField(secondnameController, "Second Name"),
              _buildTextField(dateofbirthController, "Date of Birth (DD/MM/YYYY)"),
              
              // Gender selection
              Card(
                child: Column(
                  children: [
                    RadioListTile(
                      value: "Male",
                      groupValue: gender,
                      onChanged: (value) => setState(() => gender = "Male"),
                      title: const Text("Male"),
                    ),
                    RadioListTile(
                      value: "Female",
                      groupValue: gender,
                      onChanged: (value) => setState(() => gender = "Female"),
                      title: const Text("Female"),
                    ),
                    RadioListTile(
                      value: "Other",
                      groupValue: gender,
                      onChanged: (value) => setState(() => gender = "Other"),
                      title: const Text("Other"),
                    ),
                  ],
                ),
              ),
              
              _buildTextField(emailController, "Email"),
              _buildTextField(phonenumberController, "Phone Number"),
              _buildTextField(adaarnoController, "Aadhaar Number"),
              _buildTextField(housenameController, "House Name"),
              _buildTextField(buildingnoController, "Building No"),
              _buildTextField(talukController, "Taluk"),
              _buildTextField(villageController, "Village"),
              _buildTextField(postController, "Post"),
              _buildTextField(pincodeController, "PIN Code"),
              _buildTextField(districtController, "District"),
              _buildTextField(stateController, "State"),
              _buildTextField(passwordController, "Password", obscureText: true),
              _buildTextField(confirmpasswordController, "Confirm Password", obscureText: true),

              const SizedBox(height: 20),
              
              ElevatedButton.icon(
                onPressed: _isLoading ? null : _sendData,
                icon: _isLoading
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.person_add),
                label: Text(_isLoading ? 'Signing up...' : 'Signup'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                ),
              ),
              
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("Already have an account? Login"),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(TextEditingController controller, String label, {bool obscureText = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: TextField(
        controller: controller,
        obscureText: obscureText,
        decoration: InputDecoration(
          border: const OutlineInputBorder(),
          labelText: label,
        ),
      ),
    );
  }

  Widget _buildImagePicker({
    required Uint8List? imageBytes,
    required VoidCallback onTap,
    required String label,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: 200,
        height: 200,
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade300, width: 2),
          borderRadius: BorderRadius.circular(12),
        ),
        child: imageBytes != null
            ? ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.memory(
                  imageBytes,
                  fit: BoxFit.cover,
                  width: 200,
                  height: 200,
                ),
              )
            : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.cloud_upload_outlined, size: 50, color: Colors.cyan),
                  const SizedBox(height: 8),
                  Text(
                    label,
                    style: const TextStyle(color: Colors.cyan),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
      ),
    );
  }

  /// Web-compatible image picker for profile photo
  Future<void> _chooseProfileImage() async {
    try {
      final picker = ImagePicker();
      final XFile? pickedImage = await picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 800,
        maxHeight: 800,
        imageQuality: 85,
      );

      if (pickedImage != null) {
        final bytes = await pickedImage.readAsBytes();
        setState(() {
          _selectedImageBytes = bytes;
          photo = base64Encode(bytes);
        });
        Fluttertoast.showToast(msg: 'Profile photo selected');
      }
    } catch (e) {
      Fluttertoast.showToast(msg: 'Error selecting image: ${e.toString()}');
      debugPrint('Image picker error: $e');
    }
  }

  /// Web-compatible image picker for ID proof
  Future<void> _chooseIdProofImage() async {
    try {
      final picker = ImagePicker();
      final XFile? pickedImage = await picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 800,
        maxHeight: 800,
        imageQuality: 85,
      );

      if (pickedImage != null) {
        final bytes = await pickedImage.readAsBytes();
        setState(() {
          _selectedImageBytes1 = bytes;
          photo1 = base64Encode(bytes);
        });
        Fluttertoast.showToast(msg: 'ID proof selected');
      }
    } catch (e) {
      Fluttertoast.showToast(msg: 'Error selecting image: ${e.toString()}');
      debugPrint('Image picker error: $e');
    }
  }

  void showMySnackbar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 3),
      ),
    );
  }

  Future<void> _sendData() async {
    String fname = firstnameController.text;
    String sname = secondnameController.text;
    String dob = dateofbirthController.text;
    String phone = phonenumberController.text;
    String housename = housenameController.text;
    String building = buildingnoController.text;
    String pin = pincodeController.text;
    String village = villageController.text;
    String taluk = talukController.text;
    String post = postController.text;
    String district = districtController.text;
    String state = stateController.text;
    String adhaar = adaarnoController.text;
    String email = emailController.text;
    String password = passwordController.text;
    String confirmpassword = confirmpasswordController.text;

    // Validation
    if (fname.isEmpty) {
      showMySnackbar(context, "Missing First name");
      return;
    }
    if (sname.isEmpty) {
      showMySnackbar(context, "Missing Second name");
      return;
    }
    if (dob.isEmpty) {
      showMySnackbar(context, "Missing Date of birth");
      return;
    }
    if (phone.isEmpty) {
      showMySnackbar(context, "Missing Phone number");
      return;
    }
    if (housename.isEmpty) {
      showMySnackbar(context, "Missing House name");
      return;
    }
    if (building.isEmpty) {
      showMySnackbar(context, "Missing building number");
      return;
    }
    if (pin.isEmpty) {
      showMySnackbar(context, "Missing Pin number");
      return;
    }
    if (village.isEmpty) {
      showMySnackbar(context, "Missing village");
      return;
    }
    if (taluk.isEmpty) {
      showMySnackbar(context, "Missing taluk");
      return;
    }
    if (post.isEmpty) {
      showMySnackbar(context, "Missing post");
      return;
    }
    if (district.isEmpty) {
      showMySnackbar(context, "Missing district");
      return;
    }
    if (state.isEmpty) {
      showMySnackbar(context, "Missing state");
      return;
    }
    if (adhaar.isEmpty) {
      showMySnackbar(context, "Missing Aadhaar");
      return;
    }
    if (email.isEmpty) {
      showMySnackbar(context, "Missing email address");
      return;
    }
    if (password.isEmpty) {
      showMySnackbar(context, "Missing password");
      return;
    }
    if (password.length < 8) {
      showMySnackbar(context, "Password must contain at least 8 characters");
      return;
    }
    if (confirmpassword.isEmpty) {
      showMySnackbar(context, "Missing confirm password");
      return;
    }
    if (password != confirmpassword) {
      showMySnackbar(context, "Password and confirm password don't match");
      return;
    }
    if (photo.isEmpty) {
      showMySnackbar(context, "Please select profile photo");
      return;
    }
    if (photo1.isEmpty) {
      showMySnackbar(context, "Please select ID proof");
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      SharedPreferences sh = await SharedPreferences.getInstance();
      String url = sh.getString('url').toString();

      final urls = Uri.parse('$url/user_signup/');
      final response = await http.post(urls, body: {
        "photo": photo,
        "photo1": photo1,
        "firstname": fname,
        "secondname": sname,
        "dateofbirth": dob,
        "gender": gender,
        "housename": housename,
        "email": email,
        "buildingno": building,
        "pincode": pin,
        "village": village,
        "taluk": taluk,
        "post": post,
        "district": district,
        "state": state,
        "phonenumber": phone,
        "adaarno": adhaar,
        "password": password,
        "confirmpassword": confirmpassword,
      });

      if (response.statusCode == 200) {
        String status = jsonDecode(response.body)['status'];
        if (status == 'ok') {
          Fluttertoast.showToast(msg: 'Registration Successful');
          if (mounted) {
            Navigator.pop(context);
          }
        } else {
          Fluttertoast.showToast(msg: 'Registration failed');
        }
      } else {
        Fluttertoast.showToast(msg: 'Network Error');
      }
    } catch (e) {
      Fluttertoast.showToast(msg: e.toString());
      debugPrint('Signup error: $e');
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }
}
