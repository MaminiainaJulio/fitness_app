import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/stopwatch_provider.dart';
import '../providers/exercise_provider.dart';
import '../widgets/motivational_toast.dart';
import '../../data/models/exercise_record.dart';

class StopwatchScreen extends StatefulWidget {
  const StopwatchScreen({super.key});

  @override
  State<StopwatchScreen> createState() => _StopwatchScreenState();
}

class _StopwatchScreenState extends State<StopwatchScreen> with TickerProviderStateMixin {
  late AnimationController _pulseController;
  final TextEditingController _exerciseNameController = TextEditingController();
  
  // Messages de motivation pendant l'exercice
  final List<String> _workoutMotivations = [
    "💪 Continue, tu es formidable !",
    "🔥 Tu brûles des calories !",
    "⭐️ Chaque seconde compte !",
    "🎯 Reste concentré !",
    "🌈 Tu es plus fort que ta fatigue !",
    "🚀 Vers de nouveaux records !",
    "💚 Ton corps te remercie !",
    "🏆 La persévérance paie toujours !",
    "✨ Tu inspires les autres !",
    "🎉 Encore un effort !",
  ];
  
  String _currentMotivation = "💪 Prêt à commencer ?";
  
  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    
    // Changer la motivation toutes les 10 secondes pendant l'exercice
    Future.delayed(Duration.zero, _startMotivationRotation);
  }
  
  void _startMotivationRotation() {
    Future.delayed(const Duration(seconds: 10), () {
      if (mounted && context.read<StopwatchProvider>().isRunning) {
        setState(() {
          _currentMotivation = _workoutMotivations[
            DateTime.now().second % _workoutMotivations.length
          ];
        });
        _startMotivationRotation();
      }
    });
  }
  
  void _showMotivationMessage(String message) {
    MotivationalToast.show(context, message);
  }
  
  Future<void> _saveWorkout() async {
    if (_exerciseNameController.text.isEmpty) {
      _showMotivationMessage("📝 Donne un nom à ton exercice !");
      return;
    }
    
    final duration = context.read<StopwatchProvider>().duration;
    if (duration.inSeconds < 10) {
      _showMotivationMessage("⏱️ Fais au moins 10 secondes d'exercice !");
      return;
    }
    
    // Calculer les calories (approximation)
    final calories = (duration.inMinutes * 8).round();
    
    final exercise = ExerciseRecord(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: _exerciseNameController.text,
      durationMinutes: duration.inMinutes,
      caloriesBurned: calories,
      date: DateTime.now(),
      notes: "Session chronométrée",
    );
    
    final success = await context.read<ExerciseProvider>().addExercise(exercise);
    
    if (mounted && success) {
      _showCompletionDialog(duration, calories);
      context.read<StopwatchProvider>().reset();
      _exerciseNameController.clear();
    }
  }
  
  void _showCompletionDialog(Duration duration, int calories) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text('Séance enregistrée'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Exercice : ${_exerciseNameController.text}'),
            const SizedBox(height: 8),
            Text('Durée : ${duration.inMinutes} min ${duration.inSeconds.remainder(60)} s'),
            const SizedBox(height: 8),
            Text('Calories estimées : $calories'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('⏱️ Chronomètre sportif'),
        centerTitle: true,
        elevation: 0,
      ),
      body: Consumer<StopwatchProvider>(
        builder: (context, provider, child) {
          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  // Message de motivation
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 500),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.orange.shade400,
                          Colors.pink.shade400,
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.psychology, color: Colors.white),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            _currentMotivation,
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  
                  const SizedBox(height: 30),
                  
                  // Cadran du chronomètre
                  AnimatedBuilder(
                    animation: _pulseController,
                    builder: (context, child) {
                      final scale = provider.isRunning 
                          ? 1 + _pulseController.value * 0.05 
                          : 1.0;
                      
                      return Transform.scale(
                        scale: scale,
                        child: Container(
                          width: 250,
                          height: 250,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: LinearGradient(
                              colors: provider.isRunning
                                  ? [Colors.green.shade400, Colors.green.shade700]
                                  : [Colors.blue.shade400, Colors.blue.shade700],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: (provider.isRunning ? Colors.green : Colors.blue)
                                    .withValues(alpha: 0.5),
                                blurRadius: 20,
                                spreadRadius: 5,
                              ),
                            ],
                          ),
                          child: Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  provider.formattedTime,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 48,
                                    fontWeight: FontWeight.bold,
                                    fontFamily: 'monospace',
                                  ),
                                ),
                                const SizedBox(height: 8),
                                if (provider.isRunning)
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 4,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.white.withValues(alpha: 0.3),
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: const Text(
                                      'EN COURS 🔴',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                  
                  const SizedBox(height: 30),
                  
                  // Boutons de contrôle
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Bouton Démarrer/Reprendre
                      if (!provider.isRunning && provider.duration.inSeconds == 0)
                        _buildControlButton(
                          icon: Icons.play_arrow,
                          label: 'Démarrer',
                          color: Colors.green,
                          onPressed: () {
                            provider.start();
                            _pulseController.repeat();
                            _startMotivationRotation();
                            _showMotivationMessage("🎯 C'est parti ! Donne tout !");
                          },
                        ),
                      
                      if (!provider.isRunning && provider.duration.inSeconds > 0)
                        _buildControlButton(
                          icon: Icons.play_arrow,
                          label: 'Reprendre',
                          color: Colors.green,
                          onPressed: () {
                            provider.start();
                            _pulseController.repeat();
                            _showMotivationMessage("🔥 Continue comme ça !");
                          },
                        ),
                      
                      if (provider.isRunning)
                        _buildControlButton(
                          icon: Icons.pause,
                          label: 'Pause',
                          color: Colors.orange,
                          onPressed: () {
                            provider.pause();
                            _pulseController.stop();
                            _showMotivationMessage("💪 Bon travail ! Prends une pause méritée.");
                          },
                        ),
                      
                      const SizedBox(width: 16),
                      
                      if (provider.duration.inSeconds > 0)
                        _buildControlButton(
                          icon: Icons.stop,
                          label: 'Stop',
                          color: Colors.red,
                          onPressed: () {
                            provider.reset();
                            _pulseController.stop();
                            _currentMotivation = "💪 Prêt à recommencer ?";
                            _showMotivationMessage("🔄 Chronomètre réinitialisé");
                          },
                        ),
                    ],
                  ),
                  
                  const SizedBox(height: 20),
                  
                  // Bouton Tour
                  if (provider.isRunning)
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: ElevatedButton.icon(
                        onPressed: () {
                          provider.addLap();
                          _showMotivationMessage("⏱️ Tour enregistré !");
                        },
                        icon: const Icon(Icons.flag),
                        label: const Text('Enregistrer un tour'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.purple,
                          minimumSize: const Size(double.infinity, 45),
                        ),
                      ),
                    ),
                  
                  // Liste des tours
                  if (provider.laps.isNotEmpty) ...[
                    const SizedBox(height: 20),
                    Card(
                      child: ExpansionTile(
                        title: const Text('📋 Tours enregistrés'),
                        subtitle: Text('${provider.laps.length} tours'),
                        children: [
                          ListView.builder(
                            shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                            itemCount: provider.laps.length,
                            itemBuilder: (context, index) {
                              final lap = provider.laps[index];
                              String twoDigits(int n) => n.toString().padLeft(2, '0');
                              final minutes = twoDigits(lap.inMinutes.remainder(60));
                              final seconds = twoDigits(lap.inSeconds.remainder(60));
                              
                              return ListTile(
                                leading: CircleAvatar(
                                  child: Text('${index + 1}'),
                                ),
                                title: Text('Tour $minutes:$seconds'),
                                trailing: IconButton(
                                  icon: const Icon(Icons.delete, size: 20),
                                  onPressed: () {
                                    provider.resetLaps();
                                  },
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                  
                  const SizedBox(height: 20),
                  
                  // Champ pour le nom de l'exercice
                  Card(
                    elevation: 2,
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            '📝 Enregistrer cette séance',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 12),
                          TextField(
                            controller: _exerciseNameController,
                            decoration: InputDecoration(
                              hintText: 'Ex: Course, Musculation, Yoga...',
                              prefixIcon: const Icon(Icons.fitness_center),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          ),
                          const SizedBox(height: 12),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton.icon(
                              onPressed: provider.duration.inSeconds > 0 
                                  ? _saveWorkout 
                                  : null,
                              icon: const Icon(Icons.save),
                              label: const Text('Sauvegarder cette séance'),
                              style: ElevatedButton.styleFrom(
                                padding: const EdgeInsets.symmetric(vertical: 12),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  
                  const SizedBox(height: 20),
                  
                  // Statistiques de motivation
                  _buildMotivationStats(context),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
  
  Widget _buildControlButton({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onPressed,
  }) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, size: 28),
      label: Text(label, style: const TextStyle(fontSize: 16)),
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
        ),
      ),
    );
  }
  
  Widget _buildMotivationStats(BuildContext context) {
    final exerciseProvider = context.watch<ExerciseProvider>();
    final totalMinutes = exerciseProvider.totalDuration;
    final totalExercises = exerciseProvider.totalExercises;
    
    String motivationMessage;
    if (totalMinutes == 0) {
      motivationMessage = "🎯 Commence ton premier chrono aujourd'hui !";
    } else if (totalMinutes < 60) {
      motivationMessage = "🌟 Tu as fait $totalMinutes minutes de sport ! Continue !";
    } else if (totalMinutes < 300) {
      motivationMessage = "💪 Impressionnant ! $totalMinutes minutes au total !";
    } else {
      motivationMessage = "🏆 LÉGENDAIRE ! $totalMinutes minutes de sport ! 🔥";
    }
    
    return Card(
      color: Colors.amber.shade50,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
              const Row(
                children: [
                  Icon(Icons.insights, color: Colors.amber),
                  SizedBox(width: 8),
                  Text(
                  'Tes statistiques',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildStatItem(
                  '🏋️',
                  '$totalExercises',
                  'séances',
                ),
                _buildStatItem(
                  '⏱️',
                  '$totalMinutes',
                  'minutes',
                ),
                _buildStatItem(
                  '🔥',
                  '${totalMinutes * 8}',
                  'calories',
                ),
              ],
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                motivationMessage,
                textAlign: TextAlign.center,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildStatItem(String emoji, String value, String label) {
    return Column(
      children: [
        Text(emoji, style: const TextStyle(fontSize: 24)),
        Text(
          value,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        Text(label, style: const TextStyle(fontSize: 10)),
      ],
    );
  }
}