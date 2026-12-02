import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/tache_controller.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final TextEditingController _saisie = TextEditingController();

  @override
  void dispose() {
    _saisie.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = Provider.of<TacheController>(context);

    void ajouter() {
      controller.ajouter(_saisie.text);
      _saisie.clear();
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Gestionnaire de tâches'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // --- Saisie d'une nouvelle tâche ---
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _saisie,
                  onSubmitted: (_) => ajouter(),
                  decoration: const InputDecoration(
                    hintText: 'Nouvelle tâche...',
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              ElevatedButton.icon(
                onPressed: ajouter,
                icon: const Icon(Icons.add),
                label: const Text('Ajouter'),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // --- Liste à faire ---
          Text('À faire (${controller.nbAFaire})',
              style: const TextStyle(
                  fontSize: 20, fontWeight: FontWeight.bold, color: Colors.indigo)),
          const SizedBox(height: 8),
          if (controller.aFaire.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 8),
              child: Text('Aucune tâche à faire 🎉'),
            ),
          ...controller.aFaire.map(
                (t) => Card(
              child: ListTile(
                leading: const Icon(Icons.radio_button_unchecked),
                title: Text(t.titre),
                trailing: IconButton(
                  icon: const Icon(Icons.check_circle, color: Colors.green),
                  tooltip: 'Marquer comme terminée',
                  onPressed: () => controller.terminer(t),
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),

          // --- Liste terminées ---
          Row(
            children: [
              Expanded(
                child: Text('Terminées (${controller.nbTerminees})',
                    style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.green)),
              ),
              if (controller.terminees.isNotEmpty)
                TextButton.icon(
                  onPressed: controller.toutEffacer,
                  icon: const Icon(Icons.delete_sweep),
                  label: const Text('Tout effacer'),
                ),
            ],
          ),
          const SizedBox(height: 8),
          if (controller.terminees.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 8),
              child: Text('Aucune tâche terminée'),
            ),
          ...controller.terminees.map(
                (t) => Card(
              color: Colors.green.shade50,
              child: ListTile(
                leading: const Icon(Icons.check_circle, color: Colors.green),
                title: Text(
                  t.titre,
                  style: const TextStyle(decoration: TextDecoration.lineThrough),
                ),
                trailing: IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  tooltip: 'Supprimer',
                  onPressed: () => controller.supprimer(t),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}