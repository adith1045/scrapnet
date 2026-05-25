

import 'dart:typed_data';
import 'package:flutter/foundation.dart' show kIsWeb;

import 'package:ecowheelex/user_view_profile.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:image_picker/image_picker.dart';


void main() {
  runApp(const MyEdit());
}

class MyEdit extends StatelessWidget {
  const MyEdit({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Edit Profile',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MyEditPage(title: 'Edit Profile'),
    );
  }
}

class MyEditPage extends StatefulWidget {
  const MyEditPage({super.key, required this.title});

  final String title;

  @override
  State<MyEditPage> createState() => _MyEditPageState();
}

class _MyEditPageState extends State<MyEditPage> {
  String gender = "Male";
  String genderr = "Male";
  
  // Web-compatible image storage
  Uint8List? _selectedImageBytes;
  Uint8List? _selectedImageBytes1;
  String nphoto = "";
  String n1photo = "";
  bool _isLoading = false;
  bool _isLoadingData = true;

  TextEditingController firstname = TextEditingController();
  TextEditingController secondname = TextEditingController();
  TextEditingController dateofbirth = TextEditingController();
  TextEditingController housename = TextEditingController();
  TextEditingController buildingno = TextEditingController();
  TextEditingController pincode = TextEditingController();
  TextEditingController village = TextEditingController();
  TextEditingController taluk = TextEditingController();
  TextEditingController post = TextEditingController();
  TextEditingController district = TextEditingController();
  TextEditingController state = TextEditingController();
  TextEditingController adaarno = TextEditingController();
  TextEditingController emaill = TextEditingController();
  TextEditingController phone = TextEditingController();

  @override
  void initState() {
    super.initState();
    _getData();
  }

  @override
  void dispose() {
    firstname.dispose();
    secondname.dispose();
    dateofbirth.dispose();
    housename.dispose();
    buildingno.dispose();
    pincode.dispose();
    village.dispose();
    taluk.dispose();
    post.dispose();
    district.dispose();
    state.dispose();
    adaarno.dispose();
    emaill.dispose();
    phone.dispose();
    super.dispose();
  }

  void showMySnackbar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 3),
      ),
    );
  }

  Future<void> _getData() async {
    try {
      SharedPreferences sh = await SharedPreferences.getInstance();
      String url = sh.getString('url').toString();
      String lid = sh.getString('lid').toString();

      final urls = Uri.parse('$url/user_view_profile/');
      final response = await http.post(urls, body: {'lid': lid});

      if (response.statusCode == 200) {
        String status = jsonDecode(response.body)['status'];
        if (status == 'ok') {
          String name = jsonDecode(response.body)['firstname'].toString();
          String sname = jsonDecode(response.body)['secondname'].toString();
          String dob = jsonDecode(response.body)['dateofbirth'].toString();
          String genderVal = jsonDecode(response.body)['gender'].toString();
          String email = jsonDecode(response.body)['email'].toString();
          String phonee = jsonDecode(response.body)['phonenumber'].toString();
          String Hname = jsonDecode(response.body)['housename'].toString();
          String buildingnoo = jsonDecode(response.body)['buildingno'].toString();
          String postt = jsonDecode(response.body)['post'].toString();
          String pin = jsonDecode(response.body)['pincode'].toString();
          String districtt = jsonDecode(response.body)['district'].toString();
          String villagee = jsonDecode(response.body)['village'].toString();
          String talukk = jsonDecode(response.body)['taluk'].toString();
          String statee = jsonDecode(response.body)['state'].toString();
          String adaarnoo = jsonDecode(response.body)['adaarno'].toString();
          String photoo = sh.getString("imgurl").toString() + jsonDecode(response.body)['photo'];
          String photoo1 = sh.getString("imgurl").toString() + jsonDecode(response.body)['idproof'];

          if (mounted) {
            setState(() {
              firstname.text = name;
              secondname.text = sname;
              dateofbirth.text = dob;
              genderr = genderVal;
              emaill.text = email;
              phone.text = phonee;
              housename.text = Hname;
              buildingno.text = buildingnoo;
              post.text = postt;
              pincode.text = pin;
              district.text = districtt;
              village.text = villagee;
              taluk.text = talukk;
              state.text = statee;
              adaarno.text = adaarnoo;
              nphoto = photoo;
              n1photo = photoo1;
              _isLoadingData = false;
            });
          }
        } else {
          Fluttertoast.showToast(msg: 'Not Found');
          setState(() => _isLoadingData = false);
        }
      } else {
        Fluttertoast.showToast(msg: 'Network Error');
        setState(() => _isLoadingData = false);
      }
    } catch (e) {
      Fluttertoast.showToast(msg: e.toString());
      if (mounted) setState(() => _isLoadingData = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoadingData) {
      return Scaffold(
        appBar: AppBar(
          backgroundColor: Theme.of(context).colorScheme.inversePrimary,
          title: Text(widget.title),
        ),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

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
                networkUrl: nphoto,
                onTap: _chooseProfileImage,
                label: 'Change Profile Photo',
              ),

              const SizedBox(height: 20),

              _buildTextField(firstname, "First Name"),
              _buildTextField(secondname, "Second Name"),
              _buildTextField(dateofbirth, "Date of Birth"),

              // Gender selection
              Card(
                child: Column(
                  children: [
                    RadioListTile(
                      title: const Text("Male"),
                      value: "Male",
                      groupValue: genderr,
                      onChanged: (value) => setState(() => genderr = "Male"),
                    ),
                    RadioListTile(
                      title: const Text("Female"),
                      value: "Female",
                      groupValue: genderr,
                      onChanged: (value) => setState(() => genderr = "Female"),
                    ),
                    RadioListTile(
                      title: const Text("Other"),
                      value: "Other",
                      groupValue: genderr,
                      onChanged: (value) => setState(() => genderr = "Other"),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // ID Proof Photo
              const Text('ID Proof Photo', style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              _buildImagePicker(
                imageBytes: _selectedImageBytes1,
                networkUrl: n1photo,
                onTap: _chooseIdProofImage,
                label: 'Change ID Proof',
              ),

              const SizedBox(height: 20),

              _buildTextField(adaarno, "Aadhaar No"),
              _buildTextField(emaill, "Email"),
              _buildTextField(state, "State"),
              _buildTextField(district, "District"),
              _buildTextField(taluk, "Taluk"),
              _buildTextField(village, "Village"),
              _buildTextField(housename, "House Name"),
              _buildTextField(buildingno, "Building No"),
              _buildTextField(post, "Post"),
              _buildTextField(pincode, "Pin Code"),
              _buildTextField(phone, "Phone"),

              const SizedBox(height: 20),

              ElevatedButton.icon(
                onPressed: _isLoading ? null : _sendData,
                icon: _isLoading
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.save),
                label: Text(_isLoading ? 'Saving...' : 'Confirm Edit'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(TextEditingController controller, String label) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          border: const OutlineInputBorder(),
          labelText: label,
        ),
      ),
    );
  }

  Widget _buildImagePicker({
    required Uint8List? imageBytes,
    required String networkUrl,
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
        child: ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: imageBytes != null
              ? Image.memory(imageBytes, fit: BoxFit.cover, width: 200, height: 200)
              : networkUrl.isNotEmpty
                  ? Image.network(
                      networkUrl,
                      fit: BoxFit.cover,
                      width: 200,
                      height: 200,
                      errorBuilder: (context, error, stackTrace) => _buildPlaceholder(label),
                    )
                  : _buildPlaceholder(label),
        ),
      ),
    );
  }

  Widget _buildPlaceholder(String label) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.cloud_upload_outlined, size: 50, color: Colors.cyan),
        const SizedBox(height: 8),
        Text(label, style: const TextStyle(color: Colors.cyan), textAlign: TextAlign.center),
      ],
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
          nphoto = base64Encode(bytes);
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
          n1photo = base64Encode(bytes);
        });
        Fluttertoast.showToast(msg: 'ID proof selected');
      }
    } catch (e) {
      Fluttertoast.showToast(msg: 'Error selecting image: ${e.toString()}');
      debugPrint('Image picker error: $e');
    }
  }

  Future<void> _sendData() async {
    String name = firstname.text;
    String sname = secondname.text;
    String dob = dateofbirth.text;
    String genderVal = genderr;
    String email = emaill.text;
    String phonee = phone.text;
    String Hname = housename.text;
    String buildingnoo = buildingno.text;
    String postt = post.text;
    String pin = pincode.text;
    String districtt = district.text;
    String villagee = village.text;
    String talukk = taluk.text;
    String statee = state.text;
    String adaarnoo = adaarno.text;

    // Validation
    if (name.isEmpty) {
      showMySnackbar(context, "Name is missing");
      return;
    }
    if (sname.isEmpty) {
      showMySnackbar(context, "Second name is missing");
      return;
    }
    if (dob.isEmpty) {
      showMySnackbar(context, "Date of birth is missing");
      return;
    }
    if (email.isEmpty) {
      showMySnackbar(context, "Email is missing");
      return;
    }
    if (phonee.isEmpty) {
      showMySnackbar(context, "Phone number is missing");
      return;
    }
    if (Hname.isEmpty) {
      showMySnackbar(context, "House name is missing");
      return;
    }
    if (buildingnoo.isEmpty) {
      showMySnackbar(context, "Building number is missing");
      return;
    }
    if (postt.isEmpty) {
      showMySnackbar(context, "Post is missing");
      return;
    }
    if (villagee.isEmpty) {
      showMySnackbar(context, "Village is missing");
      return;
    }
    if (talukk.isEmpty) {
      showMySnackbar(context, "Taluk is missing");
      return;
    }
    if (statee.isEmpty) {
      showMySnackbar(context, "State is missing");
      return;
    }
    if (adaarnoo.isEmpty) {
      showMySnackbar(context, "Aadhaar is missing");
      return;
    }

    setState(() => _isLoading = true);

    try {
      SharedPreferences sh = await SharedPreferences.getInstance();
      String url = sh.getString('url').toString();
      String lid = sh.getString('lid').toString();

      final urls = Uri.parse('$url/user_edit_profile/');
      final response = await http.post(urls, body: {
        "idproof": nphoto,
        "photo": n1photo,
        'firstname': name,
        'secondname': sname,
        'dateofbirth': dob,
        'gender': genderVal,
        'housename': Hname,
        'buildingno': buildingnoo,
        'email': email,
        'phonenumber': phonee,
        'state': statee,
        'village': villagee,
        'taluk': talukk,
        'post': postt,
        'pincode': pin,
        'adaarno': adaarnoo,
        'district': districtt,
        'lid': lid,
      });

      if (response.statusCode == 200) {
        String status = jsonDecode(response.body)['status'];
        if (status == 'ok') {
          Fluttertoast.showToast(msg: 'Updated Successfully');
          if (mounted) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => ViewProfilePage(title: '')),
            );
          }
        } else {
          Fluttertoast.showToast(msg: 'Update failed');
        }
      } else {
        Fluttertoast.showToast(msg: 'Network Error');
      }
    } catch (e) {
      Fluttertoast.showToast(msg: e.toString());
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }
}
