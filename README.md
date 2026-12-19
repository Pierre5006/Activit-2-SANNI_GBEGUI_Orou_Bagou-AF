# Endroits favoris

Application mobile Flutter permettant d’enregistrer des lieux que l’on souhaite
garder en mémoire, avec une photo et, facultativement, leur position sur une carte.

## Fonctionnalités

- Afficher la liste des endroits enregistrés.
- Ajouter un endroit avec un nom et une photo prise avec l’appareil photo.
- Récupérer facultativement la position GPS, afficher son adresse et la visualiser
  sur une carte Google Maps.
- Consulter la photo, le nom, l’adresse et la carte d’un endroit.
- Enregistrer les informations localement dans une base de données SQLite.

La localisation est facultative. Pour l’utiliser, activez la localisation sur le
téléphone et autorisez l’application à y accéder. L’application ne synchronise pas
les données avec un service en ligne.

## Technologies

- Flutter et Dart
- Riverpod pour la gestion de l’état
- SQLite (`sqflite`) pour le stockage local
- `image_picker` pour la prise de photo
- `geolocator` et `geocoding` pour la position et l’adresse
- `google_maps_flutter` pour afficher les cartes
- `uuid` pour identifier les endroits

## Prérequis

- Flutter installé avec une version de Dart compatible avec `pubspec.yaml`.
- Android Studio et les outils Android, ou un téléphone Android avec le débogage
  USB activé.
- Une connexion Internet et une clé Google Maps valide pour afficher les cartes.

## Installation et lancement

Depuis le dossier du projet :

```bash
flutter pub get
flutter run
```

Sélectionnez un appareil Android connecté ou un émulateur lorsque Flutter le
demande.

## Configuration de Google Maps sur Android

1. Dans la [Google Cloud Console](https://console.cloud.google.com/), créez ou
   sélectionnez un projet.
2. Activez **Maps SDK for Android** et créez une clé API.
3. Restreignez la clé à l’application Android, avec son identifiant
   `com.example.endroits_favoris` et les empreintes de certificat nécessaires
   (debug et/ou publication).
4. Dans `android/app/src/main/AndroidManifest.xml`, configurez la clé dans la
   balise `<application>` :

   ```xml
   <meta-data
       android:name="com.google.android.geo.API_KEY"
       android:value="VOTRE_CLE_API" />
   ```

   Ne publiez pas une clé API non restreinte dans un dépôt public. Pour une
   application publiée, utilisez une clé dédiée et restreinte.

Les permissions de localisation Android sont déclarées dans le manifeste. Au
premier usage, acceptez également la demande d’autorisation affichée par le
téléphone.

## Utilisation

1. Depuis l’écran **Mes endroits préférés**, appuyez sur **+**.
2. Saisissez le nom de l’endroit et appuyez sur **Prendre une photo**.
3. Si vous le souhaitez, appuyez sur **Obtenir ma localisation**. La localisation
   du téléphone doit être activée et l’autorisation accordée.
4. Appuyez sur **Enregistrer l’endroit**.
5. Sélectionnez un élément de la liste pour ouvrir sa fiche détaillée.

### Tester la localisation

Sur un téléphone, activez **Localisation** dans les réglages rapides ou dans
**Paramètres → Localisation**. Si Android demande l’autorisation, choisissez
**Autoriser lorsque l’application est utilisée**.

Sur un émulateur Android, ouvrez **Extended Controls → Location**, choisissez ou
saisissez une position, puis appliquez-la avant de tester le bouton de
localisation.

## Organisation du code

```text
lib/
├── main.dart                         # Point d’entrée et configuration Flutter
├── modele/endroit.dart               # Modèle d’un endroit favori
├── providers/endroits_provider.dart  # État Riverpod et opérations sur la liste
├── services/database_service.dart    # Persistance SQLite
├── vue/
│   ├── endroits_interface.dart       # Écran principal
│   ├── ajout_endroit.dart            # Formulaire d’ajout
│   └── endroit_detail.dart            # Fiche détaillée
└── widgets/
    ├── endroits_list.dart             # Liste des endroits
    ├── image_prise.dart               # Prise et aperçu de photo
    └── localisation_prise.dart        # GPS, adresse et mini-carte
```

## Dépannage

- **« Les services de localisation sont désactivés »** : activez la localisation
  générale du téléphone, puis réessayez.
- **Permission refusée** : autorisez la localisation pour l’application dans ses
  paramètres Android.
- **Carte vide ou erreur Google Maps** : vérifiez la connexion Internet,
  l’activation de **Maps SDK for Android**, la validité de la clé API et ses
  restrictions.
- **Émulateur sans position** : configurez une position dans ses paramètres
  étendus, comme indiqué ci-dessus.
