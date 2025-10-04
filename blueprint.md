
# Blueprint de l'Application Flutter

## Vue d'ensemble

Cette application est une application Flutter mobile qui utilise Firebase pour l'authentification des utilisateurs et la gestion des données. Elle offre des fonctionnalités d'inscription, de connexion et de navigation de base.

## Fonctionnalités Implémentées

*   **Authentification des Utilisateurs**:
    *   Inscription avec email et mot de passe via Firebase Authentication.
    *   Connexion avec email et mot de passe via Firebase Authentication.
    *   Déconnexion.
*   **Base de Données (Firestore)**:
    *   Création d'un document utilisateur dans la collection `users` lors de l'inscription, contenant l'UID et l'email de l'utilisateur.
*   **Navigation**:
    *   Utilisation de `go_router` pour la navigation déclarative.
    *   Redirection automatique vers l'écran de connexion si l'utilisateur n'est pas authentifié.
    *   Navigation par onglets (BottomNavigationBar) avec trois écrans : Accueil, Profil et Juridique.
*   **Structure du Projet**:
    *   Fournisseur d'authentification (`AuthProvider`) pour gérer la logique métier liée à l'authentification.
    *   Écrans séparés pour l'authentification, l'accueil, le profil et les informations juridiques.
    *   Configuration centralisée du routeur de l'application.

## Plan d'Action Actuel

Je vais maintenant procéder à une revue complète du code pour m'assurer que toutes les fonctionnalités sont correctement implémentées et fonctionnent comme prévu. Je vais vérifier les points suivants :

1.  **Dépendances du Projet** : S'assurer que `firebase_core`, `firebase_auth`, `cloud_firestore`, `go_router` et `provider` sont correctement configurés dans `pubspec.yaml`.
2.  **Initialisation de Firebase** : Vérifier que `main.dart` initialise Firebase correctement.
3.  **Logique d'Authentification** : Examiner `auth_provider.dart` pour valider la logique d'inscription, de connexion et de création de documents utilisateur.
4.  **Configuration de la Navigation** : Revoir `app_router.dart` pour confirmer que les redirections et les routes de navigation sont correctement configurées.
5.  **Interface Utilisateur** : Inspecter les écrans pour s'assurer qu'ils sont fonctionnels et conformes aux exigences.
