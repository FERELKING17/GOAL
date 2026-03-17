import 'package:intl/intl.dart';

/// Extensions pour les types intégrés
extension DateTimeExtensions on DateTime {
  /// Formater la date en format court
  String toShortDate() {
    return DateFormat('dd/MM/yyyy').format(this);
  }

  /// Formater la date et l'heure
  String toDateAndTime() {
    return DateFormat('dd MMM, HH:mm').format(this);
  }

  /// Formater l'heure uniquement
  String toTimeOnly() {
    return DateFormat('HH:mm').format(this);
  }

  /// Vérifier si la date est aujourd'hui
  bool isToday() {
    final now = DateTime.now();
    return year == now.year && month == now.month && day == now.day;
  }

  /// Vérifier si la date est demain
  bool isTomorrow() {
    final tomorrow = DateTime.now().add(const Duration(days: 1));
    return year == tomorrow.year && month == tomorrow.month && day == tomorrow.day;
  }

  /// Obtenir le nombre de jours jusqu'à cette date
  int daysUntil() {
    final now = DateTime.now();
    final difference = difference(now).inDays;
    return difference >= 0 ? difference : 0;
  }
}

extension StringExtensions on String {
  /// Capitaliser la première lettre
  String capitalize() {
    if (isEmpty) return this;
    return this[0].toUpperCase() + substring(1);
  }

  /// Verifier si c'est un email valide
  bool isValidEmail() {
    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );
    return emailRegex.hasMatch(this);
  }

  /// Abbrevier le texte avec des points
  String abbreviate(int maxLength) {
    if (length <= maxLength) return this;
    return '${substring(0, maxLength)}...';
  }
}

extension NumExtensions on num {
  /// Formater le nombre avec des décimales
  String toPercentage([int decimals = 1]) {
    return '${(this * 100).toStringAsFixed(decimals)}%';
  }

  /// Formater le nombre avec des séparateurs
  String formatWithSeparators() {
    return toString().replaceAllMapped(
      RegExp(r'(\d)(?=(\d{3})+(?!\d))'),
      (match) => '${match[1]} ',
    );
  }
}

/// Classe utilitaire pour les constantes d'application
class AppConstants {
  // API
  static const String baseUrl = 'https://api.example.com';
  static const Duration apiTimeout = Duration(seconds: 30);

  // Storage Keys
  static const String userPreferencesKey = 'user_preferences';
  static const String userDataKey = 'user_data';
  static const String predictionsKey = 'predictions';

  // App version
  static const String appVersion = '1.0.0';

  // Durations
  static const Duration shortAnimationDuration = Duration(milliseconds: 300);
  static const Duration mediumAnimationDuration = Duration(milliseconds: 500);
  static const Duration longAnimationDuration = Duration(milliseconds: 800);
}

/// Classe pour les validateurs de formulaire
class FormValidators {
  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'L\'email est requis';
    }
    if (!value.isValidEmail()) {
      return 'Veuillez entrer un email valide';
    }
    return null;
  }

  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Le mot de passe est requis';
    }
    if (value.length < 6) {
      return 'Le mot de passe doit contenir au moins 6 caractères';
    }
    return null;
  }

  static String? validateUsername(String? value) {
    if (value == null || value.isEmpty) {
      return 'Le nom d\'utilisateur est requis';
    }
    if (value.length < 3) {
      return 'Le nom d\'utilisateur doit contenir au moins 3 caractères';
    }
    return null;
  }

  static String? validateNotEmpty(String? value, String fieldName) {
    if (value == null || value.isEmpty) {
      return '$fieldName est requis';
    }
    return null;
  }
}
