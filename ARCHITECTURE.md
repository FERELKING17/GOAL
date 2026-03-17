# GOAL - Application de Prédiction de Résultats Footbal

## 🎯 Vue d'ensemble

GOAL est une application Flutter pour prédire les résultats des matchs de football. L'application suit une architecture clean avec une séparation stricte entre le design et la logique métier.

## 📁 Structure du Projet

```
lib/
├── main.dart                 # Point d'entrée principal
├── screens/                  # Écrans de l'application
│   ├── home_screen.dart
│   ├── explore_screen.dart
│   ├── standings_screen.dart
│   └── profile_screen.dart
├── widgets/
│   ├── buttons/             # Composants de boutons réutilisables
│   │   └── goal_buttons.dart
│   ├── cards/               # Composants de cartes réutilisables
│   │   ├── match_card.dart
│   │   └── league_standing_card.dart
│   ├── inputs/              # Composants de saisie réutilisables
│   │   └── goal_inputs.dart
│   └── common/              # Composants communs
├── models/                  # Modèles de données
│   └── models.dart
├── services/                # Services métier
│   ├── prediction_service.dart
│   └── match_service.dart
├── theme/                   # Thème et styles
│   └── goal_theme.dart
└── utils/                   # Utilitaires et extensions
    └── extensions.dart

```

## 🎨 Architecture Design

### Séparation Design/Logique

L'application maintient une séparation claire entre:

1. **Layer Présentation (Widgets)**
   - Composants visuels réutilisables
   - Écrans avec navigation
   - Pas de logique métier
   - Stateless par défaut

2. **Layer Métier (Services)**
   - PredictionService: Gestion des prédictions
   - MatchService: Gestion des matchs
   - TeamService: Gestion des équipes
   - Logique d'API et cache

3. **Layer Données (Models)**
   - Modèles immutables avec Equatable
   - Types de données structurées
   - Validation des données

### Design System (`GoalTheme`)

**Couleurs Principales:**
- Primary: `#1A73E8` (Bleu)
- Primary Dark: `#0D47A1`
- Primary Light: `#64B5F6`
- Accent Orange: `#FF6B35`
- Accent Green: `#00B894`
- Accent Red: `#E74C3C`

**Espacement:**
```dart
xs:  4px
sm:  8px
md:  16px
lg:  24px
xl:  32px
xxl: 48px
```

**Border Radius:**
```dart
xs:   4px
sm:   8px
md:   12px
lg:   16px
xl:   20px
full: 9999px
```

## 🧩 Composants Réutilisables

### Boutons
- `GoalButton`: Bouton principal avec loading
- `GoalSecondaryButton`: Bouton secondaire/outline
- `GoalFAB`: Bouton d'action flottant

### Cartes
- `MatchCard`: Affiche les infos d'un match
- `LeagueStandingCard`: Affiche le classement d'une équipe

### Entrées
- `GoalTextField`: Champ de texte personnalisé
- `GoalPasswordField`: Champ de mot de passe
- `GoalSearchField`: Champ de recherche

### Navigation
- `GoalNavigationBar`: Barre de navigation inférieure

## 📱 Écrans

### 1. Home Screen
- Liste des matchs à venir et résultats
- Toggle entre "À venir" et "Résultats"
- Cartes de match détaillées
- Navigation vers les détails

### 2. Explore Screen
- Recherche de matchs et équipes
- Sections "En tendance"
- Articles récents
- Découverte de nouvelles ligues

### 3. Standings Screen
- Classement par ligue
- Filtrage par ligue
- Stats détaillées des équipes
- Recherche d'équipe

### 4. Profile Screen
- Infos utilisateur
- Stats de prédictions (total, correctes, précision)
- Graphique de performance
- Paramètres et déconnexion

## 🔧 Services

### PredictionService
```dart
- createPrediction()      # Créer une prédiction
- getAllPredictions()     # Récupérer toutes
- getPredictionsByMatch() # Prédictions d'un match
- updatePredictionResult()# Mettre à jour le résultat
- getAccuracy()          # Calculer la précision
```

### MatchService
```dart
- getAllMatches()         # Tous les matchs
- getUpcomingMatches()    # À venir
- getCompletedMatches()   # Complétés
- getMatchesByLeague()    # Par ligue
- getLiveMatches()        # En direct
- getMatchById()         # Par ID
```

## 🎯 Flux de Données

```
Écrans (Stateful)
    ↓
Widget Tree (Composants réutilisables)
    ↓
Services (PredictionService, MatchService, etc.)
    ↓
API/Local Storage
```

## 🚀 Utilisation

### Initialiser l'app
```dart
void main() {
  runApp(const MyApp());
}
```

### Ajouter un nouveau composant
1. Créer dans `lib/widgets/`
2. Utiliser le theme via `GoalTheme`
3. Suivre les conventions de nommage

### Ajouter un nouveau service
1. Créer dans `lib/services/`
2. Implémenter le singleton pattern
3. Créer les méthodes CRUD

### Ajouter un nouvel écran
1. Créer dans `lib/screens/`
2. Hériter de `StatefulWidget`
3. Utiliser les composants réutilisables

## 📦 Dépendances Clés

- **provider**: State management
- **http/dio**: Appels API
- **hive**: Local storage
- **google_fonts**: Typographie
- **cached_network_image**: Cache d'images
- **intl**: Internationalisation

## 🎨 Pixel Perfect

Toutes les mesures sont définies en utilisant:
- `Spacing.*` pour le padding/margin
- `Radii.*` pour les border-radius
- `GoalTheme.*` pour les couleurs
- `Theme.of(context).textTheme` pour la typographie

## 🔒 Bonnes Pratiques

1. **Immutabilité**: Toutes les classes sont immuables
2. **Réutilisabilité**: Composants génériques et flexibles
3. **Séparation d'intérêts**: Un fichier = une responsabilité
4. **Nommage clair**: Formats descriptifs et cohérents
5. **Configuration centralisée**: Theme, constants, validations

## 📞 Support

Pour ajouter de nouvelles fonctionnalités:
1. Définir le modèle de données
2. Créer le service
3. Créer les composants UI
4. Intégrer dans l'écran
