# ⚽ GOAL - Application de Prédiction de Résultats de Football

Une application Flutter pour prédire les résultats des matchs de football en temps réel.

## ✨ Fonctionnalités

- 🏠 **Home Screen**: Liste des matchs à venir et résultats
- 🔍 **Explore**: Découvrez de nouvelles équipes et articles
- 📊 **Standings**: Consultez les classements des ligues
- 👤 **Profile**: Suivez vos statistiques de prédictions
- 🎯 **Prédictions**: Prédisez les résultats des matchs
- 📱 **Responsive**: Optimisé pour tous les appareils

## 🎨 Design

- Interface moderne et intuitive
- Pixel-perfect basées sur Figma
- Thème cohérent avec GoalTheme
- Animations fluides et agréables

## 🏗️ Architecture

L'application suit une architecture clean avec:
- **Séparation design/logique**: UI distincte de la logique métier
- **Composants réutilisables**: Widgets génériques et flexibles
- **Services métier**: Gestion centralisée des données
- **Modèles immuables**: Equatable pour les comparaisons

```
lib/
├── screens/       # Écrans de l'application
├── widgets/       # Composants réutilisables
├── models/        # Modèles de données
├── services/      # Logique métier
├── theme/         # Configuration du thème
└── utils/         # Utilitaires et extensions
```

## 🚀 Démarrage Rapide

### Prérequis
- Flutter 3.0+
- Dart 3.0+
- Android SDK / Xcode (selon la plateforme)

### Installation

```bash
# Cloner le repository
git clone <repository-url>
cd GOAL

# Installer les dépendances
flutter pub get

# Lancer l'application
flutter run
```

### Build Release

```bash
# Android
flutter build apk --release

# iOS
flutter build ios --release

# Web
flutter build web --release
```

## 📦 Dépendances Principales

- **provider**: Gestion d'état simple et performante
- **http/dio**: Appels API HTTP
- **hive**: Base de données locale
- **google_fonts**: Typographie moderne
- **cached_network_image**: Cache d'images
- **intl**: Internationalisation

## 🎯 Utilisation

### Ajouter une nouvelle prédiction

```dart
final predictionService = PredictionService();
await predictionService.createPrediction(
  matchId: '1',
  homeTeam: 'PSG',
  awayTeam: 'Marseille',
  predictedWinner: '1',
  confidence: 0.85,
);
```

### Récupérer les classements

```dart
final teamService = TeamService();
final standings = await teamService.getLeagueStandings('Ligue 1');
```

### Créer un bouton personnalisé

```dart
GoalButton(
  label: 'Prédire',
  onPressed: () {
    // Action
  },
  isFullWidth: true,
)
```

## 📄 Documentation

- [Architecture](./ARCHITECTURE.md) - Description détaillée de l'architecture
- [Design System](./lib/theme/goal_theme.dart) - Thème et styles
- [Modèles](./lib/models/models.dart) - Structures de données

## 🧪 Tests

```bash
# Exécuter tous les tests
flutter test

# Exécuter des tests spécifiques
flutter test test/screens/home_screen_test.dart

# Couverture de code
flutter test --coverage
```

## 📊 Gestion de l'État

L'application utilise **Provider** pour la gestion d'état:

```dart
// Écouter les changements
Consumer<MatchService>(
  builder: (context, matchService, _) {
    return FutureBuilder(
      future: matchService.getAllMatches(),
      builder: (context, snapshot) {
        if (snapshot.hasData) {
          return ListView(
            children: snapshot.data!.map((match) {
              return MatchCard(match: match);
            }).toList(),
          );
        }
        return const CircularProgressIndicator();
      },
    );
  },
)
```

## 🔐 Sécurité

- Validation des entrées utilisateur
- HTTPS pour tous les appels API
- Stockage sécurisé des tokens
- Pas de données sensibles en clair

## 📱 Appareils Supportés

- Android 5.0+ (API level 21+)
- iOS 11.0+
- Web (Chrome, Safari, Firefox)

## 🐛 Signaler un Bug

Créez une issue sur GitHub avec:
- Description du problème
- Étapes pour reproduire
- Logs et captures d'écran
- Environnement (device, OS, version Flutter)

## 💡 Suggestions d'Améliorations

Nous accueillons les pull requests! Avant de commencer:

1. Fork le repository
2. Créez une branche (`git checkout -b feature/AmazingFeature`)
3. Commitez vos changements (`git commit -m 'Add AmazingFeature'`)
4. Pushez à la branche (`git push origin feature/AmazingFeature`)
5. Ouvrez une Pull Request

## 📝 License

Ce projet est sous license MIT. Voir [LICENSE](./LICENSE) pour plus de détails.

## 📞 Contact

- Email: support@goal-app.com
- Twitter: [@goal_app](https://twitter.com/goal_app)
- Website: https://goal-app.com

## 🙏 Remerciements

Merci à tous les contributeurs et utilisateurs qui rendent GOAL possible!

---

**Faites vos prédictions. Gagnez ensemble. GOAL!** ⚽🎯