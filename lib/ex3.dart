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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Math Formula Reference"),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: ListView.builder(
        itemCount: formulas.length,
        itemBuilder: (context, index) {
          final formula = formulas[index];
          return Column(
            children: [
              GestureDetector(
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Tapped on ${formula["title"]}")),
                  );
                },
                onLongPress: () {
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: Text("Selected Formula"),
                      content: Text("You long-pressed on ${formula["title"]}"),
                      actions: [
                        TextButton(
                          child: const Text("OK"),
                          onPressed: () => Navigator.pop(context),
                        ),
                      ],
                    ),
                  );
                },
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundImage: NetworkImage(formula["imageUrl"]!),
                  ),
                  title: Text(
                    formula["title"]!,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(formula["formula"]!),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                ),
              ),
              const Divider(),
            ],
          );
        },
      ),
    );
  }
}
