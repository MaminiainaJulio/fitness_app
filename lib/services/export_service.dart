import 'dart:convert';
import 'package:share_plus/share_plus.dart';
import '../data/models/exercise_record.dart';

class ExportService {
  ExportService._();
  static final ExportService instance = ExportService._();

  String exerciseRecordsToCsv(List<ExerciseRecord> records) {
    final buffer = StringBuffer();
    buffer.writeln('Date,Exercice,Durée (min),Calories,Notes');
    for (final record in records) {
      buffer.writeln(
        '${record.date.toIso8601String()},${record.name},${record.durationMinutes},${record.caloriesBurned},${record.notes ?? ''}',
      );
    }
    return buffer.toString();
  }

  String waterHistoryToJson(Map<DateTime, int> waterHistory) {
    final jsonMap = waterHistory.map((date, glasses) => MapEntry(date.toIso8601String(), glasses));
    return const JsonEncoder.withIndent('  ').convert(jsonMap);
  }

  Future<void> shareProfileSummary({
    required String summary,
    required String subject,
  }) async {
    await SharePlus.instance.share(
      ShareParams(text: summary, subject: subject),
    );
  }

  Future<String> buildHealthSummary({
    required List<ExerciseRecord> exercises,
    required Map<DateTime, int> waterHistory,
  }) async {
    final totalExercise = exercises.length;
    final totalMinutes = exercises.fold<int>(0, (sum, record) => sum + record.durationMinutes);

    final buffer = StringBuffer();
    buffer.writeln('Résumé santé');
    buffer.writeln('-------------');
    buffer.writeln('Exercices enregistrés : $totalExercise');
    buffer.writeln('Temps total d\'exercice : $totalMinutes minutes');
    buffer.writeln('Historique d\'hydratation :');
    for (final entry in waterHistory.entries) {
      buffer.writeln('- ${entry.key.toIso8601String().split('T').first} : ${entry.value} verres');
    }

    return buffer.toString();
  }
}
