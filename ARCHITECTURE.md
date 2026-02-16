# 🏗️ Architecture du Projet EtudiantSN

## Vue d'ensemble

Ce projet Flutter suit une **architecture en couches** (layered architecture) qui sépare clairement les responsabilités et facilite l'intégration future d'un backend.

## Structure des dossiers

```
lib/
├── main.dart                    # Point d'entrée de l'application
│
├── core/                        # 🔧 Configuration et utilitaires globaux
│   ├── constants/
│   │   ├── app_colors.dart      # Palette de couleurs centralisée
│   │   ├── app_text_styles.dart  # Styles de texte réutilisables
│   │   ├── api_constants.dart    # URLs et endpoints de l'API
│   │   └── constants.dart        # Barrel export
│   ├── theme/
│   │   ├── app_theme.dart        # Thème Material global
│   │   └── theme.dart            # Barrel export
│   └── utils/
│       ├── app_utils.dart        # Helpers (appels tél, emails, URLs)
│       └── utils.dart            # Barrel export
│
├── models/                      # 📦 Classes de données (Data Models)
│   ├── emergency_number.dart     # Numéros d'urgence
│   ├── association_member.dart   # Membres ASEETS
│   ├── school.dart               # École, Département, Programme, Contact
│   ├── housing_listing.dart      # Annonces de logement
│   ├── reading_club.dart         # Clubs de lecture, Participants, Sessions
│   ├── library_models.dart       # Documents, Romans, Bibliothèques
│   └── models.dart               # Barrel export
│
├── data/                        # 💾 Sources de données
│   └── local/
│       ├── compass_data.dart     # Données locales (mock data)
│       └── local_data.dart       # Barrel export
│
├── services/                    # 🌐 Couche réseau (API)
│   ├── api_service.dart          # Client HTTP générique (GET, POST, etc.)
│   └── services.dart             # Barrel export
│
└── screens/                     # 🎨 Interface utilisateur (UI)
    ├── main_screen.dart          # Navigation principale (bottom nav)
    ├── activities_screen.dart    # Onglet Activités
    ├── schools_screen.dart       # Onglet Écoles
    ├── school_detail_screen.dart # Détail d'une école
    ├── library_screen.dart       # Onglet Bibliothèque
    ├── reading_screen.dart       # Onglet Lecture
    ├── housing_screen.dart       # Onglet Logement
    └── compass_screen.dart       # Onglet Boussole
```

## Couches et responsabilités

### 1. `core/` — Configuration globale
- **constants/** : Couleurs, styles de texte, URLs API. Modifier ici pour changer le thème partout.
- **theme/** : Configuration du ThemeData Material. Prêt pour le dark mode.
- **utils/** : Fonctions utilitaires réutilisables (appels téléphone, emails, etc.).

### 2. `models/` — Modèles de données
Chaque modèle inclut :
- **`fromJson()`** : Désérialisation JSON → Objet Dart (pour le backend)
- **`toJson()`** : Sérialisation Objet Dart → JSON (pour envoyer au backend)
- **`id` optionnel** : Prêt pour les identifiants de base de données

### 3. `data/local/` — Données locales (Mock Data)
- Contient les données statiques utilisées quand le backend n'est pas encore connecté.
- **Quand le backend sera prêt** : remplacer ces fichiers par des appels API.

### 4. `services/` — Couche réseau
- **`ApiService`** : Client HTTP complet avec gestion d'erreurs, headers, et authentification.
- **Prêt pour** : GET, POST, PUT, DELETE avec Bearer Token.

### 5. `screens/` — Interface utilisateur
- Chaque écran ne contient que du code UI (widgets Flutter).
- Les données viennent des modèles et des services.

## 🔌 Guide d'intégration backend

### Étape 1 : Configurer l'URL de l'API
```dart
// lib/core/constants/api_constants.dart
static const String baseUrl = 'https://votre-api.com/api/v1';
```

### Étape 2 : Créer un Repository
```dart
// lib/repositories/school_repository.dart
class SchoolRepository {
  final ApiService _api;
  
  SchoolRepository(this._api);
  
  Future<List<School>> getSchools() async {
    final response = await _api.get(ApiConstants.schools);
    return (response['data'] as List)
        .map((json) => School.fromJson(json))
        .toList();
  }
}
```

### Étape 3 : Utiliser dans un écran
```dart
// Dans schools_screen.dart
final repo = SchoolRepository(ApiService(useLocalData: false));
final schools = await repo.getSchools();
```

### Étape 4 (optionnel) : Ajouter un state management
Pour une gestion d'état plus avancée, intégrer :
- **Provider** (simple, intégré à Flutter)
- **Riverpod** (plus moderne)
- **BLoC** (architecture événementielle)

## Conventions de code

| Règle | Exemple |
|-------|---------|
| Fichiers en snake_case | `school_detail_screen.dart` |
| Classes en PascalCase | `SchoolDetailScreen` |
| Variables privées avec _ | `_selectedIndex` |
| Barrels pour les exports | `models.dart`, `services.dart` |
| Commentaires en français | `/// Numéros d'urgence` |
