

class Redacteur {
  final String id;
  final String nom;
  final String specialite;

  Redacteur({
    required this.id,
    required this.nom,
    required this.specialite,
  });

  factory Redacteur.fromMap(String id, Map<String, dynamic> data) {
    return Redacteur(
      id: id,
      nom: (data['nom'] ?? '') as String,
      specialite: (data['specialite'] ?? '') as String,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'nom': nom,
      'specialite': specialite,
    };
  }
}
