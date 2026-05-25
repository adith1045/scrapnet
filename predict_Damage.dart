

import 'dart:typed_data';
import 'package:flutter/foundation.dart' show kIsWeb;

import 'package:http/http.dart' as http;
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:file_picker/file_picker.dart';
import 'dart:io';

void main() {
  runApp(const PredictDamage());
}

class PredictDamage extends StatelessWidget {
  const PredictDamage({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MySignup',
      theme: ThemeData(

        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const PredictDamagePage(title: 'AI Damage Detection'),
    );
  }
}

class PredictDamagePage extends StatefulWidget {
  const PredictDamagePage({super.key, required this.title});

  final String title;

  @override
  State<PredictDamagePage> createState() => _PredictDamagePageState();
}

class _PredictDamagePageState extends State<PredictDamagePage> {
  // Web-compatible image storage using bytes instead of File
  Uint8List? _selectedImageBytes;
  String? _encodedImage;
  String photo = '';
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: true,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Theme.of(context).colorScheme.inversePrimary,
          title: Text(widget.title),
        ),
        body: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                if (_selectedImageBytes != null) ...[
                  InkWell(
                    onTap: _chooseAndUploadImage,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.memory(
                        _selectedImageBytes!,
                        height: 300,
                        width: 300,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextButton.icon(
                    onPressed: _chooseAndUploadImage,
                    icon: const Icon(Icons.refresh),
                    label: const Text('Change Image'),
                  ),
                ] else ...[
                  InkWell(
                    onTap: _chooseAndUploadImage,
                    child: Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey.shade300, width: 2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        children: [
                          Icon(
                            Icons.cloud_upload_outlined,
                            size: 80,
                            color: Colors.cyan,
                          ),
                          const SizedBox(height: 10),
                          const Text(
                            'Select Image',
                            style: TextStyle(
                              color: Colors.cyan,
                              fontSize: 18,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            'Tap to choose an image from gallery',
                            style: TextStyle(
                              color: Colors.grey.shade600,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],

                const SizedBox(height: 30),

                ElevatedButton.icon(
                  onPressed: _isLoading ? null : _sendData,
                  icon: _isLoading
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.analytics),
                  label: Text(_isLoading ? 'Analyzing...' : 'Predict Damage'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 30,
                      vertical: 15,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _chooseAndUploadImage() async {
    try {
      FilePickerResult? result = await FilePicker.pickFiles(
        type: FileType.image,
      );

      if (result != null) {
        // Read image as bytes
        File file = File(result.files.single.path!);
        final bytes = await file.readAsBytes();
        
        setState(() {
          _selectedImageBytes = bytes;
          _encodedImage = base64Encode(bytes);
          photo = _encodedImage!;
        });

        Fluttertoast.showToast(msg: 'Image selected successfully');
      }
    } catch (e) {
      Fluttertoast.showToast(msg: 'Error selecting image: ${e.toString()}');
      debugPrint('File picker error: $e');
    }
  }

  Future<void> _sendData() async {
    if (photo.isEmpty) {
      Fluttertoast.showToast(msg: 'Please select an image first');
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      SharedPreferences sh = await SharedPreferences.getInstance();
      String url = sh.getString('url').toString();

      final urls = Uri.parse('$url/damageprediction/');
      
      final response = await http.post(urls, body: {
        "photo": photo,
      });

      if (response.statusCode == 200) {
        String status = jsonDecode(response.body)['status'];
        if (status == 'ok') {
          String damagelevel = jsonDecode(response.body)['damagelevel'];
          bool isDamaged = jsonDecode(response.body)['is_damaged'] ?? false;
          double confidence = (jsonDecode(response.body)['confidence'] ?? 0.0).toDouble();
          
          if (mounted) {
            showDialog(
              context: context,
              builder: (BuildContext context) {
                return AlertDialog(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  title: const Text('AI Prediction Result', textAlign: TextAlign.center),
                  content: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        isDamaged ? Icons.warning_amber_rounded : Icons.check_circle,
                        color: isDamaged ? Colors.red : Colors.green,
                        size: 70,
                      ),
                      const SizedBox(height: 15),
                      Text(
                        damagelevel,
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: isDamaged ? Colors.red.shade700 : Colors.green.shade700,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 20),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: LinearProgressIndicator(
                          value: confidence / 100,
                          backgroundColor: Colors.grey.shade300,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            isDamaged ? Colors.red : Colors.green
                          ),
                          minHeight: 12,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'AI Confidence: ${confidence.toStringAsFixed(1)}%',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey.shade700,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  actions: <Widget>[
                    ElevatedButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                      child: const Text('Close'),
                    ),
                  ],
                );
              },
            );
          }
        } else {
          Fluttertoast.showToast(msg: 'Prediction failed: Not Found');
        }
      } else {
        Fluttertoast.showToast(msg: 'Network Error: ${response.statusCode}');
      }
    } catch (e) {
      Fluttertoast.showToast(msg: 'Error: ${e.toString()}');
      debugPrint('Send data error: $e');
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }
}
