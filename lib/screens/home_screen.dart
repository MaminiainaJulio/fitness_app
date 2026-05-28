import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../presentation/widgets/theme_switcher.dart';
import '../presentation/widgets/adaptive_card.dart';
import '../presentation/widgets/floating_motivation.dart';
import '../presentation/providers/goal_provider.dart';
import '../presentation/providers/user_profile_provider.dart';
import '../presentation/providers/challenge_provider.dart';
import '../presentation/providers/app_settings_provider.dart';
import '../presentation/providers/water_provider.dart';
import '../presentation/providers/exercise_provider.dart';
import '../presentation/screens/settings_screen.dart';
import '../presentation/screens/profile_screen.dart';
import '../presentation/screens/motivation_center_screen.dart';
import '../services/export_service.dart';
import '../services/voice_service.dart';
import 'imc_screen.dart';
import 'hydratation_screen.dart';
import 'exercices_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    const DashboardScreen(),
    const ImcScreen(),
    const HydratationScreen(),
    const ExercicesScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.dashboard_outlined),
            selectedIcon: Icon(Icons.dashboard),
            label: 'Dashboard',
          ),
          NavigationDestination(
            icon: Icon(Icons.monitor_weight_outlined),
            selectedIcon: Icon(Icons.monitor_weight),
            label: 'IMC',
          ),
          NavigationDestination(
            icon: Icon(Icons.water_drop_outlined),
            selectedIcon: Icon(Icons.water_drop),
            label: 'Eau',
          ),
          NavigationDestination(
            icon: Icon(Icons.fitness_center_outlined),
            selectedIcon: Icon(Icons.fitness_center),
            label: 'Sport',
          ),
        ],
      ),
    );
  }
}

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final goals = context.watch<GoalProvider>();
    final profile = context.watch<UserProfileProvider>();
    final settings = context.watch<AppSettingsProvider>();
    final challenges = context.watch<ChallengeProvider>().challenges;
    final water = context.watch<WaterProvider>();
    final exercise = context.watch<ExerciseProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Health Tracking'),
        centerTitle: true,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.person),
            tooltip: 'Profil',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ProfileScreen()),
              );
            },
          ),
          const ThemeSwitcher(isIconButton: true),
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const SettingsScreen()),
              );
            },
          ),
        ],
      ),
      body: FloatingMotivation(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: isDarkMode
                        ? [Colors.blue.shade900, Colors.purple.shade900]
                        : [Colors.blue.shade400, Colors.purple.shade400],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Bonjour ${profile.name.split(' ').first}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Objectif : ${profile.goal}',
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.9),
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Wrap(
                        spacing: 12,
                        runSpacing: 8,
                        children: [
                          _buildActionChip(
                            context,
                            icon: Icons.insights,
                            label: 'Statistiques',
                            background: Colors.white.withValues(alpha: 0.2),
                            onTap: () {},
                          ),
                          _buildActionChip(
                            context,
                            icon: Icons.emoji_events,
                            label: 'Motivation',
                            background: Colors.white.withValues(alpha: 0.2),
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const MotivationCenterScreen(),
                                ),
                              );
                            },
                          ),
                          _buildActionChip(
                            context,
                            icon: Icons.share,
                            label: 'Partager',
                            background: Colors.white.withValues(alpha: 0.2),
                            onTap: () async {
                              final summary = await ExportService.instance.buildHealthSummary(
                                exercises: exercise.exercises,
                                waterHistory: await water.getWeekHistory(),
                              );
                              await ExportService.instance.shareProfileSummary(
                                summary: summary,
                                subject: 'Mon résumé santé',
                              );
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                'Aujourd\'hui',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: _buildStatCard(
                      'IMC',
                      profile.bmi > 0 ? profile.bmi.toStringAsFixed(1) : '—',
                      profile.bmiCategory,
                      Icons.monitor_weight,
                      Colors.green,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildStatCard(
                      'Eau',
                      '${water.currentGlasses}/${goals.dailyWaterGoal}',
                      water.isGoalReached ? 'Objectif atteint' : 'Objectif',
                      Icons.water_drop,
                      Colors.blue,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildStatCard(
                      'Sport',
                      '${exercise.totalExercises}',
                      '${exercise.totalDuration} min',
                      Icons.fitness_center,
                      Colors.orange,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              const Text(
                'Objectifs personnalisés',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              AdaptiveCard(
                child: Column(
                  children: [
                    _buildGoalRow(
                      'Hydratation',
                      '${water.currentGlasses}/${goals.dailyWaterGoal} verres',
                      water.progress,
                      Icons.water_drop,
                      Colors.blue,
                    ),
                    const SizedBox(height: 12),
                    _buildGoalRow(
                      'Exercice',
                      '${exercise.totalDuration}/${goals.dailyExerciseGoal} min',
                      goals.dailyExerciseGoal > 0 ? (exercise.totalDuration / goals.dailyExerciseGoal).clamp(0, 1) : 0,
                      Icons.fitness_center,
                      Colors.green,
                    ),
                    const SizedBox(height: 12),
                    _buildGoalRow(
                      'Pas',
                      '${goals.dailyStepGoal} pas',
                      0.5,
                      Icons.directions_walk,
                      Colors.orange,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                'Défis & récompenses',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              AdaptiveCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Prochains défis', style: TextStyle(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 12),
                    ...challenges.map((challenge) => Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(challenge.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                                    const SizedBox(height: 4),
                                    Text(challenge.description, style: const TextStyle(fontSize: 12, color: Colors.grey)),
                                    const SizedBox(height: 8),
                                    LinearProgressIndicator(
                                      value: challenge.target > 0 ? challenge.progress / challenge.target : 0,
                                      backgroundColor: Colors.grey.shade200,
                                      color: challenge.isCompleted ? Colors.green : Colors.indigo,
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 12),
                              Icon(
                                challenge.isCompleted ? Icons.check_circle : Icons.flag,
                                color: challenge.isCompleted ? Colors.green : Colors.orange,
                              ),
                            ],
                          ),
                        )),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        icon: const Icon(Icons.volume_up),
        label: const Text('Conseil vocal'),
        onPressed: settings.voiceFeedbackEnabled
            ? () {
                VoiceService.instance.speak(
                  'Bonjour ${profile.name}. Vous avez bu ${water.currentGlasses} verres aujourd\'hui. Votre objectif est de ${goals.dailyWaterGoal} verres et votre objectif d\'activité est de ${goals.dailyExerciseGoal} minutes.',
                );
              }
            : null,
      ),
    );
  }

  Widget _buildActionChip(BuildContext context,
      {required IconData icon, required String label, required Color background, required VoidCallback onTap}) {
    return ActionChip(
      avatar: Icon(icon, color: Colors.white, size: 18),
      label: Text(label, style: const TextStyle(color: Colors.white)),
      backgroundColor: background,
      onPressed: onTap,
    );
  }

  Widget _buildGoalRow(String label, String value, double progress, IconData icon, Color color) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 20, color: color),
            const SizedBox(width: 12),
            Expanded(child: Text('$label • $value')),
          ],
        ),
        const SizedBox(height: 8),
        LinearProgressIndicator(
          value: progress.clamp(0, 1),
          backgroundColor: Colors.grey.shade200,
          color: color,
        ),
      ],
    );
  }

  Widget _buildStatCard(
    String title,
    String value,
    String subtitle,
    IconData icon,
    Color color,
  ) {
    return AdaptiveCard(
      child: Column(
        children: [
          Icon(icon, color: color, size: 30),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          Text(
            title,
            style: TextStyle(color: Colors.grey[600], fontSize: 12),
          ),
          Text(
            subtitle,
            style: TextStyle(color: color, fontSize: 10),
          ),
        ],
      ),
    );
  }
}
