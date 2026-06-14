import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart'; 
import 'package:sunu_idees_mobile/widgets/card_item.dart';
import '../services/api_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ApiService _apiService = ApiService();
  List idees = [];
  bool chargement = true;

  @override
  void initState() {
    super.initState();
    chargerIdees();
  }

  Future<void> chargerIdees() async {
    final data = await _apiService.getIdees();
    setState(() {
      idees = data;
      chargement = false;
    });
  }

  Future<void> _supprimerIdee(int id) async {
    await _apiService.supprimerIdee(id);
    await chargerIdees();
  }

  // AJOUTE LA METHODE  (dans la classe, avant build)
  void _afficherFormulaire(BuildContext context) {
    final titreController = TextEditingController();
    final descriptionController = TextEditingController();
    XFile? imageChoisie;

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text("Ajouter une idée"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: titreController,
                decoration: const InputDecoration(labelText: "Titre"),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: descriptionController,
                decoration: const InputDecoration(labelText: "Description"),
              ),
              const SizedBox(height: 8),
              ElevatedButton.icon(
                onPressed: () async {
                  final picker = ImagePicker();
                  final image = await picker.pickImage(
                    source: ImageSource.gallery,
                  );
                  setDialogState(() {
                    imageChoisie = image;
                  });
                },
                icon: const Icon(Icons.image),
                label: Text(
                  imageChoisie == null
                      ? "Choisir une image"
                      : "Image sélectionnée ✅",
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Annuler"),
            ),
            ElevatedButton(
              onPressed: () async {
                if (imageChoisie == null) return;
                await _apiService.ajouterIdee(
                  titreController.text,
                  descriptionController.text,
                  imageChoisie!,
                );
                await chargerIdees();
                Navigator.pop(context);
              },
              child: const Text("Ajouter"),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Sunu-Idées 💡")),
      // ← AJOUTE LE BOUTON ICI
      floatingActionButton: FloatingActionButton(
        onPressed: () => _afficherFormulaire(context),
        child: const Icon(Icons.add),
      ),
      body: chargement
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: idees.length,
              itemBuilder: (context, index) {
                final idee = idees[index];
                return CardItem(
                  titre: idee['titre'],
                  description: idee['description'],
                  image: idee['image'],
                  onSupprimer: () => _supprimerIdee(idee['id']), 
                );
              },
            ),
    );
  }
}

