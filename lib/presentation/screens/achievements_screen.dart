import 'package:flutter/material.dart' hide Badge;
import 'package:provider/provider.dart';
import '../../data/models/badge.dart' as models;
import '../providers/motivation_provider.dart';
import '../widgets/badge_widget.dart';

class AchievementsScreen extends StatelessWidget {
  const AchievementsScreen({super.key});
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('🏆 Mes accomplissements'),
        centerTitle: true,
      ),
      body: Consumer<MotivationProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          
          return DefaultTabController(
            length: 2,
            child: Column(
              children: [
                // En-tête avec points
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Theme.of(context).primaryColor,
                        Theme.of(context).primaryColor.withValues(alpha: 0.7),
                      ],
                    ),
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.star, color: Colors.amber, size: 30),
                          const SizedBox(width: 8),
                          Text(
                            '${provider.totalPoints} points',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '${provider.badges.where((b) => b.isUnlocked).length} / ${provider.badges.length} badges débloqués',
                        style: const TextStyle(color: Colors.white),
                      ),
                      const SizedBox(height: 16),
                      LinearProgressIndicator(
                        value: provider.badges.where((b) => b.isUnlocked).length / 
                               provider.badges.length,
                        backgroundColor: Colors.white.withValues(alpha: 0.3),
                        color: Colors.amber,
                        minHeight: 8,
                      ),
                    ],
                  ),
                ),
                
                // TabBar
                const TabBar(
                  tabs: [
                    Tab(icon: Icon(Icons.emoji_events), text: 'Débloqués'),
                    Tab(icon: Icon(Icons.lock_outline), text: 'À venir'),
                  ],
                ),
                
                // TabBarView
                Expanded(
                  child: TabBarView(
                    children: [
                      _buildBadgesGrid(provider.recentBadges, context),
                      _buildBadgesGrid(provider.lockedBadges, context),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
  
  Widget _buildBadgesGrid(List<models.Badge> badges, BuildContext context) {
    if (badges.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.emoji_events,
              size: 64,
              color: Colors.grey.shade400,
            ),
            const SizedBox(height: 16),
            Text(
              'Aucun badge pour le moment',
              style: TextStyle(color: Colors.grey.shade600),
            ),
            const SizedBox(height: 8),
            Text(
              'Continue tes efforts pour débloquer des badges !',
              style: TextStyle(color: Colors.grey.shade500, fontSize: 12),
            ),
          ],
        ),
      );
    }
    
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.9,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
      ),
      itemCount: badges.length,
      itemBuilder: (context, index) {
        return BadgeWidget(badge: badges[index]);
      },
    );
  }
}