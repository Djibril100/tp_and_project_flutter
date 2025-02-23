# OpenDataMusic
 
Une application musicale multiplateforme construite avec Flutter, intégrant des données provenant de sources musicales ouvertes, l'authentification Firebase et des interactions sociales.
 
## Caractéristiques
 
### Authentification
- Enregistrement et connexion de l'utilisateur à l'aide de Firebase Authentication.
- Authentification par email et par mot de passe.
- Gestion sécurisée de l'authentification avec messages d'erreur.
 
### Liste et recherche d'artistes
- Affichage d'une liste d'artistes à partir d'une base de données ouverte.
- Fonctionnalité de recherche pour filtrer les artistes par nom.
- Belle interface utilisateur avec des images d'artistes et une liste interactive.
 
### Détails sur l'artiste
- Récupérer des informations détaillées sur les artistes, y compris des images et des cotes de popularité.
- Affiche une liste d'albums récupérés à partir de l'API Spotify.
- Permet aux utilisateurs d'écouter de la musique grâce à l'intégration de Spotify.
 
### Concerts et cartes
- Récupérer les concerts des artistes à partir d'API externes.
- Afficher les lieux de concerts sur une carte OpenStreetMap interactive.
- Afficher des marqueurs pour les lieux de concert avec des détails.
 
### Critiques et évaluations des utilisateurs
- Les utilisateurs peuvent attribuer des étoiles (1-5) aux artistes.
- Les utilisateurs peuvent laisser des commentaires sur les profils des artistes.
- Intégration de Firebase Firestore pour stocker et récupérer les commentaires.
- Mise à jour en direct des commentaires sans rafraîchir la page.
 
### Fonctionnalités supplémentaires
- Conception réactive pour de multiples plates-formes.
- Gestion optimisée des états à l'aide de Flutter BLoC.
- Gestion des erreurs et notifications conviviales.
 
## Installation
 
1. Clonez ce dépôt :
   ```sh
   git clone https://gitlab2.istic.univ-rennes1.fr/okonan/tp_flutter.git
   ```
2. Aller sur la branche projet :
   git branch -a
   git checkout projet
   git pull origin projet

3. Naviguez vers le répertoire du projet :
   ``sh
   cd opendatamusic
   ```
4. Installez les dépendances :
   ``sh
   flutter pub get
   ```
5. Exécutez l'application :
   ``sh
   flutter run
   ```
 
## Configuration
 
1. Configurez Firebase pour l'authentification et la base de données Firestore.
2. Configurer les identifiants de l'API Spotify.
3. Intégrer des API externes pour les concerts.
 
## Dépendances
 
- Flutter
- Firebase Auth & Firestore
- Flutter BLoC
- HTTP
- Flutter Map (OpenStreetMap)
- API Spotify
 
## Licence

OpenSource