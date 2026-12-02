import 'package:flutter/material.dart';
import '../models/tache.dart';

class TacheController extends ChangeNotifier {
  final List<Tache> _aFaire = [];
  final List<Tache> _terminees = [];
  int _prochainId = 0;

  List<Tache> get aFaire => List.unmodifiable(_aFaire);
  List<Tache> get terminees => List.unmodifiable(_terminees);

  int get nbAFaire => _aFaire.length;
  int get nbTerminees => _terminees.length;

  void ajouter(String titre) {
    final texte = titre.trim();
    if (texte.isEmpty) return;
    _aFaire.add(Tache(id: _prochainId++, titre: texte));
    notifyListeners();
  }

  // Passe la tâche de la liste "à faire" vers la liste "terminées"
  void terminer(Tache tache) {
    if (_aFaire.remove(tache)) {
      _terminees.add(tache);
      notifyListeners();
    }
  }

  // Supprime une tâche de la liste des terminées
  void supprimer(Tache tache) {
    if (_terminees.remove(tache)) {
      notifyListeners();
    }
  }

  // Bonus : vider la liste des tâches terminées
  void toutEffacer() {
    if (_terminees.isEmpty) return;
    _terminees.clear();
    notifyListeners();
  }
}