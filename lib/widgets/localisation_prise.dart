import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class LocalisationPrise extends StatefulWidget {
  final void Function(double lat, double lng, String adresse)
      onLocalisationSelectionnee;

  const LocalisationPrise({super.key, required this.onLocalisationSelectionnee});

  @override
  State<LocalisationPrise> createState() => _LocalisationPriseState();
}

class _LocalisationPriseState extends State<LocalisationPrise> {
  double? _latitude;
  double? _longitude;
  String? _adresse;
  bool _chargement = false;

  Future<void> _obtenirLocalisation() async {
    setState(() => _chargement = true);
    try {
      // Vérifier si le service de localisation est activé
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        throw Exception('Les services de localisation sont désactivés.');
      }

      // Vérifier et demander les permissions
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          throw Exception('Permission de localisation refusée.');
        }
      }
      if (permission == LocationPermission.deniedForever) {
        throw Exception('Permission de localisation refusée définitivement.');
      }

      // Obtenir la position actuelle
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      // Convertir les coordonnées en adresse lisible
      /*List<Placemark> placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );*/
      List<Placemark> placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );

      String adresse = 'Adresse inconnue';
      if (placemarks.isNotEmpty) {
        final p = placemarks.first;
        adresse = '${p.locality ?? ''}, ${p.country ?? ''}'.trim();
        if (adresse.startsWith(',')) adresse = adresse.substring(1).trim();
      }

      setState(() {
        _latitude = position.latitude;
        _longitude = position.longitude;
        _adresse = adresse;
        _chargement = false;
      });

      widget.onLocalisationSelectionnee(
        position.latitude,
        position.longitude,
        adresse,
      );
    } catch (e) {
      setState(() => _chargement = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Erreur de localisation: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_chargement) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_latitude != null && _longitude != null) {
      return Column(
        children: [
          SizedBox(
            height: 150,
            child: GoogleMap(
              initialCameraPosition: CameraPosition(
                target: LatLng(_latitude!, _longitude!),
                zoom: 15,
              ),
              markers: {
                Marker(
                  markerId: const MarkerId('endroit'),
                  position: LatLng(_latitude!, _longitude!),
                ),
              },
              zoomControlsEnabled: false,
              liteModeEnabled: true,
            ),
          ),
          if (_adresse != null)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(_adresse!, style: const TextStyle(fontSize: 12)),
            ),
        ],
      );
    }

    return TextButton.icon(
      onPressed: _obtenirLocalisation,
      icon: const Icon(Icons.location_on),
      label: const Text('Obtenir ma localisation'),
    );
  }
}