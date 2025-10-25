import 'package:flutter/material.dart';

void main() {
  runApp(const MathWidgetsApp());
}

class MathWidgetsApp extends StatelessWidget {
  const MathWidgetsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Math Formula Reference',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const FormulaHomePage(),
    );
  }
}

class FormulaHomePage extends StatefulWidget {
  const FormulaHomePage({super.key});

  @override
  State<FormulaHomePage> createState() => _FormulaHomePageState();
}

class _FormulaHomePageState extends State<FormulaHomePage> {
  final List<Map<String, String>> formulas = [
    {
      "title": "Area of Circle",
      "formula": "A = πr²",
      "imageUrl":
          "https://cdn1.byjus.com/wp-content/uploads/2020/10/Circles-in-Maths-08.png"
    },
    {
      "title": "Pythagoras Theorem",
      "formula": "a² + b² = c²",
      "imageUrl":
          "https://cdn1.byjus.com/wp-content/uploads/2019/12/Pythagorean-Theorem-Formula-1.png"
    },
    {
      "title": "Area of Triangle",
      "formula": "A = ½ × b × h",
      "imageUrl":
          "https://cdn1.byjus.com/wp-content/uploads/2020/02/Area-of-Triangle-1.png"
    },
  ];

  Map<String, String>? selectedFormula;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Math Formula Reference"),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            DropdownButtonFormField<Map<String, String>>(
              decoration: InputDecoration(
                labelText: "Select Formula",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                filled: true,
                fillColor: Colors.deepPurple.shade50,
              ),
              items: formulas.map((formula) {
                return DropdownMenuItem<Map<String, String>>(
                  value: formula,
                  child: Text(formula["title"]!),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  selectedFormula = value;
                });
              },
            ),
            const SizedBox(height: 20),
            if (selectedFormula != null) ...[
              Center(
                child: Text(
                  selectedFormula!["title"]!,
                  style: const TextStyle(
                      fontSize: 22, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 12),
              Center(
                child: Image.network(
                  selectedFormula!["imageUrl"]!,
                  height: 150,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 12),
              Center(
                child: Text(
                  selectedFormula!["formula"]!,
                  style: const TextStyle(
                      fontSize: 20, color: Colors.deepPurple),
                ),
              ),
            ]
          ],
        ),
      ),
    );
  }
}



