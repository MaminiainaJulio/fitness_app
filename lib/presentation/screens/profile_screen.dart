import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/user_profile_provider.dart';
import '../providers/goal_provider.dart';
import '../providers/app_settings_provider.dart';
import '../../services/voice_service.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _nameController = TextEditingController();
  final _ageController = TextEditingController();
  final _weightController = TextEditingController();
  final _heightController = TextEditingController();
  final _goalController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _ageController.dispose();
    _weightController.dispose();
    _heightController.dispose();
    _goalController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profil'),
        centerTitle: true,
      ),
      body: Consumer3<UserProfileProvider, GoalProvider, AppSettingsProvider>(
        builder: (context, profile, goals, settings, child) {
          _nameController.text = profile.name;
          _ageController.text = profile.age.toString();
          _weightController.text = profile.weight.toStringAsFixed(1);
          _heightController.text = profile.height.toStringAsFixed(2);
          _goalController.text = profile.goal;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Card(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Détails utilisateur', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 12),
                        _buildInfoRow('Nom', profile.name, Icons.person),
                        const SizedBox(height: 12),
                        _buildInfoRow('Age', '${profile.age} ans', Icons.cake),
                        const SizedBox(height: 12),
                        _buildInfoRow('Poids', '${profile.weight.toStringAsFixed(1)} kg', Icons.monitor_weight),
                        const SizedBox(height: 12),
                        _buildInfoRow('Taille', '${profile.height.toStringAsFixed(2)} m', Icons.height),
                        const SizedBox(height: 12),
                        _buildInfoRow('Objectif', profile.goal, Icons.flag),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Card(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('IMC & conseils', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 12),
                        Text('IMC actuel : ${profile.bmi.toStringAsFixed(1)}', style: const TextStyle(fontSize: 16)),
                        const SizedBox(height: 8),
                        Text('Catégorie : ${profile.bmiCategory}', style: TextStyle(fontSize: 14, color: Theme.of(context).primaryColor)),
                        const SizedBox(height: 12),
                        const Text('Conseils santé intelligents', style: TextStyle(fontWeight: FontWeight.bold)),
                        const SizedBox(height: 8),
                        Text(_healthAdvice(profile), style: const TextStyle(fontSize: 14, height: 1.5)),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Card(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Objectifs personnalisés', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 12),
                        _buildGoalInfo('Objectif eau', '${goals.dailyWaterGoal} verres', Icons.water_drop, Colors.blue),
                        const SizedBox(height: 8),
                        _buildGoalInfo('Objectif sport', '${goals.dailyExerciseGoal} min', Icons.fitness_center, Colors.green),
                        const SizedBox(height: 8),
                        _buildGoalInfo('Objectif pas', '${goals.dailyStepGoal} pas', Icons.directions_walk, Colors.orange),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                const Text('Modifier le profil', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 12),
                _buildTextField('Nom', _nameController),
                const SizedBox(height: 12),
                _buildTextField('Âge', _ageController, keyboardType: TextInputType.number),
                const SizedBox(height: 12),
                _buildTextField('Poids (kg)', _weightController, keyboardType: TextInputType.number),
                const SizedBox(height: 12),
                _buildTextField('Taille (m)', _heightController, keyboardType: TextInputType.number),
                const SizedBox(height: 12),
                _buildTextField('Objectif personnel', _goalController),
                const SizedBox(height: 20),
                ElevatedButton.icon(
                  icon: const Icon(Icons.save),
                  label: const Text('Enregistrer le profil'),
                  onPressed: () {
                    final name = _nameController.text.trim();
                    final age = int.tryParse(_ageController.text) ?? profile.age;
                    final weight = double.tryParse(_weightController.text) ?? profile.weight;
                    final height = double.tryParse(_heightController.text) ?? profile.height;
                    final goal = _goalController.text.trim().isEmpty ? profile.goal : _goalController.text.trim();

                    profile.updateProfile(name: name, age: age, weight: weight, height: height, goal: goal);
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Profil enregistré')));
                  },
                ),
                const SizedBox(height: 16),
                ElevatedButton.icon(
                  icon: const Icon(Icons.volume_up),
                  label: const Text('Ecouter un conseil vocal'),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.deepPurple),
                  onPressed: settings.voiceFeedbackEnabled
                      ? () => VoiceService.instance.speak('Bonjour ${profile.name}. Votre IMC est de ${profile.bmi.toStringAsFixed(1)}. ${_healthAdvice(profile)}')
                      : null,
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildInfoRow(String label, String value, IconData icon) {
    return Row(
      children: [
        Icon(icon, size: 20, color: Colors.blueAccent),
        const SizedBox(width: 12),
        Expanded(child: Text('$label : $value')),
      ],
    );
  }

  Widget _buildGoalInfo(String label, String value, IconData icon, Color color) {
    return Row(
      children: [
        Icon(icon, size: 20, color: color),
        const SizedBox(width: 12),
        Expanded(child: Text('$label : $value')),
      ],
    );
  }

  Widget _buildTextField(String label, TextEditingController controller, {TextInputType keyboardType = TextInputType.text}) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
      ),
    );
  }

  String _healthAdvice(UserProfileProvider profile) {
    if (profile.bmi < 18.5) {
      return 'Votre IMC est un peu bas. Ajoutez des collations saines et maintenez un programme de renforcement musculaire.';
    }
    if (profile.bmi < 25) {
      return 'Vous êtes dans la zone normale. Continuez à boire de l\'eau, à bouger tous les jours et à bien dormir.';
    }
    if (profile.bmi < 30) {
      return 'Vous êtes en surpoids. Privilégiez un mix d\'exercices cardio et de musculation, et surveillez votre alimentation.';
    }
    return 'Essayez des activités modérées, buvez suffisamment et demandez un avis professionnel si besoin.';
  }
}
