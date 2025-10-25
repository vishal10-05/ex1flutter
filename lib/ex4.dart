import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const MathFormulaApp());
}

class MathFormulaApp extends StatelessWidget {
  const MathFormulaApp({super.key});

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

// 1️⃣ Widget Class
class FormulaHomePage extends StatefulWidget {
  const FormulaHomePage({super.key});

  @override
  State<FormulaHomePage> createState() => _FormulaHomePageState();
}

// 2️⃣ State Class
class _FormulaHomePageState extends State<FormulaHomePage> {
  final _formKey = GlobalKey<FormState>();

  // Controllers for user input
  final _num1Controller = TextEditingController();
  final _num2Controller = TextEditingController();

  String _result = "";
  String _selectedFormula = "Area of Circle";

  // Formula list
  final List<String> _formulaOptions = [
    "Area of Circle",
    "Perimeter of Circle",
    "Area of Rectangle",
    "Perimeter of Rectangle",
    "Pythagoras Theorem",
  ];

  void _calculate() {
    if (_formKey.currentState!.validate()) {
      double num1 = double.parse(_num1Controller.text);
      double num2 = _num2Controller.text.isNotEmpty
          ? double.parse(_num2Controller.text)
          : 0;

      double answer = 0;
      String formulaText = "";

      switch (_selectedFormula) {
        case "Area of Circle":
          answer = pi * num1 * num1;
          formulaText = "A = πr²";
          break;
        case "Perimeter of Circle":
          answer = 2 * pi * num1;
          formulaText = "P = 2πr";
          break;
        case "Area of Rectangle":
          answer = num1 * num2;
          formulaText = "A = l × w";
          break;
        case "Perimeter of Rectangle":
          answer = 2 * (num1 + num2);
          formulaText = "P = 2(l + w)";
          break;
        case "Pythagoras Theorem":
          answer = sqrt(num1 * num1 + num2 * num2);
          formulaText = "c = √(a² + b²)";
          break;
      }

      setState(() {
        _result =
            "$_selectedFormula\n$formulaText\nResult = ${answer.toStringAsFixed(2)}";
      });
    }
  }

  @override
  void dispose() {
    _num1Controller.dispose();
    _num2Controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Math Formula Reference"),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: FormulaPageUI(
        formKey: _formKey,
        num1Controller: _num1Controller,
        num2Controller: _num2Controller,
        selectedFormula: _selectedFormula,
        onFormulaChanged: (value) {
          setState(() {
            _selectedFormula = value ?? "Area of Circle";
            _result = ""; // reset result when formula changes
          });
        },
        onCalculate: _calculate,
        result: _result,
      ),
    );
  }
}

// 3️⃣ UI Widget
class FormulaPageUI extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController num1Controller;
  final TextEditingController num2Controller;
  final String selectedFormula;
  final Function(String?) onFormulaChanged;
  final Function() onCalculate;
  final String result;

  const FormulaPageUI({
    super.key,
    required this.formKey,
    required this.num1Controller,
    required this.num2Controller,
    required this.selectedFormula,
    required this.onFormulaChanged,
    required this.onCalculate,
    required this.result,
  });

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Dropdown
            DropdownButtonFormField<String>(
              value: selectedFormula,
              items: [
                "Area of Circle",
                "Perimeter of Circle",
                "Area of Rectangle",
                "Perimeter of Rectangle",
                "Pythagoras Theorem",
              ]
                  .map((f) => DropdownMenuItem(value: f, child: Text(f)))
                  .toList(),
              onChanged: onFormulaChanged,
              decoration: const InputDecoration(
                labelText: "Select Formula",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),

            // First input
            TextFormField(
              controller: num1Controller,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: (selectedFormula == "Area of Circle" ||
                        selectedFormula == "Perimeter of Circle")
                    ? 'Enter radius'
                    : 'Enter first number',
                border: const OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'This field cannot be empty';
                }
                if (double.tryParse(value) == null) {
                  return 'Enter a valid number';
                }
                return null;
              },
            ),
            const SizedBox(height: 20),

            // Second input (only for some formulas)
            if (selectedFormula != "Area of Circle" &&
                selectedFormula != "Perimeter of Circle")
              TextFormField(
                controller: num2Controller,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Enter second number',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (selectedFormula != "Area of Circle" &&
                      selectedFormula != "Perimeter of Circle") {
                    if (value == null || value.isEmpty) {
                      return 'This field cannot be empty';
                    }
                    if (double.tryParse(value) == null) {
                      return 'Enter a valid number';
                    }
                  }
                  return null;
                },
              ),
            const SizedBox(height: 20),

            // Button
            Center(
              child: ElevatedButton(
                onPressed: onCalculate,
                child: const Text("Calculate"),
              ),
            ),
            const SizedBox(height: 20),

            // Result
            Text(
              result,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
