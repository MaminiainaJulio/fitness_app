import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/motivation_provider.dart';
import '../widgets/streak_counter.dart';
import '../widgets/daily_quote_widget.dart';

class MotivationCenterScreen extends StatelessWidget {
  const MotivationCenterScreen({super.key});
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('💪 Centre de motivation'),
        centerTitle: true,
      ),
      body: Consumer<MotivationProvider>(
        builder: (context, provider, child) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                // Citation du jour
                const DailyQuoteWidget(),
                const SizedBox(height: 20),
                
                // Compteur de série
                StreakCounter(
                  currentStreak: provider.currentStreak,
                  bestStreak: provider.bestStreak,
                ),
                const SizedBox(height: 20),
                
                // Conseils personnalisés
                _buildTipsCard(context, provider),
                const SizedBox(height: 20),
                
                // Objectifs rapides
                _buildQuickGoals(context),
                const SizedBox(height: 20),
                
                // Prochain badge
                _buildNextBadgeCard(context, provider),
              ],
            ),
          );
        },
      ),
    );
  }
  
  Widget _buildTipsCard(BuildContext context, MotivationProvider provider) {
    String tip;
    if (provider.currentStreak == 0) {
      tip = '🎯 Commence aujourd\'hui une nouvelle série ! Même 5 minutes comptent.';
    } else if (provider.currentStreak < 7) {
      tip = '🔥 Continue comme ça ! Encore ${7 - provider.currentStreak} jours pour débloquer le badge "Débutant" !';
    } else if (provider.currentStreak < 30) {
      tip = '⭐️ Impressionnant ! Tu es sur la bonne voie pour devenir un "Dévoué" !';
    } else {
      tip = '👑 Tu es une légende ! Continue à inspirer les autres !';
    }
    
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            const Icon(Icons.lightbulb, size: 40, color: Colors.amber),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                tip,
                style: const TextStyle(fontSize: 14, height: 1.4),
              ),
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildQuickGoals(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '🎯 Objectifs du jour',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            _buildGoalItem('Boire 6 verres d\'eau', 0.6, Icons.water_drop, Colors.blue),
            const SizedBox(height: 8),
            _buildGoalItem('Faire 30 min d\'exercice', 0.4, Icons.fitness_center, Colors.green),
            const SizedBox(height: 8),
            _buildGoalItem('Atteindre son pas quotidien', 0.8, Icons.directions_walk, Colors.orange),
          ],
        ),
      ),
    );
  }
  
  Widget _buildGoalItem(String title, double progress, IconData icon, Color color) {
    return Column(
      children: [
        Row(
          children: [
            Icon(icon, size: 20, color: color),
            const SizedBox(width: 8),
            Expanded(child: Text(title)),
            Text('${(progress * 100).toInt()}%'),
          ],
        ),
        const SizedBox(height: 4),
        LinearProgressIndicator(
          value: progress,
          backgroundColor: Colors.grey.shade200,
          color: color,
          minHeight: 6,
        ),
      ],
    );
  }
  
  Widget _buildNextBadgeCard(BuildContext context, MotivationProvider provider) {
    final nextBadge = provider.lockedBadges.isNotEmpty ? provider.lockedBadges.first : null;
    
    if (nextBadge == null) {
      return Card(
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: const Padding(
          padding: EdgeInsets.all(16),
          child: Center(
            child: Text('🎉 Tous les badges débloqués ! Félicitations champion !'),
          ),
        ),
      );
    }
    
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '🏆 Prochain badge à débloquer',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Icon(nextBadge.icon, size: 40, color: Colors.grey),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        nextBadge.name,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text(
                        nextBadge.description,
                        style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                      ),
                      const SizedBox(height: 8),
                      LinearProgressIndicator(
                        value: 0.5, // À calculer dynamiquement
                        backgroundColor: Colors.grey.shade300,
                        color: Colors.amber,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}