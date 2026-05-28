// Ajouter un calendrier et historique
import 'package:flutter/material.dart';
import 'package:intl/intl.dart' as intl;
import '../services/storage_service.dart';

class HydratationScreen extends StatefulWidget {
  const HydratationScreen({super.key});

  @override
  State<HydratationScreen> createState() => _HydratationScreenState();
}

class _HydratationScreenState extends State<HydratationScreen> {
  int _verresBusc = 0;
  final int _objectif = 6;
  DateTime _dateSelectionnee = DateTime.now();
  final StorageService _storage = StorageService();

  @override
  void initState() {
    super.initState();
    _chargerDonnees();
  }

  Future<void> _chargerDonnees() async {
    int verres = await _storage.loadHydratation(_dateSelectionnee);
    setState(() => _verresBusc = verres);
  }

  Future<void> _ajouterVerre() async {
    if (_verresBusc < _objectif) {
      setState(() => _verresBusc++);
      await _storage.saveHydratation(_verresBusc, _dateSelectionnee);
    }
  }

  Future<void> _changerDate(DateTime nouvelleDate) async {
    setState(() => _dateSelectionnee = nouvelleDate);
    await _chargerDonnees();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Hydratation')),
      body: Column(children: [
        Card(child: ListTile(
          title: Text(intl.DateFormat('EEEE d MMMM yyyy').format(_dateSelectionnee)),
          trailing: IconButton(icon: const Icon(Icons.calendar_today), onPressed: () async {
            DateTime? newDate = await showDatePicker(context: context, initialDate: _dateSelectionnee, firstDate: DateTime(2023), lastDate: DateTime.now());
            if (newDate != null) await _changerDate(newDate);
          }),
        )),
        Expanded(child: Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Text('Verres bus: $_verresBusc / $_objectif', style: const TextStyle(fontSize: 28)),
          const SizedBox(height: 20),
          LinearProgressIndicator(value: _verresBusc / _objectif, minHeight: 12),
          const SizedBox(height: 20),
          Wrap(spacing: 10, children: List.generate(_objectif, (index) => Container(
            width: 40, height: 40, margin: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: index < _verresBusc ? Colors.blue : Colors.grey[300],
              borderRadius: BorderRadius.circular(20),
            ),
            child: Center(child: Text('${index + 1}', style: TextStyle(color: index < _verresBusc ? Colors.white : Colors.black))),
          ))),
          const SizedBox(height: 30),
          ElevatedButton.icon(onPressed: _ajouterVerre, icon: const Icon(Icons.local_drink), label: const Text('Boire un verre')),
        ]))),
      ]),
    );
  }
}