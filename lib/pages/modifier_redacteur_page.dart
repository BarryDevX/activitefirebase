import 'package:flutter/material.dart';
import '../services/firestore_service.dart';
import '../models/redacteur.dart';



class ModifierRedacteurPage extends StatefulWidget {
  final String redacteurId;
  final Redacteur redacteurData;

  const ModifierRedacteurPage({required this.redacteurId, required this.redacteurData, super.key});

  @override
  State<ModifierRedacteurPage> createState() => _ModifierRedacteurPageState();
}

class _ModifierRedacteurPageState extends State<ModifierRedacteurPage> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nomCtrl;
  late TextEditingController _specCtrl;
  final FirestoreService _service = FirestoreService();
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _nomCtrl = TextEditingController(text: widget.redacteurData.nom);
    _specCtrl = TextEditingController(text: widget.redacteurData.specialite);
  }

  @override
  void dispose() {
    _nomCtrl.dispose();
    _specCtrl.dispose();
    super.dispose();
  }

  Future<void> _enregistrer() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isLoading = true);
    try {
      await _service.modifierRedacteur(widget.redacteurId, _nomCtrl.text.trim(), _specCtrl.text.trim());
      if (!mounted) return;
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text('Succès'),
          content: const Text('Modifications enregistrées.'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // ferme dialog
                Navigator.of(context).pop(); // retourne à la liste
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
          content: Text('Impossible d\'enregistrer: $e'),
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
      appBar: AppBar(title: const Text('Modifier Rédacteur')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(children: [
            TextFormField(
              controller: _nomCtrl,
              decoration: const InputDecoration(labelText: 'Nom'),
              validator: (v) => (v == null || v.trim().isEmpty) ? 'Nom requis' : null,
            ),
            TextFormField(
              controller: _specCtrl,
              decoration: const InputDecoration(labelText: 'Spécialité'),
              validator: (v) => (v == null || v.trim().isEmpty) ? 'Spécialité requise' : null,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _isLoading ? null : _enregistrer,
              child: _isLoading ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2)) : const Text('Enregistrer'),
            )
          ]),
        ),
      ),
    );
  }
}
