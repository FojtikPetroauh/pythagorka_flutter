import 'package:flutter/material.dart';
import 'dart:math'; 

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Výpočet trojúhelníku',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const TriangleCalculator(),
    );
  }
}

class TriangleCalculator extends StatefulWidget {
  const TriangleCalculator({super.key});

  @override
  State<TriangleCalculator> createState() => _TriangleCalculatorState();
}

class _TriangleCalculatorState extends State<TriangleCalculator> {
    final TextEditingController _sideAController = TextEditingController();
    final TextEditingController _sideBController = TextEditingController();

  bool _isSideBHypotenuse = false;

    String _result = "";

    void _calculate() {
        String textA = _sideAController.text.replaceAll(',', '.');
        String textB = _sideBController.text.replaceAll(',', '.');

    double? a = double.tryParse(textA);
    double? b = double.tryParse(textB);

        if (a == null || b == null || a <= 0 || b <= 0) {
      setState(() {
        _result = "Chyba: Zadejte platná kladná čísla.";
      });
      return;
    }

    double calculatedSide = 0.0;
    String message = "";

        if (_isSideBHypotenuse) {
            if (b <= a) {
        setState(() {
          _result = "Chyba: Přepona (B) musí být delší než odvěsna (A)!";
        });
        return;
      }
      
      calculatedSide = sqrt(pow(b, 2) - pow(a, 2));
      message = "Délka druhé odvěsny: ";
    } else {
      
      calculatedSide = sqrt(pow(a, 2) + pow(b, 2));
      message = "Délka přepony: ";
    }

    
    setState(() {
      _result = "$message${calculatedSide.toStringAsFixed(2)}";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Pythagorova věta"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            
            TextField(
              controller: _sideAController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: "Strana A (vždy odvěsna)",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),

            
            TextField(
              controller: _sideBController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: "Strana B",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),

            
            CheckboxListTile(
              title: const Text("Strana B je přepona"),
              subtitle: const Text("Nezaškrtnuto = B je odvěsna"),
              value: _isSideBHypotenuse,
              onChanged: (bool? newValue) {
                setState(() {
                  _isSideBHypotenuse = newValue ?? false;
                  
                  _result = ""; 
                });
              },
            ),
            const SizedBox(height: 20),

            
            ElevatedButton(
              onPressed: _calculate,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
              ),
              child: const Text("Vypočítat"),
            ),
            const SizedBox(height: 30),

            
            Text(
              _result,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}