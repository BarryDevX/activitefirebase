import 'package:flutter/material.dart';
import '../services/firestore_service.dart';



class SupprimerRedacteurPage extends StatefulWidget {
  final String redacteurId;
  final String nom;

  const SupprimerRedacteurPage({required this.redacteurId, required this.nom, super.key});

  @override
  State<SupprimerRedacteurPage> createState() => _SupprimerRedacteurPageState();
}

class _SupprimerRedacteurPageState extends State<SupprimerRedacteurPage> {
  final FirestoreService _service = FirestoreService();
  bool _isLoading = false;

  Future<void> _supprimer() async {
    setState(() => _isLoading = true);
    try {
      await _service.supprimerRedacteur(widget.redacteurId);
      if (!mounted) return;
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text('Supprimé'),
          content: Text('Le rédacteur "${widget.nom}" a été supprimé.'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                Navigator.of(context).pop();
              },
              child: const Text('OK'),
            )
          ],
        ),
      );
    } catch (e) {
      if (!mounted) return;
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text('Erreur'),
          content: Text('Impossible de supprimer: $e'),
          actions: [TextButton(onPressed: () => Navigator.of(context).pop(), child: const Text('OK'))],
        ),
      );
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Confirmer suppression')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Voulez-vous vraiment supprimer "${widget.nom}" ?'),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _isLoading ? null : _supprimer,
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              child: _isLoading ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2)) : const Text('Supprimer'),
            )
          ],
        ),
      ),
    );
  }
}
