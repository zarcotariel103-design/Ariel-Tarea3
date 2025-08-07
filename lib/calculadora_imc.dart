import 'package:flutter/material.dart';

class CalculadoraIMC extends StatefulWidget {
  @override
  _CalculadoraIMCState createState() => _CalculadoraIMCState();
}

class _CalculadoraIMCState extends State<CalculadoraIMC> {
  final TextEditingController pesoController = TextEditingController();
  final TextEditingController alturaController = TextEditingController();
  double? imc;

  void calcularIMC() {
    final double peso = double.tryParse(pesoController.text) ?? 0;
    final double altura = double.tryParse(alturaController.text) ?? 0;
    if (peso > 0 && altura > 0) {
      setState(() {
        imc = peso / (altura * altura);
      });
    } else {
      setState(() {
        imc = null;
      });
    }
  }

  String interpretarIMC(double imc) {
    if (imc < 18.5) return "Bajo peso";
    if (imc < 24.9) return "Peso normal";
    if (imc < 29.9) return "Sobrepeso";
    return "Obesidad";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Calculadora IMC")),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            TextField(
              controller: pesoController,
              decoration: InputDecoration(labelText: "Peso (kg)"),
              keyboardType: TextInputType.number,
            ),
            TextField(
              controller: alturaController,
              decoration: InputDecoration(labelText: "Altura (m)"),
              keyboardType: TextInputType.number,
            ),
            SizedBox(height: 20),
            ElevatedButton(onPressed: calcularIMC, child: Text("Calcular IMC")),
            SizedBox(height: 20),
            if (imc != null)
              Column(
                children: [
                  Text(
                    "Tu IMC es: ${imc!.toStringAsFixed(2)}",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    "Estado: ${interpretarIMC(imc!)}",
                    style: TextStyle(fontSize: 16),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
