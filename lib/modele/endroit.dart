import 'dart:io';
import 'package:uuid/uuid.dart';

// Instance globale pour générer des UUID uniques
const uuid = Uuid();

class Endroit {
  final String id;
  final String nom;
  final File image;
  final double? latitude;
  final double? longitude;
  final String? adresse;

  // Le constructeur initialise l'id automatiquement via uuid.v4()
  Endroit({
    required this.nom,
    required this.image,
    this.latitude,
    this.longitude,
    this.adresse,
  }) : id = uuid.v4();

  // Getter pour savoir si une localisation est disponible
  bool get aLocalisation => latitude != null && longitude != null;

  // Convertir en Map pour SQLite (le chemin de l'image est stocké)
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nom': nom,
      'image': image.path,
      'latitude': latitude,
      'longitude': longitude,
      'adresse': adresse,
    };
  }

  // Reconstruire un Endroit depuis une Map SQLite
  factory Endroit.fromMap(Map<String, dynamic> map) {
    return Endroit(
      nom: map['nom'],
      image: File(map['image']),
      latitude: map['latitude'],
      longitude: map['longitude'],
      adresse: map['adresse'],
    );
  }
}