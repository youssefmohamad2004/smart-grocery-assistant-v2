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
      body: Center(
        child: Text(
          'MY SHOPPING LIST',
          style: TextStyle(color: light),
        ),
      ),
    );
  }
}