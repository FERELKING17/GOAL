import 'package:goal/models/models.dart';

/// Service pour gérer les matchs
class MatchService {
  static final MatchService _instance = MatchService._internal();

  factory MatchService() {
    return _instance;
  }

  MatchService._internal();

  final List<Match> _matches = [];

  /// Récupérer tous les matchs
  Future<List<Match>> getAllMatches() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return _matches;
  }

  /// Récupérer les matchs à venir
  Future<List<Match>> getUpcomingMatches() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _matches.where((m) => !m.isCompleted).toList();
  }

  /// Récupérer les matchs complétés
  Future<List<Match>> getCompletedMatches() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _matches.where((m) => m.isCompleted).toList();
  }

  /// Récupérer les matchs par ligue
  Future<List<Match>> getMatchesByLeague(String league) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _matches.where((m) => m.league == league).toList();
  }

  /// Récupérer un match par ID
  Future<Match?> getMatchById(String id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    try {
      return _matches.firstWhere((m) => m.id == id);
    } catch (e) {
      return null;
    }
  }

  /// Récupérer les matchs en direct
  Future<List<Match>> getLiveMatches() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _matches.where((m) => m.isLive).toList();
  }

  /// Ajouter un match
  Future<void> addMatch(Match match) async {
    await Future.delayed(const Duration(milliseconds: 300));
    _matches.add(match);
  }

  /// Mettre à jour un match
  Future<void> updateMatch(Match match) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final index = _matches.indexWhere((m) => m.id == match.id);
    if (index != -1) {
      _matches[index] = match;
    }
  }
}

/// Service pour gérer les équipes
class TeamService {
  static final TeamService _instance = TeamService._internal();

  factory TeamService() {
    return _instance;
  }

  TeamService._internal();

  final List<Team> _teams = [];

  /// Récupérer tous les équipes
  Future<List<Team>> getAllTeams() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return _teams;
  }

  /// Récupérer les équipes d'une ligue avec classement
  Future<List<Team>> getLeagueStandings(String league) async {
    await Future.delayed(const Duration(milliseconds: 300));
    // In real app, filter by league
    final sorted = List<Team>.from(_teams)
      ..sort((a, b) => b.points.compareTo(a.points));
    return sorted;
  }

  /// Récupérer une équipe par ID
  Future<Team?> getTeamById(String id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    try {
      return _teams.firstWhere((t) => t.id == id);
    } catch (e) {
      return null;
    }
  }

  /// Rechercher des équipes
  Future<List<Team>> searchTeams(String query) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _teams
        .where((t) => t.name.toLowerCase().contains(query.toLowerCase()))
        .toList();
  }

  /// Ajouter une équipe
  Future<void> addTeam(Team team) async {
    await Future.delayed(const Duration(milliseconds: 300));
    _teams.add(team);
  }

  /// Mettre à jour une équipe
  Future<void> updateTeam(Team team) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final index = _teams.indexWhere((t) => t.id == team.id);
    if (index != -1) {
      _teams[index] = team;
    }
  }
}
