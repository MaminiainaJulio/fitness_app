import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../widgets/theme_switcher.dart';
import '../../core/theme/theme_provider.dart';
import '../providers/app_settings_provider.dart';
import '../providers/water_provider.dart';
import '../providers/exercise_provider.dart';
import '../../services/export_service.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Paramètres'),
      ),
      body: ListView(
        children: [
          // Section Apparence
          _buildSectionHeader('Apparence'),
          Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.palette),
                  title: const Text('Thème'),
                  subtitle: Consumer<ThemeProvider>(
                    builder: (context, provider, child) {
                      return Text('Mode ${provider.getThemeName()}');
                    },
                  ),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    _showThemeDialog(context);
                  },
                ),
                const Divider(),
                const ThemeSwitcher(showLabel: false, isIconButton: false),
              ],
            ),
          ),
          
          // Section Notifications
          _buildSectionHeader('Notifications'),
          Consumer<AppSettingsProvider>(
            builder: (context, settings, child) {
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Column(
                  children: [
                    SwitchListTile(
                      title: const Text('Rappel hydratation'),
                      subtitle: const Text('Recevoir des rappels pour boire de l\'eau'),
                      value: settings.hydrationReminderEnabled,
                      onChanged: (value) {
                        settings.toggleHydrationReminder(value);
                      },
                    ),
                    const Divider(),
                    SwitchListTile(
                      title: const Text('Rappel exercices'),
                      subtitle: const Text('Recevoir des rappels pour faire du sport'),
                      value: settings.exerciseReminderEnabled,
                      onChanged: (value) {
                        settings.toggleExerciseReminder(value);
                      },
                    ),
                    const Divider(),
                    SwitchListTile(
                      title: const Text('Feedback vocal'),
                      subtitle: const Text('Activer les conseils audio'),
                      value: settings.voiceFeedbackEnabled,
                      onChanged: (value) {
                        settings.toggleVoiceFeedback(value);
                      },
                    ),
                  ],
                ),
              );
            },
          ),
          
          // Section Données
          _buildSectionHeader('Données'),
          Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.backup),
                  title: const Text('Exporter les données'),
                  trailing: const Icon(Icons.chevron_right),
                    onTap: () async {
                      final waterProvider = context.read<WaterProvider>();
                      final exerciseProvider = context.read<ExerciseProvider>();
                      final waterHistory = await waterProvider.getWeekHistory();
                      final summary = await ExportService.instance.buildHealthSummary(
                        exercises: exerciseProvider.exercises,
                        waterHistory: waterHistory,
                      );
                    await ExportService.instance.shareProfileSummary(
                      summary: summary,
                      subject: 'Export des données de fitness',
                    );
                  },
                ),
                const Divider(),
                ListTile(
                  leading: const Icon(Icons.restore),
                  title: const Text('Restaurer les données'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {},
                ),
                const Divider(),
                ListTile(
                  leading: const Icon(Icons.delete_sweep, color: Colors.red),
                  title: const Text('Effacer toutes les données'),
                  subtitle: const Text('Cette action est irréversible'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    _showDeleteConfirmationDialog(context);
                  },
                ),
              ],
            ),
          ),
          _buildSectionHeader('Widgets natifs'),
          Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListTile(
              leading: const Icon(Icons.widgets),
              title: const Text('Widget écran d\'accueil'),
              subtitle: const Text('Aperçu de l\'intégration du widget natif'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () async {
                await showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: const Text('Widget natif'),
                    content: const Text('Le widget d\'écran d\'accueil est prêt à être connecté pour afficher vos stats clés et vos objectifs.'),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('Fermer'),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          
          // Section À propos
          _buildSectionHeader('À propos'),
          Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.info),
                  title: const Text('Version'),
                  trailing: const Text('2.0.0'),
                  onTap: () {},
                ),
                const Divider(),
                ListTile(
                  leading: const Icon(Icons.star),
                  title: const Text('Noter l\'application'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {},
                ),
                const Divider(),
                ListTile(
                  leading: const Icon(Icons.share),
                  title: const Text('Partager'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {},
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 32),
        ],
      ),
    );
  }
  
  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: Colors.grey,
        ),
      ),
    );
  }
  
  void _showThemeDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Choisir un thème'),
        content: const ThemeSwitcher(showLabel: false, isIconButton: false),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Fermer'),
          ),
        ],
      ),
    );
  }
  
  void _showDeleteConfirmationDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Effacer toutes les données'),
        content: const Text(
          'Cette action supprimera définitivement toutes vos données. '
          'Êtes-vous sûr de vouloir continuer ?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Annuler'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              // Logique pour effacer les données
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Données effacées')),
              );
            },
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Effacer'),
          ),
        ],
      ),
    );
  }
}