import 'package:http/http.dart' as http;
import 'dart:convert';

import 'package:image_picker/image_picker.dart';

class ApiService {
  final String baseUrl = "http://localhost:8000/api";

  Future<List> getIdees() async {
    final response = await http.get(Uri.parse("$baseUrl/idees/"));
    
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception("Erreur de chargement");
    }
  }

  Future<void> ajouterIdee(String titre, String description, XFile image) async {
    var request = http.MultipartRequest(
      'POST',
      Uri.parse("$baseUrl/idees/"),
    );

    request.fields['titre'] = titre;
    request.fields['description'] = description;

    //Ne fonctionne pas sur Web
    // request.files.add(
    //   await http.MultipartFile.fromPath('image', image.path)
    // );

    //Fonctionne sur Web
    final bytes = await image.readAsBytes();
    request.files.add(
      http.MultipartFile.fromBytes(
        'image',
        bytes,
        filename: image.name,
      )
    );

    final response = await request.send();

    if (response.statusCode != 201) {
      throw Exception("Erreur lors de l'ajout");
    }
  }

  Future<void> supprimerIdee(int id) async {
    final response = await http.delete(
      Uri.parse("$baseUrl/idees/$id/"),
    );

    if (response.statusCode != 204) {
      throw Exception("Erreur lors de la suppression");
    }
  }
  
}


