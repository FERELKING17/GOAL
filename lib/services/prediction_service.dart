import 'package:goal/models/models.dart';

/// Service pour gérer les prédictions
class PredictionService {
  static final PredictionService _instance = PredictionService._internal();

  factory PredictionService() {
    return _instance;
  }

  PredictionService._internal();

  // Mock data
  final List<Prediction> _predictions = [];

  /// Créer une nouvelle prédiction
  Future<Prediction> createPrediction({
    required String matchId,
    required String homeTeam,
    required String awayTeam,
    required String predictedWinner,
    required double confidence,
    String? prediction,
  }) async {
    // Simulated API call
    await Future.delayed(const Duration(milliseconds: 500));

    final newPrediction = Prediction(
      id: DateTime.now().toString(),
      matchId: matchId,
      homeTeam: homeTeam,
      awayTeam: awayTeam,
      predictedWinner: predictedWinner,
      confidence: confidence,
      prediction: prediction,
      createdAt: DateTime.now(),
    );

    _predictions.add(newPrediction);
    return newPrediction;
  }

  /// Récupérer toutes les prédictions
  Future<List<Prediction>> getAllPredictions() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _predictions;
  }

  /// Récupérer les prédictions d'un match
  Future<List<Prediction>> getPredictionsByMatch(String matchId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _predictions.where((p) => p.matchId == matchId).toList();
  }

  /// Mettre à jour le résultat d'une prédiction
  Future<void> updatePredictionResult(
    String predictionId,
    bool isCorrect,
  ) async {
    await Future.delayed(const Duration(milliseconds: 300));

    final index = _predictions.indexWhere((p) => p.id == predictionId);
    if (index != -1) {
      final prediction = _predictions[index];
      _predictions[index] = Prediction(
        id: prediction.id,
        matchId: prediction.matchId,
        homeTeam: prediction.homeTeam,
        awayTeam: prediction.awayTeam,
        predictedWinner: prediction.predictedWinner,
        confidence: prediction.confidence,
        prediction: prediction.prediction,
        createdAt: prediction.createdAt,
        isCorrect: isCorrect,
      );
    }
  }

  /// Calculer la précision des prédictions
  Future<double> getAccuracy() async {
    await Future.delayed(const Duration(milliseconds: 300));

    if (_predictions.isEmpty) return 0;

    final completedPredictions =
        _predictions.where((p) => p.isCorrect != null).toList();
    if (completedPredictions.isEmpty) return 0;

    final correctCount =
        completedPredictions.where((p) => p.isCorrect == true).length;
    return correctCount / completedPredictions.length;
  }
}
