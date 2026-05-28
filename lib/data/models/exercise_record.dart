import 'package:equatable/equatable.dart';

class ExerciseRecord extends Equatable {
  final String id;
  final String name;
  final int durationMinutes;
  final int caloriesBurned;
  final DateTime date;
  final String? notes;
  
  const ExerciseRecord({
    required this.id,
    required this.name,
    required this.durationMinutes,
    required this.caloriesBurned,
    required this.date,
    this.notes,
  });
  
  // Factory method pour créer depuis JSON
  factory ExerciseRecord.fromJson(Map<String, dynamic> json) {
    return ExerciseRecord(
      id: json['id'] as String,
      name: json['name'] as String,
      durationMinutes: json['durationMinutes'] as int,
      caloriesBurned: json['caloriesBurned'] as int,
      date: DateTime.parse(json['date'] as String),
      notes: json['notes'] as String?,
    );
  }
  
  // Convertir en JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'durationMinutes': durationMinutes,
      'caloriesBurned': caloriesBurned,
      'date': date.toIso8601String(),
      'notes': notes,
    };
  }
  
  // Calculer les calories brûlées (approximation)
  static int calculateCalories(int durationMinutes, double weight) {
    // MET moyen pour exercice modéré = 5
    const met = 5.0;
    final caloriesPerHour = met * weight;
    return (caloriesPerHour * (durationMinutes / 60)).round();
  }
  
  @override
  List<Object?> get props => [id, name, durationMinutes, caloriesBurned, date, notes];
}