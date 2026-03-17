# 📁 Structure du Projet GOAL

## Vue d'ensemble
```
GOAL/
├── lib/                          # Code applicatif Flutter
│   ├── main.dart                 # Point d'entrée (MyApp + MainScreen)
│   │
│   ├── screens/                  # Écrans de l'application
│   │   ├── index.dart            # Exports centralisés
│   │   ├── home_screen.dart      # Accueil - Matchs à venir
│   │   ├── explore_screen.dart   # Exploration - Articles & ligues
│   │   ├── standings_screen.dart # Classements des ligues
│   │   ├── profile_screen.dart   # Profil utilisateur
│   │   └── match_detail_screen.dart # Détails d'un match
│   │
│   ├── widgets/                  # Composants réutilisables
│   │   ├── buttons/
│   │   │   ├── index.dart
│   │   │   └── goal_buttons.dart        # GoalButton, GoalSecondaryButton, GoalFAB
│   │   ├── cards/
│   │   │   ├── index.dart
│   │   │   ├── match_card.dart          # Affichage d'un match
│   │   │   └── league_standing_card.dart # Position d'une équipe
│   │   ├── inputs/
│   │   │   ├── index.dart
│   │   │   └── goal_inputs.dart         # GoalTextField, GoalPasswordField, etc.
│   │   ├── common/               # Composants communs (à développer)
│   │   └── navigation/           # GoalNavigationBar (dans buttons)
│   │
│   ├── models/                   # Modèles de données immuables
│   │   └── models.dart           # Match, Team, Player, Article, Prediction, User
│   │
│   ├── services/                 # Logique métier & API
│   │   ├── index.dart
│   │   ├── prediction_service.dart # Gestion des prédictions
│   │   └── match_service.dart      # Gestion des matchs & équipes
│   │
│   ├── theme/                    # Design system
│   │   └── goal_theme.dart       # Couleurs, typographie, espacements
│   │
│   └── utils/                    # Utilitaires globaux
│       └── extensions.dart       # Extensions & validateurs
│
├── assets/                       # Assets de l'application
│   ├── images/                   # Images (PNG, JPG, SVG)
│   ├── icons/                    # Icônes personnalisées
│   └── fonts/                    # Polices (Poppins)
│
├── design/                       # Données Figma
│   ├── figma_full.json           # Fichier Figma complet
│   ├── root_screen.json          # Écrans détaillés
│   ├── screens_config.json       # Configuration parsed
│   ├── extract_screens.py        # Script de parsing
│   └── screens/                  # Écrans individuels (à générer)
│
├── test/                         # Tests unitaires & widget
│
├── pubspec.yaml                  # Dépendances Flutter
├── analysis_options.yaml         # Linter configuration
├── .gitignore                    # Git ignore rules
├── README.md                     # Guide utilisateur
├── ARCHITECTURE.md               # Documentation architecture
├── PROJECT_STRUCTURE.md          # Ce fichier
└── GETTING_STARTED.md            # Guide démarrage rapide

```

## 📱 Écrans & Navigation

### Structure de Navigation
```
MainScreen (PageView)
├── HomeScreen (Index 0)
│   └── Affiche matchs à venir & résultats
├── ExploreScreen (Index 1)
│   └── Découverte articles & ligues
├── StandingsScreen (Index 2)
│   └── Classements & équipes
└── ProfileScreen (Index 3)
    └── Profil utilisateur & stats

MatchDetailScreen (Navigation)
└── Détails d'un match avec prédictions
```

### GoalNavigationBar
- 4 tabs fixes
- Navigation fluide avec PageView
- Indicateur d'onglet actif

## 🎨 Design System (GoalTheme)

### Couleurs
- **Primary**: #1A73E8 (Bleu principal)
- **Primary Dark**: #0D47A1
- **Primary Light**: #64B5F6
- **Accent Orange**: #FF6B35
- **Accent Green**: #00B894
- **Accent Red**: #E74C3C

### Espacements (Spacing)
```
xs:  4px   - Micro espacements
sm:  8px   - Petits espacements
md:  16px  - Espacements standard
lg:  24px  - Grands espacements
xl:  32px  - Très grands espacements
xxl: 48px  - Espacements massifs
```

### Border Radius (Radii)
```
xs:   4px
sm:   8px
md:   12px
lg:   16px
xl:   20px
full: 9999px
```

### Typographie (TextTheme)
- **Display Large**: 32px, bold
- **Display Medium**: 28px, bold
- **Headline Small**: 20px, semi-bold
- **Title Large**: 18px, semi-bold
- **Title Medium**: 16px, medium
- **Body Large**: 16px, normal
- **Body Medium**: 14px, normal (texte gris)
- **Body Small**: 12px, normal (texte clair)

Toutes les fonts utilisent **Poppins** via Google Fonts

## 🧩 Composants Réutilisables

### Boutons (`widgets/buttons/goal_buttons.dart`)
```dart
GoalButton                    // Bouton principal
GoalSecondaryButton          // Bouton secondaire/outline
GoalFAB                      // Bouton action flottant
GoalNavigationBar            // Barre navigation inférieure
```

### Cartes (`widgets/cards/`)
```dart
MatchCard                    // Info match (score, équipes, ligue)
LeagueStandingCard          // Position équipe dans classement
```

### Entrées (`widgets/inputs/goal_inputs.dart`)
```dart
GoalTextField               // Champ texte customisé
GoalPasswordField          // Champ mot de passe
GoalSearchField            // Champ recherche
```

## 📊 Modèles de Données

```dart
Match              // Infos d'un match
Team               // Infos d'une équipe
Player             // Infos d'un joueur
Article            // Article actualité
Prediction         // Prédiction utilisateur
User               // Profil utilisateur
```

Tous les modèles:
- Sont **immuables** (const constructors)
- Utilisent **Equatable** pour les comparaisons
- Ont des propriétés calculées (ex: `Team.goalDifference`)

## 🔧 Services (Business Logic)

### PredictionService (Singleton)
```dart
createPrediction()         // Créer prédiction
getAllPredictions()        // Récupérer toutes
getPredictionsByMatch()    // Prédictions d'un match
updatePredictionResult()   // Marquer correcte/incorrecte
getAccuracy()             // Calculer précision
```

### MatchService (Singleton)
```dart
getAllMatches()           // Tous matchs
getUpcomingMatches()      // À venir
getCompletedMatches()     // Complétés
getMatchesByLeague()      // Par ligue
getLiveMatches()          // En direct
getMatchById()            // Par ID
```

### TeamService (Singleton)
```dart
getAllTeams()             // Toutes équipes
getLeagueStandings()      // Classement ligue
getTeamById()             // Par ID
searchTeams()             // Recherche
```

## 📚 Utilitaires

### Extensions (`utils/extensions.dart`)

**DateTimeExtensions**
```dart
toShortDate()              // Format court (dd/MM/yyyy)
toDateAndTime()            // Format complet
toTimeOnly()               // Heure seulement
isToday()                  // Vérifier si aujourd'hui
daysUntil()                // Jours jusqu'à cette date
```

**StringExtensions**
```dart
capitalize()               // Première lettre majuscule
isValidEmail()            // Validation email
abbreviate()              // Texte raccourci
```

**NumExtensions**
```dart
toPercentage()            // Format pourcentage
formatWithSeparators()    // Séparateurs de milliers
```

**FormValidators**
```dart
validateEmail()           // Validation email
validatePassword()        // Validation mot de passe
validateUsername()        // Validation nom utilisateur
validateNotEmpty()        // Non vide
```

## 🎯 Flow de Données

```
┌─────────────┐
│ Écrans UI   │ (Stateful widgets)
└──────┬──────┘
       │ Affiche & Appelle
       ↓
┌─────────────────────────────┐
│ Composants Réutilisables    │ (Stateless widgets)
└──────┬──────────────────────┘
       │ Utilise
       ↓
┌──────────────────────────────┐
│ Services (Business Logic)   │ (Singletons)
└──────┬───────────────────────┘
       │ Récupère/Cache
       ↓
┌──────────────────────────────┐
│ API / Local Storage         │
└──────────────────────────────┘
```

## 🔄 Dépendances Clés

```yaml
flutter:              # Framework
provider:             # State management
http/dio:             # Appels API
hive:                 # Local storage (NoSQL)
google_fonts:         # Polices web
cached_network_image: # Cache images
intl:                 # Date/time formatting
equatable:            # Comparaison égalité
animations:           # Transitions fluides
```

## ✅ Conventions de Code

1. **Nommage**
   - Classes: `PascalCase` (HomeScreen)
   - Variables/fonctions: `camelCase` (homeScreen)
   - Constants: `camelCase` (screenPadding)
   - Fichiers: `snake_case` (home_screen.dart)

2. **Immutabilité**
   - Todas as classes são finais ou const
   - Propriétés sont final
   - Usar Equatable para comparaisons

3. **Organisaton**
   - Un fichier = une responsabilité
   - Exports centralisés avec index.dart
   - Imports relatifs pour le projet

4. **Widgets**
   - Préférer Stateless
   - Extraire les sous-widgets si >200 lignes
   - Éviter la logique complexe dans build()

## 🚀 Prochaines Étapes

1. **Authentication** - Implémenter login/signup
2. **API Integration** - Connecter à une API réelle
3. **State Management** - Ajouter Provider pour les services
4. **Notifications** - Push notifications pour matchs
5. **Analytics** - Suivi des événements utilisateur
6. **Offline Mode** - Fonctionnement hors ligne
7. **Tests** - Tests unitaires & widget tests

## 📞 Support

Pour plus d'infos:
- 📖 Voir ARCHITECTURE.md pour les détails d'architecture
- 🎨 Voir lib/theme/goal_theme.dart pour le design system
- 🚀 Voir GETTING_STARTED.md pour les étapes installation
