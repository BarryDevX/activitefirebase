import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/redacteur.dart';



class FirestoreService {
  // Référence à la collection 'redacteurs' dans Firestore
  final CollectionReference _col = FirebaseFirestore.instance.collection('redacteurs');

  Stream<List<Redacteur>> getRedacteursStream() {
    // snapshots() renvoie des QuerySnapshot à chaque changement.
    return _col.snapshots().map((querySnap) {
      return querySnap.docs.map((docSnap) {
        final data = docSnap.data() as Map<String, dynamic>;
        return Redacteur.fromMap(docSnap.id, data);
      }).toList();
    });
  }

  Future<void> ajouterRedacteur(String nom, String specialite) async {
    await _col.add({
      'nom': nom,
      'specialite': specialite,
    });
  }

  Future<void> supprimerRedacteur(String id) async {
    await _col.doc(id).delete();
  }

  Future<void> modifierRedacteur(String id, String nom, String specialite) async {
    await _col.doc(id).update({
      'nom': nom,
      'specialite': specialite,
    });
  }

  Future<Redacteur?> getRedacteurById(String id) async {
    final doc = await _col.doc(id).get();
    if (!doc.exists) return null;
    return Redacteur.fromMap(doc.id, doc.data() as Map<String, dynamic>);
  }
}
