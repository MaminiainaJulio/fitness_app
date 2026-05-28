class AppConstants {
  static const int minExerciseDuration = 1;
  static const int maxExerciseDuration = 300;
}

class Validators {
  static String? validateWeight(String? value) {
    if (value == null || value.isEmpty) {
      return 'Le poids est requis';
    }
    final weight = double.tryParse(value);
    if (weight == null) {
      return 'Entrez un nombre valide';
    }
    if (weight < 20 || weight > 300) {
      return 'Le poids doit être entre 20 et 300 kg';
    }
    return null;
  }
  
  static String? validateHeight(String? value) {
    if (value == null || value.isEmpty) {
      return 'La taille est requise';
    }
    final height = double.tryParse(value);
    if (height == null) {
      return 'Entrez un nombre valide';
    }
    if (height < 0.5 || height > 2.5) {
      return 'La taille doit être entre 0.5 et 2.5 m';
    }
    return null;
  }
  
  static String? validateExerciseName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Le nom de l\'exercice est requis';
    }
    if (value.length < 2) {
      return 'Minimum 2 caractères';
    }
    if (value.length > 50) {
      return 'Maximum 50 caractères';
    }
    return null;
  }
  
  static String? validateDuration(String? value) {
    if (value == null || value.isEmpty) {
      return 'La durée est requise';
    }
    final duration = int.tryParse(value);
    if (duration == null) {
      return 'Entrez un nombre valide';
    }
    if (duration < AppConstants.minExerciseDuration) {
      return 'Minimum ${AppConstants.minExerciseDuration} minutes';
    }
    if (duration > AppConstants.maxExerciseDuration) {
      return 'Maximum ${AppConstants.maxExerciseDuration} minutes';
    }
    return null;
  }
}