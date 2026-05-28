class Exercice {
  final String nom;
  final int dureeMinutes;
  final DateTime date;

  Exercice({required this.nom, required this.dureeMinutes, required this.date});

  Map<String, dynamic> toJson() => {'nom': nom, 'dureeMinutes': dureeMinutes, 'date': date.toIso8601String()};
  factory Exercice.fromJson(Map<String, dynamic> json) => Exercice(nom: json['nom'], dureeMinutes: json['dureeMinutes'], date: DateTime.parse(json['date']));
}