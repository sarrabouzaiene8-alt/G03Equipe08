import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Exemple POST Flutter',
      home: PostScreen(),
    );
  }
}

class PostScreen extends StatefulWidget {
  @override
  _PostScreenState createState() => _PostScreenState();
}

class _PostScreenState extends State<PostScreen> {
  // Contrôleurs pour récupérer le texte tapé par l'utilisateur
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _bodyController = TextEditingController();

  // Variable pour stocker la réponse du serveur
  String _responseText = '';

  // La fonction pour envoyer la requête POST
  Future<void> sendPost() async {
    // On prépare l'URL
    final url = Uri.parse('https://jsonplaceholder.typicode.com/posts');

    try {
      // Envoi de la requête POST avec les données au format JSON
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json; charset=UTF-8'},
        body: jsonEncode({
          'title': _titleController.text,
          'body': _bodyController.text,
          'userId': 1, // Le userId est souvent requis par les API
        }),
      );

      // Vérification du succès (201 = Created)
      if (response.statusCode == 201) {
        final data = jsonDecode(response.body);

        // Mise à jour de l'écran avec la réponse
        setState(() {
          _responseText = 'Post créé avec succès !\n\n'
              'ID: ${data['id']}\n'
              'Titre: ${data['title']}\n'
              'Body: ${data['body']}';
        });
      } else {
        setState(() {
          _responseText = 'Erreur: ${response.statusCode}';
        });
      }
    } catch (e) {
      setState(() {
        _responseText = 'Erreur réseau : $e';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Exemple POST Flutter')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Champ pour le Titre
            TextField(
              controller: _titleController,
              decoration: InputDecoration(labelText: 'Titre'),
            ),
            SizedBox(height: 10),
            // Champ pour le Contenu
            TextField(
              controller: _bodyController,
              decoration: InputDecoration(labelText: 'Contenu'),
            ),
            SizedBox(height: 20),
            // Bouton d'envoi
            ElevatedButton(
              onPressed: sendPost,
              child: Text('Envoyer le post'),
            ),
            SizedBox(height: 20),
            // Zone d'affichage de la réponse
            Text(
              _responseText,
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}