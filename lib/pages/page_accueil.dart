import 'package:flutter/material.dart';
import 'ajout_redacteur_page.dart';
import 'redacteur_info_page.dart';



class PageAccueil extends StatelessWidget {
  const PageAccueil({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Magazine Infos')),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Text('Menu', style: TextStyle(color: Colors.white, fontSize: 20)),
            ),
            ListTile(
              leading: const Icon(Icons.person_add),
              title: const Text('Ajouter un Rédacteur'),
              onTap: () {
                Navigator.of(context).pop(); // ferme le drawer
                Navigator.of(context).push(MaterialPageRoute(builder: (_) => const AjoutRedacteurPage()));
              },
            ),
            ListTile(
              leading: const Icon(Icons.list),
              title: const Text('Informations des Rédacteurs'),
              onTap: () {
                Navigator.of(context).pop();
                Navigator.of(context).push(MaterialPageRoute(builder: (_) => RedacteurInfoPage()));
              },
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            SizedBox(
              height: 180,
              child: Image.asset('assets/cover.jpg', fit: BoxFit.cover),
            ),
            const SizedBox(height: 12),
            const Text('Magazine Infos', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const Text('Application de gestion des rédacteurs.'),
            const SizedBox(height: 16),
            Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: const [
              Column(children: [Icon(Icons.phone), SizedBox(height: 4), Text('Tel')]),
              Column(children: [Icon(Icons.email), SizedBox(height: 4), Text('Mail')]),
              Column(children: [Icon(Icons.share), SizedBox(height: 4), Text('Partager')]),
            ]),
          ],
        ),
      ),
    );
  }
}
