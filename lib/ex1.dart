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

class FormulaHomePage extends StatelessWidget {
  const FormulaHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Math Formula Reference"),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: ListView(
        padding: const EdgeInsets.all(12.0),
        children: [
          formulaCard(
            context,
            title: "Area of Circle",
            formula: "A = πr²",
            imageUrl:
                "https://cdn1.byjus.com/wp-content/uploads/2020/10/Circles-in-Maths-08.png",
          ),
          formulaCard(
            context,
            title: "Pythagoras Theorem",
            formula: "a² + b² = c²",
            imageUrl:
                "https://cdn1.byjus.com/wp-content/uploads/2019/12/Pythagorean-Theorem-Formula-1.png",
          ),
          formulaCard(
            context,
            title: "Area of Triangle",
            formula: "A = ½ × b × h",
            imageUrl:
                "https://cdn1.byjus.com/wp-content/uploads/2020/02/Area-of-Triangle-1.png",
          ),
        ],
      ),
    );
  }

  Widget formulaCard(BuildContext context,
      {required String title,
      required String formula,
      required String imageUrl}) {
    return Card(
      color: Colors.deepPurple.shade50,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            Text(title,
                style:
                    const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Image.network(imageUrl, height: 120, fit: BoxFit.cover),
            const SizedBox(height: 8),
            Text(formula,
                style: const TextStyle(fontSize: 20, color: Colors.deepPurple)),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: () {
                // TODO: Implement view more functionality
              },
              child: const Text("View More"),
            )
          ],
        ),
      ),
    );
  }
}
