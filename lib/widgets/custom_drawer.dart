import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../screens/home_screen.dart';
import '../screens/imc_screen.dart';
import '../screens/hydratation_screen.dart';
import '../screens/exercices_screen.dart';
import '../presentation/providers/stopwatch_provider.dart';
import '../presentation/screens/stopwatch_screen.dart';

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          // En-tête avec avatar
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.blue.shade600, Colors.purple.shade600],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Column(
              children: [
                const CircleAvatar(
                  radius: 40,
                  backgroundColor: Colors.white,
                  child: Icon(Icons.person, size: 50, color: Colors.blue),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Utilisateur',
                  style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Text(
                  'Objectif : Bien-être',
                  style: TextStyle(color: Colors.white.withValues(alpha: 0.8), fontSize: 14),
                ),
              ],
            ),
          ),
          
          // Liste des menus
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                _buildDrawerItem(
                  context,
                  icon: Icons.dashboard,
                  title: 'Accueil',
                  onTap: () => _navigateAndClose(context, const HomeScreen()),
                ),
                _buildDrawerItem(
                  context,
                  icon: Icons.monitor_weight,
                  title: 'Calcul IMC',
                  onTap: () => _navigateAndClose(context, const ImcScreen()),
                ),
                _buildDrawerItem(
                  context,
                  icon: Icons.water_drop,
                  title: 'Hydratation',
                  onTap: () => _navigateAndClose(context, const HydratationScreen()),
                ),
                _buildDrawerItem(
                  context,
                  icon: Icons.fitness_center,
                  title: 'Exercices',
                  onTap: () => _navigateAndClose(context, const ExercicesScreen()),
                ),
                _buildDrawerItem(
                  context,
                  icon: Icons.timer,
                  title: 'Chronomètre',
                  onTap: () => _navigateAndClose(
                    context,
                    ChangeNotifierProvider(
                      create: (_) => StopwatchProvider(),
                      child: const StopwatchScreen(),
                    ),
                  ),
                ),
                const Divider(),
                _buildDrawerItem(
                  context,
                  icon: Icons.share,
                  title: 'Partager',
                  onTap: () {
                    // Fonction de partage
                  },
                ),
              ],
            ),
          ),
          
          // Footer
          Container(
            padding: const EdgeInsets.all(16),
            child: Text(
              'Version 2.0.0',
              style: TextStyle(color: Colors.grey[600], fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDrawerItem(BuildContext context, {required IconData icon, required String title, required VoidCallback onTap}) {
    return ListTile(
      leading: Icon(icon, color: Colors.blue.shade700),
      title: Text(title, style: const TextStyle(fontSize: 16)),
      trailing: const Icon(Icons.chevron_right, size: 20),
      onTap: onTap,
      hoverColor: Colors.blue.shade50,
      splashColor: Colors.blue.shade100,
    );
  }

  void _navigateAndClose(BuildContext context, Widget screen) {
    Navigator.pop(context); // Fermer le drawer
    Navigator.push(context, MaterialPageRoute(builder: (context) => screen));
  }
}