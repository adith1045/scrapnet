
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:fluttertoast/fluttertoast.dart';

void main() {
  runApp(const Predictprice(title: 'Predict price',));
}

class Predictprice extends StatelessWidget {
  const Predictprice({super.key, required String title});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EcoWheelX',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const PredictpricePage(title: 'Price Prediction'),
    );
  }
}

class PredictpricePage extends StatefulWidget {
  const PredictpricePage({super.key, required this.title});
  final String title;

  @override
  State<PredictpricePage> createState() => _PredictpricePageState();
}

class _PredictpricePageState extends State<PredictpricePage> {

  TextEditingController namecontroller = TextEditingController();
  TextEditingController yearcontroller = TextEditingController();
  TextEditingController kmcontroller = TextEditingController();
  TextEditingController mileagecontroller = TextEditingController();
  TextEditingController enginecontroller = TextEditingController();
  TextEditingController seatcontroller = TextEditingController();

  // Dropdown values
  String? selectedFuel;
  String? selectedSellerType;
  String? selectedTransmission;
  String? selectedOwner;

  // Car names for autocomplete
  List<String> carNames = [];
  String selectedCarName = '';

  final List<String> fuelOptions = ['Petrol', 'Diesel', 'CNG', 'LPG', 'Electric'];
  final List<String> sellerTypeOptions = ['Individual', 'Dealer', 'Trustmark Dealer'];
  final List<String> transmissionOptions = ['Manual', 'Automatic'];
  final List<String> ownerOptions = ['First Owner', 'Second Owner', 'Third Owner', 'Fourth & Above Owner'];

  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _loadCarNames();
  }

  Future<void> _loadCarNames() async {
    try {
      SharedPreferences sh = await SharedPreferences.getInstance();
      String url = sh.getString('url').toString();
      final response = await http.get(Uri.parse('$url/car_names_api/'));
      if (response.statusCode == 200) {
        var jsondata = jsonDecode(response.body);
        if (jsondata['status'] == 'ok') {
          setState(() {
            carNames = List<String>.from(jsondata['names']);
          });
        }
      }
    } catch (e) {
      print("Error loading car names: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[

              // Car Name - Autocomplete
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Autocomplete<String>(
                  optionsBuilder: (TextEditingValue textEditingValue) {
                    if (textEditingValue.text.isEmpty) {
                      return const Iterable<String>.empty();
                    }
                    return carNames.where((name) =>
                        name.toLowerCase().contains(textEditingValue.text.toLowerCase())
                    );
                  },
                  onSelected: (String selection) {
                    setState(() {
                      selectedCarName = selection;
                    });
                  },
                  fieldViewBuilder: (context, controller, focusNode, onEditingComplete) {
                    namecontroller = controller;
                    return TextField(
                      controller: controller,
                      focusNode: focusNode,
                      onEditingComplete: onEditingComplete,
                      decoration: const InputDecoration(
                        border: OutlineInputBorder(),
                        labelText: "Vehicle Name",
                        hintText: "Type to search (e.g. Maruti Swift)",
                        prefixIcon: Icon(Icons.directions_car),
                      ),
                    );
                  },
                ),
              ),

              // Year
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextField(
                  controller: yearcontroller,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(), labelText: "Year",
                    hintText: "e.g. 2018",
                  ),
                ),
              ),

              // KM Driven
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextField(
                  controller: kmcontroller,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(), labelText: "Km Driven",
                    hintText: "e.g. 50000",
                  ),
                ),
              ),

              // Fuel Type - Dropdown
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: DropdownButtonFormField<String>(
                  value: selectedFuel,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(), labelText: "Fuel Type",
                  ),
                  items: fuelOptions.map((fuel) => DropdownMenuItem(
                    value: fuel,
                    child: Text(fuel),
                  )).toList(),
                  onChanged: (value) => setState(() => selectedFuel = value),
                ),
              ),

              // Seller Type - Dropdown
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: DropdownButtonFormField<String>(
                  value: selectedSellerType,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(), labelText: "Seller Type",
                  ),
                  items: sellerTypeOptions.map((type) => DropdownMenuItem(
                    value: type,
                    child: Text(type),
                  )).toList(),
                  onChanged: (value) => setState(() => selectedSellerType = value),
                ),
              ),

              // Transmission - Dropdown
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: DropdownButtonFormField<String>(
                  value: selectedTransmission,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(), labelText: "Transmission",
                  ),
                  items: transmissionOptions.map((t) => DropdownMenuItem(
                    value: t,
                    child: Text(t),
                  )).toList(),
                  onChanged: (value) => setState(() => selectedTransmission = value),
                ),
              ),

              // Owner - Dropdown
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: DropdownButtonFormField<String>(
                  value: selectedOwner,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(), labelText: "Owner",
                  ),
                  items: ownerOptions.map((o) => DropdownMenuItem(
                    value: o,
                    child: Text(o),
                  )).toList(),
                  onChanged: (value) => setState(() => selectedOwner = value),
                ),
              ),

              // Mileage
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextField(
                  controller: mileagecontroller,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(), labelText: "Mileage (kmpl)",
                    hintText: "e.g. 18.5",
                  ),
                ),
              ),

              // Engine
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextField(
                  controller: enginecontroller,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(), labelText: "Engine (CC)",
                    hintText: "e.g. 1200",
                  ),
                ),
              ),

              // Seats
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextField(
                  controller: seatcontroller,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(), labelText: "Seats",
                    hintText: "e.g. 5",
                  ),
                ),
              ),

              const SizedBox(height: 16),

              Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Theme.of(context).colorScheme.primary,
                        foregroundColor: Colors.white,
                      ),
                      onPressed: _isLoading ? null : () {
                        _send_data();
                      },
                      child: _isLoading 
                          ? const CircularProgressIndicator(color: Colors.white)
                          : const Text("PREDICT PRICE", style: TextStyle(fontSize: 16)),
                    ),
                  )
              ),
            ],
          ),
        ),
      ),
    );
  }

  int _mapFuel(String? fuel) {
    switch (fuel) {
      case 'Diesel': return 1;
      case 'CNG': return 2;
      case 'LPG': return 3;
      case 'Electric': return 4;
      default: return 0; // Petrol
    }
  }

  int _mapSellerType(String? type) {
    switch (type) {
      case 'Dealer': return 1;
      case 'Trustmark Dealer': return 2;
      default: return 0; // Individual
    }
  }

  int _mapTransmission(String? t) {
    switch (t) {
      case 'Automatic': return 1;
      default: return 0; // Manual
    }
  }

  int _mapOwner(String? o) {
    switch (o) {
      case 'Second Owner': return 1;
      case 'Third Owner': return 2;
      case 'Fourth & Above Owner': return 3;
      default: return 0; // First Owner
    }
  }

  void _send_data() async {
    String name = namecontroller.text;
    if (name.isEmpty) {
      Fluttertoast.showToast(msg: 'Please enter a vehicle name');
      return;
    }

    String year = yearcontroller.text;
    String km = kmcontroller.text;
    String mileage = mileagecontroller.text;
    String engine = enginecontroller.text;
    String seat = seatcontroller.text;

    setState(() {
      _isLoading = true;
    });

    SharedPreferences sh = await SharedPreferences.getInstance();
    String url = sh.getString('url').toString();

    final urls = Uri.parse('$url/prediction_post/');
    try {
      final response = await http.post(urls, body: {
        'name': name,
        'year': year.isNotEmpty ? year : '2020',
        'km_driven': km.isNotEmpty ? km : '50000',
        'fuel': _mapFuel(selectedFuel).toString(),
        'seller_type': _mapSellerType(selectedSellerType).toString(),
        'transmission': _mapTransmission(selectedTransmission).toString(),
        'owner': _mapOwner(selectedOwner).toString(),
        'Mileage': mileage.isNotEmpty ? mileage : '18.0',
        'engine': engine.isNotEmpty ? engine : '1200',
        'seat': seat.isNotEmpty ? seat : '5',
      });
      if (response.statusCode == 200) {
        String status = jsonDecode(response.body)['status'];

        if (status == 'ok') {
          String price = jsonDecode(response.body)['price'].toString();
          if (mounted) {
            showDialog(
              context: context,
              builder: (BuildContext context) {
                return AlertDialog(
                  title: const Text('Prediction Result'),
                  content: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.currency_rupee, color: Colors.green, size: 50),
                      const SizedBox(height: 15),
                      Text(
                        'Estimated Price: ₹ $price',
                        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'Vehicle: $name',
                        style: const TextStyle(fontSize: 14, color: Colors.grey),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                  actions: [
                    ElevatedButton(
                      onPressed: () => Navigator.of(context).pop(),
                      child: const Text('Close'),
                    ),
                  ],
                );
              },
            );
          }
        } else {
          String msg = jsonDecode(response.body)['message'] ?? 'Not Found';
          Fluttertoast.showToast(msg: msg);
        }
      } else {
        Fluttertoast.showToast(msg: 'Network Error');
      }
    } catch (e) {
      Fluttertoast.showToast(msg: e.toString());
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }
}
