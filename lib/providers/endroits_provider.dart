import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../modele/endroit.dart';
import '../services/database_service.dart';

class EndroitsNotifier extends Notifier<List<Endroit>> {
  @override
  List<Endroit> build() {
    // Charger les endroits depuis SQLite au démarrage
    _chargerEndroits();
    return [];
  }

  Future<void> _chargerEndroits() async {
    try {
      final endroits = await DatabaseService.getEndroits();
      state = endroits;
    } catch (e) {
      // En cas d'erreur, on garde une liste vide
      state = [];
    }
  }

  Future<void> ajouterEndroit({
    required String nom,
    required dynamic image,
    double? latitude,
    double? longitude,
    String? adresse,
  }) async {
    try {
      final nouvelEndroit = Endroit(
        nom: nom,
        image: image,
        latitude: latitude,
        longitude: longitude,
        adresse: adresse,
      );
      // Sauvegarder dans SQLite
      await DatabaseService.insererEndroit(nouvelEndroit);
      // Mettre à jour l'état (ajout en tête)
      state = [nouvelEndroit, ...state];
    } catch (e) {
      // Propager l'erreur pour que l'UI puisse l'afficher
      rethrow;
    }
  }

  Future<void> supprimerEndroit(String id) async {
    try {
      await DatabaseService.supprimerEndroit(id);
      state = state.where((e) => e.id != id).toList();
    } catch (e) {
      rethrow;
    }
  }
}

final endroitsProvider =
    NotifierProvider<EndroitsNotifier, List<Endroit>>(EndroitsNotifier.new);