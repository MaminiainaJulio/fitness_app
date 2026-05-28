import 'package:flutter/material.dart';

class ImcScreen extends StatefulWidget {
  const ImcScreen({super.key});

  @override
  State<ImcScreen> createState() => _ImcScreenState();
}

class _ImcScreenState extends State<ImcScreen> {
  final _poidsController = TextEditingController();
  final _tailleController = TextEditingController();
  String _resultat = '';
  double _imc = 0;

  void _calculerIMC() {
    double poids = double.tryParse(_poidsController.text) ?? 0;
    double taille = double.tryParse(_tailleController.text) ?? 0;

    if (poids > 0 && taille > 0) {
      _imc = poids / (taille * taille);
      String interpretation;
      if (_imc < 18.5) {
        interpretation = 'Insuffisance pondérale';
      } else if (_imc < 25) {
        interpretation = 'Poids normal';
      } else if (_imc < 30) {
        interpretation = 'Surpoids';
      } else {
        interpretation = 'Obésité';
      }

      setState(() {
        _resultat = 'IMC: ${_imc.toStringAsFixed(1)} - $interpretation';
      });
    } else {
      setState(() {
        _resultat = 'Veuillez entrer des valeurs valides';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Calcul IMC')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(controller: _poidsController, decoration: const InputDecoration(labelText: 'Poids (kg)'), keyboardType: TextInputType.number),
            TextField(controller: _tailleController, decoration: const InputDecoration(labelText: 'Taille (m)'), keyboardType: TextInputType.number),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: _calculerIMC, child: const Text('Calculer IMC')),
            const SizedBox(height: 20),
            Text(_resultat, style: const TextStyle(fontSize: 18)),
            if (_imc > 0) ... _affichageGraphiqueIMC(),
          ],
        ),
      ),
    );
  }

  List<Widget> _affichageGraphiqueIMC() {
    return [
      const SizedBox(height: 20),
      LinearProgressIndicator(value: _imc.clamp(15, 40) / 40, backgroundColor: Colors.grey[200]),
      const SizedBox(height: 10),
      Text('Position: ${_imc.toStringAsFixed(1)} (normale: 18.5-25)'),
    ];
  }
}