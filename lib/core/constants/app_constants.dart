class AppConstants {
  static const String appName = 'Health Tracking';
  static const String appVersion = '2.0.0';
  
  // IMC Constants
  static const double imcMinNormal = 18.5;
  static const double imcMaxNormal = 25.0;
  static const double imcMinOverweight = 30.0;
  
  // Hydration Constants
  static const int dailyWaterGoal = 6;
  static const int waterPerGlass = 250; // ml
  
  // Exercise Constants
  static const int minExerciseDuration = 5;
  static const int maxExerciseDuration = 180;
  
  // SharedPreferences Keys
  static const String keyUserId = 'user_id';
  static const String keyThemeMode = 'theme_mode';
  static const String keyNotifications = 'notifications_enabled';
  
  // Date Formats
  static const String dateFormat = 'dd/MM/yyyy';
  static const String dateTimeFormat = 'dd/MM/yyyy HH:mm';
}