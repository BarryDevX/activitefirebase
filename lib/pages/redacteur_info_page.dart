import 'package:flutter/material.dart';
import '../services/firestore_service.dart';
import '../models/redacteur.dart';
import 'modifier_redacteur_page.dart';
import 'supprimer_redacteur_page.dart';



class RedacteurInfoPage extends StatelessWidget {
  RedacteurInfoPage({super.key});
  final FirestoreService _service = FirestoreService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Informations des Rédacteurs')),
      body: StreamBuilder<List<Redacteur>>(
        stream: _service.getRedacteursStream(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(child: Text('Erreur: ${snapshot.error}'));
          }
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final redacteurs = snapshot.data!;
          if (redacteurs.isEmpty) {
            return const Center(child: Text('Aucun rédacteur pour l\'instant.'));
          }
          return ListView.builder(
            itemCount: redacteurs.length,
            itemBuilder: (context, index) {
              final r = redacteurs[index];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                child: ListTile(
                  title: Text(r.nom),
                  subtitle: Text(r.specialite),
                  trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                    IconButton(
                      icon: const Icon(Icons.edit, color: Colors.orange),
                      onPressed: () {
                        // Ouvre la page de modification en passant l'id et les données
                        Navigator.of(context).push(MaterialPageRoute(
                            builder: (_) => ModifierRedacteurPage(redacteurId: r.id, redacteurData: r)));
                      },
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () {
                        // Ouvre la page de confirmation de suppression
                        Navigator.of(context).push(MaterialPageRoute(
                            builder: (_) => SupprimerRedacteurPage(redacteurId: r.id, nom: r.nom)));
                      },
                    ),
                  ]),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
