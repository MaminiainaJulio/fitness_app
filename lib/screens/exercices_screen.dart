// Écran d'exercices avec chronomètre et intégration au provider
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../data/models/exercise_record.dart';
import '../presentation/providers/exercise_provider.dart';
import '../presentation/providers/user_profile_provider.dart';

class ExercicesScreen extends StatefulWidget {
  const ExercicesScreen({super.key});

  @override
  State<ExercicesScreen> createState() => _ExercicesScreenState();
}

class _ExercicesScreenState extends State<ExercicesScreen> {
  @override
  Widget build(BuildContext context) {
    final exerciseProv = context.watch<ExerciseProvider>();
    final profile = context.watch<UserProfileProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Exercices')),
      body: Column(children: [
        Card(child: Padding(padding: const EdgeInsets.all(8), child: Text('Total: ${exerciseProv.totalExercises} exercices - ${exerciseProv.totalDuration} minutes'))),
        Expanded(child: ListView.builder(
          itemCount: exerciseProv.exercises.length,
          itemBuilder: (context, index) {
            final exo = exerciseProv.exercises[index];
            return ListTile(
              leading: const Icon(Icons.fitness_center),
              title: Text(exo.name),
              subtitle: Text('${exo.durationMinutes} min - ${exo.date.toIso8601String().split('T')[0]}'),
              trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                IconButton(
                  icon: const Icon(Icons.play_arrow, color: Colors.green),
                  onPressed: () => _openTimerDialog(context, exo.name, profile.weight),
                ),
                IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: () async {
                    await exerciseProv.deleteExercise(exo.id);
                  },
                ),
              ]),
            );
          },
        )),
      ]),
      floatingActionButton: FloatingActionButton.extended(
        icon: const Icon(Icons.add),
        label: const Text('Ajouter'),
        onPressed: () => _openAddDialog(context, profile.weight),
      ),
    );
  }

  void _openAddDialog(BuildContext context, double weight) {
    final TextEditingController nameCtrl = TextEditingController();
    final TextEditingController durationCtrl = TextEditingController();
    DateTime date = DateTime.now();

    showDialog(context: context, builder: (context) => AlertDialog(
      title: const Text('Nouvel exercice'),
      content: Column(mainAxisSize: MainAxisSize.min, children: [
        TextField(controller: nameCtrl, decoration: const InputDecoration(labelText: 'Nom exercice')),
        TextField(controller: durationCtrl, decoration: const InputDecoration(labelText: 'Durée (minutes)'), keyboardType: TextInputType.number),
        ListTile(title: Text('Date: ${date.toString().split(' ')[0]}'), trailing: IconButton(icon: const Icon(Icons.calendar_today), onPressed: () {
          final dialogContext = context;
          showDatePicker(context: dialogContext, initialDate: date, firstDate: DateTime(2000), lastDate: DateTime.now()).then((newDate) {
            if (newDate != null && mounted) setState(() => date = newDate);
          });
        })),

      ]),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('Annuler')),
        TextButton(onPressed: () async {
          if (nameCtrl.text.isNotEmpty && durationCtrl.text.isNotEmpty) {
            final provider = context.read<ExerciseProvider>();
            final minutes = int.tryParse(durationCtrl.text) ?? 0;
            final calories = ExerciseRecord.calculateCalories(minutes, weight);
            final record = ExerciseRecord(
              id: DateTime.now().millisecondsSinceEpoch.toString(),
              name: nameCtrl.text,
              durationMinutes: minutes,
              caloriesBurned: calories,
              date: date,
            );
            final navigator = Navigator.of(context);
            await provider.addExercise(record);
            navigator.pop();
          }
        }, child: const Text('Ajouter')),
      ],
    ));
  }

  void _openTimerDialog(BuildContext context, String name, double weight) {
    showDialog(context: context, builder: (context) => _TimerDialog(name: name, weight: weight));
  }
}

class _TimerDialog extends StatefulWidget {
  final String name;
  final double weight;

  const _TimerDialog({required this.name, required this.weight});

  @override
  State<_TimerDialog> createState() => _TimerDialogState();
}

class _TimerDialogState extends State<_TimerDialog> {
  final Stopwatch _stopwatch = Stopwatch();

  @override
  void dispose() {
    _stopwatch.stop();
    super.dispose();
  }

  String _format(Duration d) {
    final minutes = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  @override
  Widget build(BuildContext context) {
    return StatefulBuilder(builder: (context, setState) {
      return AlertDialog(
        title: Text('Chronomètre — ${widget.name}'),
        content: Column(mainAxisSize: MainAxisSize.min, children: [
          Text(_format(_stopwatch.elapsed), style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            ElevatedButton(
              onPressed: () {
                setState(() {
                  if (_stopwatch.isRunning) {
                    _stopwatch.stop();
                  } else {
                    _stopwatch.start();
                    // Update UI every 200ms
                    Future.doWhile(() async {
                      if (!mounted) return false;
                      if (_stopwatch.isRunning) {
                        setState(() {});
                        await Future.delayed(const Duration(milliseconds: 200));
                        return true;
                      }
                      return false;
                    });
                  }
                });
              },
              child: Text(_stopwatch.isRunning ? 'Pause' : 'Démarrer'),
            ),
            const SizedBox(width: 12),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  _stopwatch.reset();
                });
              },
              child: const Text('Réinitialiser'),
            ),
          ]),
        ]),
        actions: [
          TextButton(onPressed: () { _stopwatch.stop(); Navigator.pop(context); }, child: const Text('Annuler')),
          TextButton(onPressed: () async {
            _stopwatch.stop();
            final minutes = (_stopwatch.elapsed.inSeconds / 60).round();
            final calories = ExerciseRecord.calculateCalories(minutes, widget.weight);
            final record = ExerciseRecord(
              id: DateTime.now().millisecondsSinceEpoch.toString(),
              name: widget.name,
              durationMinutes: minutes,
              caloriesBurned: calories,
              date: DateTime.now(),
            );
            final navigator = Navigator.of(context);
            await context.read<ExerciseProvider>().addExercise(record);
            navigator.pop();
          }, child: const Text('Arrêter et enregistrer')),
        ],
      );
    });
  }
}