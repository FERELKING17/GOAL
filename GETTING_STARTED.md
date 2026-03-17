# 🚀 Guide de Démarrage Rapide - GOAL

Bienvenue dans GOAL! Ce guide vous aidera à démarrer rapidement le développement.

## ✅ Prérequis

Avant de commencer, assurez-vous d'avoir installé:

- **Flutter 3.0+**: [Installation Guide](https://flutter.dev/docs/get-started/install)
- **Dart 3.0+**: Inclus dans Flutter
- **Git**: Pour le contrôle de version
- **Un éditeur**: VS Code, Android Studio, ou IntelliJ IDEA

Vérifiez l'installation:
```bash
flutter --version
dart --version
git --version
```

## 📦 Installation du Projet

### 1. Cloner le repository
```bash
git clone https://github.com/your-repo/goal.git
cd goal
```

### 2. Installer les dépendances
```bash
flutter pub get
```

### 3. Générer les fichiers (si nécessaire)
```bash
flutter pub run build_runner build
```

### 4. Lancer l'application
```bash
# Sur un appareil/émulateur Android
flutter run

# Sur un simulateur iOS
flutter run -d iPhone

# Sur le navigateur
flutter run -d chrome

# Avec verbose logs
flutter run -v
```

## 🎯 Premier Pas

### Comprendre la Structure

```
lib/
├── main.dart           # Point d'entrée - lance MyApp
├── screens/            # Écrans principaux
├── widgets/            # Composants réutilisables
├── models/             # Modèles de données
├── services/           # Logique métier
├── theme/              # Design system
└── utils/              # Extensions et utilitaires
```

### Fichiers Importants à Connaître

1. **lib/main.dart**
   - Contient `MyApp` et `MainScreen`
   - Gère la navigation entre les 4 écrans

2. **lib/theme/goal_theme.dart**
   - Définit les couleurs, espacements, typographie
   - À utiliser pour tout le design

3. **lib/models/models.dart**
   - Modèles de données (Match, Team, User, etc.)
   - Immutables avec Equatable

4. **lib/services/**
   - Services métier (PredictionService, MatchService)
   - À utiliser pour la logique

## 💻 Workflow de Développement

### 1. Ajouter un Nouvel Écran

**Exemple**: Créer un écran de Login

```dart
// lib/screens/login_screen.dart

import 'package:flutter/material.dart';
import 'package:goal/theme/goal_theme.dart';
import 'package:goal/widgets/buttons/goal_buttons.dart';
import 'package:goal/widgets/inputs/goal_inputs.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _handleLogin() async {
    setState(() => _isLoading = true);
    // TODO: Implémenter la logique de login
    await Future.delayed(const Duration(seconds: 2));
    setState(() => _isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(Spacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            GoalTextField(
              label: 'Email',
              hintText: 'user@example.com',
              controller: _emailController,
              prefixIcon: Icons.email_outlined,
            ),
            const SizedBox(height: Spacing.lg),
            GoalPasswordField(
              label: 'Password',
              hintText: 'Enter password',
              controller: _passwordController,
            ),
            const SizedBox(height: Spacing.lg),
            GoalButton(
              label: 'Se connecter',
              onPressed: _handleLogin,
              isLoading: _isLoading,
            ),
          ],
        ),
      ),
    );
  }
}
```

### 2. Créer un Composant Réutilisable

**Exemple**: Créer une carte de ligue

```dart
// lib/widgets/cards/league_card.dart

import 'package:flutter/material.dart';
import 'package:goal/theme/goal_theme.dart';

class LeagueCard extends StatelessWidget {
  final String leagueName;
  final String leagueLogo;
  final String countryFlag;
  final VoidCallback? onTap;

  const LeagueCard({
    Key? key,
    required this.leagueName,
    required this.leagueLogo,
    required this.countryFlag,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(Spacing.md),
          child: Row(
            children: [
              Image.network(
                leagueLogo,
                width: 48,
                height: 48,
              ),
              const SizedBox(width: Spacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      leagueName,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    Text(
                      countryFlag,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward_ios),
            ],
          ),
        ),
      ),
    );
  }
}
```

### 3. Créer un Service

**Exemple**: Créer un service pour les articles

```dart
// lib/services/article_service.dart

import 'package:goal/models/models.dart';

class ArticleService {
  static final ArticleService _instance = ArticleService._internal();

  factory ArticleService() => _instance;
  ArticleService._internal();

  final List<Article> _articles = [];

  Future<List<Article>> getAllArticles() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return _articles;
  }

  Future<Article?> getArticleById(String id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    try {
      return _articles.firstWhere((a) => a.id == id);
    } catch (e) {
      return null;
    }
  }

  Future<void> addArticle(Article article) async {
    await Future.delayed(const Duration(milliseconds: 300));
    _articles.add(article);
  }
}
```

## 🔄 Gestion des États

L'application utilise les patterns suivants:

### 1. Local State (Stateful Widget)
```dart
// Pour l'état des écrans et widgets
class MyScreen extends StatefulWidget {
  @override
  State<MyScreen> createState() => _MyScreenState();
}

class _MyScreenState extends State<MyScreen> {
  int _counter = 0;

  @override
  Widget build(BuildContext context) {
    return Text('Counter: $_counter');
  }
}
```

### 2. Services (Business Logic)
```dart
// Pour la logique métier partagée
final matchService = MatchService();
final matches = await matchService.getAllMatches();
```

### 3. Provider (À ajouter)
```dart
// Pour la gestion d'état globale
ChangeNotifierProvider(
  create: (_) => MatchProvider(),
  child: MyApp(),
)
```

## 🧪 Tests

### Tests Unitaires

```bash
# Exécuter tous les tests
flutter test

# Exécuter un fichier spécifique
flutter test test/models/match_test.dart

# Avec couverture
flutter test --coverage
```

### Tests Widget

```dart
// test/widgets/match_card_test.dart

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:goal/models/models.dart';
import 'package:goal/widgets/cards/match_card.dart';

void main() {
  testWidgets('MatchCard displays correct match info', (WidgetTester tester) async {
    final match = Match(
      id: '1',
      homeTeam: 'PSG',
      awayTeam: 'Marseille',
      // ... autres propriétés
    );

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: MatchCard(match: match),
        ),
      ),
    );

    expect(find.text('PSG'), findsOneWidget);
    expect(find.text('Marseille'), findsOneWidget);
  });
}
```

## 🎨 Utiliser le Design System

### Couleurs

```dart
// Toujours utiliser GoalTheme
Container(
  color: GoalTheme.primaryColor,      // #1A73E8
  child: Text(
    'Hello',
    style: TextStyle(color: GoalTheme.white),
  ),
)
```

### Espacements

```dart
// Utiliser Spacing pour la cohérence
Padding(
  padding: const EdgeInsets.all(Spacing.md),  // 16px
  child: Column(
    children: [
      Text('Title'),
      SizedBox(height: Spacing.md),  // 16px
      Text('Subtitle'),
    ],
  ),
)
```

### Typographie

```dart
// Utiliser le TextTheme du contexte
Text(
  'Heading',
  style: Theme.of(context).textTheme.headlineSmall,
)

Text(
  'Body text',
  style: Theme.of(context).textTheme.bodyMedium,
)
```

## 🐛 Debugging

### Logs
```dart
// Utiliser print avec contexte
print('DEBUG: Matchs chargés: ${matches.length}');
debugPrint('Error: $error');
```

### Flutter DevTools
```bash
flutter pub global activate devtools
devtools

# Puis ouvrir dans le navigateur
```

### Hot Reload
```bash
# Pendant que flutter run est actif:
# Appuyer R pour hot reload
# Appuyer Shift+R pour hot restart
```

## 📦 Build & Release

### Debug Build
```bash
flutter build debug
```

### Release APK (Android)
```bash
flutter build apk --release
```

### Release IPA (iOS)
```bash
flutter build ios --release
```

### Web
```bash
flutter build web --release
```

## 🚨 Résoudre les Problèmes

### Erreur: "Gradle sync failed"
```bash
flutter clean
flutter pub get
flutter run
```

### Erreur: "Null check operator used on a null value"
```dart
// Utiliser null coalescing ou null-aware operators
final name = user?.name ?? 'Unknown';
```

### Erreur: "Hot reload failed"
```bash
# Appuyer Shift+R pour hot restart
# Ou redémarrer avec flutter run
```

## 📚 Ressources Supplémentaires

- **Flutter Docs**: https://flutter.dev/docs
- **Dart Docs**: https://dart.dev/guides
- **Material Design**: https://material.io/design
- **ARCHITECTURE.md**: Documentation de l'architecture
- **PROJECT_STRUCTURE.md**: Structure complète du projet

## 💡 Conseils de Développement

1. **Respectez les conventions**
   - Suivez le nommage du projet
   - Utilisez le design system
   - Gardez les fichiers petits (<200 lignes)

2. **Testez régulièrement**
   - Écrivez des tests pour les modèles
   - Testez les widgets importants
   - Vérifiez les performances

3. **Documentez le code**
   - Ajoutez des commentaires pour les logiques complexes
   - Documentez les APIs publiques
   - Gardez le README à jour

4. **Pratiquez la séparation des responsabilités**
   - Logique dans les services
   - UI dans les widgets
   - Données dans les modèles

## 🚀 Prochaines Étapes

1. Lire [ARCHITECTURE.md](./ARCHITECTURE.md) pour comprendre la structure
2. Lire [PROJECT_STRUCTURE.md](./PROJECT_STRUCTURE.md) pour les détails
3. Explorer les écrans existants pour les patterns
4. Commencer à ajouter de nouvelles fonctionnalités!

---

**Bon développement! 🎉**

Avez-vous des questions? Consultez la documentation ou ouvrez une issue sur GitHub.
