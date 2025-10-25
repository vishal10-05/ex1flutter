import 'package:flutter/material.dart';

void main() {
  runApp(const ProductComparisonApp());
}

class Product {
  final String name;
  final double price;
  final double rating;

  Product({required this.name, required this.price, required this.rating});
}

class ProductComparisonApp extends StatelessWidget {
  const ProductComparisonApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Product Comparison',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
      ),
      home: const ComparisonHomePage(),
    );
  }
}

class ComparisonHomePage extends StatefulWidget {
  const ComparisonHomePage({super.key});

  @override
  State<ComparisonHomePage> createState() => _ComparisonHomePageState();
}

class _ComparisonHomePageState extends State<ComparisonHomePage> {
  final _formKey = GlobalKey<FormState>();

  final List<Product> _products = [
    Product(name: "iPhone 14", price: 999.99, rating: 4.6),
    Product(name: "Samsung S23", price: 849.99, rating: 4.4),
    Product(name: "Pixel 7", price: 699.99, rating: 4.2),
    Product(name: "OnePlus 11", price: 749.99, rating: 4.3),
  ];

  Product? _selectedProductA;
  Product? _selectedProductB;

  String _comparisonResult = "";

  void _compareProducts() {
    if (_selectedProductA == null || _selectedProductB == null) {
      setState(() {
        _comparisonResult = "Please select both products.";
      });
      return;
    }

    String cheaper = _selectedProductA!.price < _selectedProductB!.price
        ? _selectedProductA!.name
        : _selectedProductB!.name;

    String betterRated = _selectedProductA!.rating > _selectedProductB!.rating
        ? _selectedProductA!.name
        : _selectedProductB!.name;

    setState(() {
      _comparisonResult = '''
Comparison Result:

Cheaper Product: $cheaper
Better Rated Product: $betterRated
      ''';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Product Comparison (Dropdown)"),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              const Text(
                "Select Product A",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              DropdownButtonFormField<Product>(
                value: _selectedProductA,
                items: _products
                    .map((product) => DropdownMenuItem<Product>(
                          value: product,
                          child: Text(product.name),
                        ))
                    .toList(),
                onChanged: (product) {
                  setState(() {
                    _selectedProductA = product;
                    _comparisonResult = "";
                  });
                },
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                ),
                validator: (value) =>
                    value == null ? "Please select a product." : null,
              ),
              const SizedBox(height: 20),
              const Text(
                "Select Product B",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              DropdownButtonFormField<Product>(
                value: _selectedProductB,
                items: _products
                    .map((product) => DropdownMenuItem<Product>(
                          value: product,
                          child: Text(product.name),
                        ))
                    .toList(),
                onChanged: (product) {
                  setState(() {
                    _selectedProductB = product;
                    _comparisonResult = "";
                  });
                },
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                ),
                validator: (value) =>
                    value == null ? "Please select a product." : null,
              ),
              const SizedBox(height: 30),
              Center(
                child: ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      _compareProducts();
                    }
                  },
                  child: const Text("Compare"),
                ),
              ),
              const SizedBox(height: 30),
              if (_selectedProductA != null && _selectedProductB != null)
                _buildProductDetails(),

              if (_comparisonResult.isNotEmpty)
                Text(
                  _comparisonResult,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.teal,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProductDetails() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Product Details:",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        _buildRow(_selectedProductA!, _selectedProductB!),
        const Divider(),
      ],
    );
  }

  Widget _buildRow(Product a, Product b) {
    return Table(
      border: TableBorder.all(color: Colors.grey),
      children: [
        TableRow(
          children: [
            _buildCell("Name"),
            _buildCell(a.name),
            _buildCell(b.name),
          ],
        ),
        TableRow(
          children: [
            _buildCell("Price"),
            _buildCell("\$${a.price.toStringAsFixed(2)}"),
            _buildCell("\$${b.price.toStringAsFixed(2)}"),
          ],
        ),
        TableRow(
          children: [
            _buildCell("Rating"),
            _buildCell("${a.rating}/5"),
            _buildCell("${b.rating}/5"),
          ],
        ),
      ],
    );
  }

  Widget _buildCell(String text) {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: Text(
        text,
        style: const TextStyle(fontSize: 14),
      ),
    );
  }
}
