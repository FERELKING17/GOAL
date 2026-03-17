import 'package:equatable/equatable.dart';

class Match extends Equatable {
  final String id;
  final String homeTeam;
  final String awayTeam;
  final String homeTeamLogo;
  final String awayTeamLogo;
  final DateTime startTime;
  final String league;
  final String leagueBadge;
  final int? homeScore;
  final int? awayScore;
  final bool isLive;
  final bool isCompleted;
  final String matchStatus;
  final String venue;

  const Match({
    required this.id,
    required this.homeTeam,
    required this.awayTeam,
    required this.homeTeamLogo,
    required this.awayTeamLogo,
    required this.startTime,
    required this.league,
    required this.leagueBadge,
    this.homeScore,
    this.awayScore,
    required this.isLive,
    required this.isCompleted,
    required this.matchStatus,
    required this.venue,
  });

  @override
  List<Object?> get props => [
        id,
        homeTeam,
        awayTeam,
        homeTeamLogo,
        awayTeamLogo,
        startTime,
        league,
        leagueBadge,
        homeScore,
        awayScore,
        isLive,
        isCompleted,
        matchStatus,
        venue,
      ];
}

class Team extends Equatable {
  final String id;
  final String name;
  final String logo;
  final String country;
  final int gamesPlayed;
  final int wins;
  final int draws;
  final int losses;
  final int goalsFor;
  final int goalsAgainst;
  final int points;
  final int position;

  const Team({
    required this.id,
    required this.name,
    required this.logo,
    required this.country,
    required this.gamesPlayed,
    required this.wins,
    required this.draws,
    required this.losses,
    required this.goalsFor,
    required this.goalsAgainst,
    required this.points,
    required this.position,
  });

  int get goalDifference => goalsFor - goalsAgainst;

  @override
  List<Object?> get props => [
        id,
        name,
        logo,
        country,
        gamesPlayed,
        wins,
        draws,
        losses,
        goalsFor,
        goalsAgainst,
        points,
        position,
      ];
}

class Player extends Equatable {
  final String id;
  final String name;
  final String? photo;
  final String position;
  final int number;
  final String team;
  final String nationality;
  final int age;

  const Player({
    required this.id,
    required this.name,
    this.photo,
    required this.position,
    required this.number,
    required this.team,
    required this.nationality,
    required this.age,
  });

  @override
  List<Object?> get props => [
        id,
        name,
        photo,
        position,
        number,
        team,
        nationality,
        age,
      ];
}

class Article extends Equatable {
  final String id;
  final String title;
  final String description;
  final String content;
  final String? imageUrl;
  final String author;
  final DateTime publishedAt;
  final List<String> tags;

  const Article({
    required this.id,
    required this.title,
    required this.description,
    required this.content,
    this.imageUrl,
    required this.author,
    required this.publishedAt,
    required this.tags,
  });

  @override
  List<Object?> get props => [
        id,
        title,
        description,
        content,
        imageUrl,
        author,
        publishedAt,
        tags,
      ];
}

class Prediction extends Equatable {
  final String id;
  final String matchId;
  final String homeTeam;
  final String awayTeam;
  final String predictedWinner;
  final double confidence;
  final String? prediction; // 1X2, Over/Under, etc.
  final DateTime createdAt;
  final bool? isCorrect;

  const Prediction({
    required this.id,
    required this.matchId,
    required this.homeTeam,
    required this.awayTeam,
    required this.predictedWinner,
    required this.confidence,
    this.prediction,
    required this.createdAt,
    this.isCorrect,
  });

  @override
  List<Object?> get props => [
        id,
        matchId,
        homeTeam,
        awayTeam,
        predictedWinner,
        confidence,
        prediction,
        createdAt,
        isCorrect,
      ];
}

class User extends Equatable {
  final String id;
  final String email;
  final String? displayName;
  final String? photoUrl;
  final int predictions;
  final int correctPredictions;
  final DateTime joinedAt;

  const User({
    required this.id,
    required this.email,
    this.displayName,
    this.photoUrl,
    required this.predictions,
    required this.correctPredictions,
    required this.joinedAt,
  });

  double get accuracy => predictions > 0 ? (correctPredictions / predictions) : 0;

  @override
  List<Object?> get props => [
        id,
        email,
        displayName,
        photoUrl,
        predictions,
        correctPredictions,
        joinedAt,
      ];
}
