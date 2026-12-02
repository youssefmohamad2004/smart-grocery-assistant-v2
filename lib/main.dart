
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// Colors
const navy = Color(0xFF12203A);
const blue = Color(0xFF286EBE);
const cyan = Color(0xFF4BBED2);
const light = Color(0xFFF5F8FC);

// Main application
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

// Grocery home page
class GroceryHome extends StatefulWidget {
  const GroceryHome({super.key});

  @override
  State<GroceryHome> createState() => _GroceryHomeState();
}

class _GroceryHomeState extends State<GroceryHome> {

  // Controllers
  final nameController = TextEditingController();
  final quantityController = TextEditingController();
  final priceController = TextEditingController();

  // Shopping list
  List<Map<String, dynamic>> items = [];

  // Add item
  void addItem() {
    String name = nameController.text.trim();
    int? quantity = int.tryParse(quantityController.text);
    double? price = double.tryParse(priceController.text);

    if (name.isEmpty ||
        quantity == null ||
        quantity <= 0 ||
        price == null ||
        !price.isFinite ||
        price < 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter valid information'),
        ),
      );
      return;
    }

    setState(() {
      items.add({
        'name': name,
        'quantity': quantity,
        'price': price,
        'done': false,
      });
    });

    nameController.clear();
    quantityController.clear();
    priceController.clear();
  }

  // Delete item
  void deleteItem(int index) {
    setState(() {
      items.removeAt(index);
    });
  }

  // Reset list
  void resetList() {
    setState(() {
      items.clear();
    });
  }

  // Calculate total
  double get total {
    double sum = 0;

    for (var item in items) {
      sum += item['quantity'] * item['price'];
    }

    return sum;
  }

  // Dispose controllers
  @override
  void dispose() {
    nameController.dispose();
    quantityController.dispose();
    priceController.dispose();
    super.dispose();
  }

  // Input design
  Widget inputField(
    String label,
    TextEditingController controller, {
    bool isNumber = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: TextField(
        controller: controller,
        keyboardType: isNumber
            ? const TextInputType.numberWithOptions(decimal: true)
            : TextInputType.text,
        decoration: InputDecoration(
          hintText: label,
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.all(16),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(
              color: Color(0xFFD4DDE7),
            ),
          ),
        ),
      ),
    );
  }

  // Application interface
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

                  // Input fields
                  inputField(
                    'Item name',
                    nameController,
                  ),

                  inputField(
                    'Quantity',
                    quantityController,
                    isNumber: true,
                  ),

                  inputField(
                    'Price',
                    priceController,
                    isNumber: true,
                  ),

                  // Add button
                  SizedBox(
                    width: 250,
                    height: 48,
                    child: ElevatedButton(
                      onPressed: addItem,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: cyan,
                        foregroundColor: navy,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: const Text(
                        'ADD ITEM',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Empty shopping list
                  if (items.isEmpty)
                    const Padding(
                      padding: EdgeInsets.all(25),
                      child: Text(
                        'Your shopping list is empty',
                        style: TextStyle(color: Colors.grey),
                      ),
                    ),

                  // Shopping list
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: items.length,
                    itemBuilder: (context, index) {
                      var item = items[index];

                      return Card(
                        color: Colors.white,
                        elevation: 0,
                        child: ListTile(

                          // Purchased checkbox
                          leading: Checkbox(
                            activeColor: blue,
                            value: item['done'],
                            onChanged: (value) {
                              setState(() {
                                item['done'] = value!;
                              });
                            },
                          ),

                          // Item name
                          title: Text(
                            item['name'],
                            style: TextStyle(
                              color: navy,
                              fontWeight: FontWeight.bold,
                              decoration: item['done']
                                  ? TextDecoration.lineThrough
                                  : null,
                            ),
                          ),

                          // Quantity and price
                          subtitle: Text(
                            '${item['quantity']} x \$${item['price']}',
                          ),

                          // Delete button
                          trailing: IconButton(
                            icon: const Icon(
                              Icons.delete_outline,
                              color: blue,
                            ),
                            onPressed: () => deleteItem(index),
                          ),
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 15),
                  const Divider(),
                  const SizedBox(height: 15),

                  // Total price
                  Text(
                    'Estimated Total: \$${total.toStringAsFixed(2)}',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: navy,
                      fontSize: 21,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  // Reset button
                  OutlinedButton(
                    onPressed: resetList,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: blue,
                      side: const BorderSide(color: blue),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text('RESET LIST'),
                  ),

                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
