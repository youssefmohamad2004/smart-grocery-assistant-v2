
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// Colors
const navy = Color(0xFF12203A);
const blue = Color(0xFF286EBE);
const cyan = Color(0xFF4BBED2);
const light = Color(0xFFF5F8FC);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Smart Grocery',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: blue),
      ),
      home: const GroceryHome(),
    );
  }
}

class GroceryHome extends StatefulWidget {
  const GroceryHome({super.key});

  @override
  State<GroceryHome> createState() => _GroceryHomeState();
}

class _GroceryHomeState extends State<GroceryHome> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: navy,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Container(
              width: 440,
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: light,
                borderRadius: BorderRadius.circular(20),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 20,
                  ),
                ],
              ),
              child: Column(
                children: [

                  // Header
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(22),
                    decoration: BoxDecoration(
                      color: blue,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Text(
                      'MY SHOPPING LIST',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  const SizedBox(height: 25),

                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
