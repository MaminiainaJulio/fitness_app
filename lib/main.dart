// lib/main.dart - VERSION CORRECTE
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Core - Theme
import 'core/theme/app_theme.dart';
import 'core/theme/theme_provider.dart';
import 'core/theme/theme_transition.dart';

// Data - Repositories
import 'data/repositories/exercise_repository.dart';
import 'data/repositories/water_repository.dart';
import 'data/repositories/imc_repository.dart';
import 'data/repositories/badge_repository.dart';

// Presentation - Providers
import 'presentation/providers/exercise_provider.dart';
import 'presentation/providers/water_provider.dart';
import 'presentation/providers/imc_provider.dart';
import 'presentation/providers/motivation_provider.dart';
import 'presentation/providers/app_settings_provider.dart';
import 'presentation/providers/goal_provider.dart';
import 'presentation/providers/user_profile_provider.dart';
import 'presentation/providers/challenge_provider.dart';

// Presentation - Screens
import 'screens/home_screen.dart';

// Services
import 'services/notification_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final prefs = await SharedPreferences.getInstance();
  await NotificationService.instance.init();

  // Initialisation des repositories
  final exerciseRepository = ExerciseRepository(prefs);
  final waterRepository = WaterRepository(prefs);
  final imcRepository = ImcRepository(prefs);
  final badgeRepository = BadgeRepository(prefs);

  // ⚠️ IMPORTANT: Initialiser MotivationProvider APRÈS les repositories
  final motivationProvider = MotivationProvider(
    badgeRepository,
    exerciseRepository,
    waterRepository,
  );

  // Initialisation du provider de thème
  final themeProvider = ThemeProvider();

  runApp(
    MultiProvider(
      providers: [
        // Providers de thème
        ChangeNotifierProvider.value(value: themeProvider),

        // ⚠️ CRUCIAL: Ajouter MotivationProvider ici
        ChangeNotifierProvider.value(value: motivationProvider),

        // Nouveaux providers de fonctionnalités
        ChangeNotifierProvider(
          create: (_) => AppSettingsProvider(prefs),
        ),
        ChangeNotifierProvider(
          create: (_) => GoalProvider(prefs),
        ),
        ChangeNotifierProvider(
          create: (_) => UserProfileProvider(prefs),
        ),
        ChangeNotifierProvider(
          create: (_) => ChallengeProvider(),
        ),

        // Autres providers
        ChangeNotifierProvider(
          create: (_) => ExerciseProvider(exerciseRepository),
        ),
        ChangeNotifierProvider(
          create: (_) => WaterProvider(waterRepository),
        ),
        ChangeNotifierProvider(
          create: (_) => ImcProvider(imcRepository),
        ),
      ],
      child: const HealthTrackingApp(),
    ),
  );
}

class HealthTrackingApp extends StatelessWidget {
  const HealthTrackingApp({super.key});
  
  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return MaterialApp(
          title: 'Health Tracking',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: themeProvider.themeMode,
                home: const ThemeTransition(
                  child: HomeScreen(),
                ),
        );
      },
    );
  }
}