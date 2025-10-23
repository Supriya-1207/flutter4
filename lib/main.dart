import 'package:flutter/material.dart';

void main() {
  runApp(const ClothingSizeApp());
}

class ClothingSizeApp extends StatelessWidget {
  const ClothingSizeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Clothing Size Selector',
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text(
            'Clothing Size Selector',
            style: TextStyle(color: Colors.white),
          ),
          backgroundColor: Colors.pinkAccent,
          centerTitle: true,
        ),
        body: const ClothingSizeForm(),
      ),
    );
  }
}

class ClothingSizeForm extends StatefulWidget {
  const ClothingSizeForm({super.key});

  @override
  State<ClothingSizeForm> createState() => _ClothingSizeFormState();
}

class _ClothingSizeFormState extends State<ClothingSizeForm> {
  final TextEditingController _clothController = TextEditingController();
  final TextEditingController _sizeController = TextEditingController();
  String result = '';

  void calculateSelection() {
    String clothing = _clothController.text.trim();
    String size = _sizeController.text.trim();

    if (clothing.isEmpty || size.isEmpty) {
      setState(() {
        result = 'Please enter both clothing type and size!';
      });
      return;
    }

    setState(() {
      result = 'You selected $clothing of size $size — Perfect Fit!';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.pink.shade50,
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(height: 40),
          const Text(
            'Clothing Size Selector',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 40),
          TextField(
            controller: _clothController,
            decoration: InputDecoration(
              labelText: 'Enter Clothing Type',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
          const SizedBox(height: 20),
          TextField(
            controller: _sizeController,
            decoration: InputDecoration(
              labelText: 'Enter Size (e.g., S, M, L, XL)',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
          const SizedBox(height: 30),
          ElevatedButton(
            onPressed: calculateSelection,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.deepPurple,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(
                vertical: 12,
                horizontal: 40,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: const Text(
              'Confirm Selection',
              style: TextStyle(fontSize: 16),
            ),
          ),
          const SizedBox(height: 30),
          Text(
            result,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 18,
              color: Colors.pink,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
  