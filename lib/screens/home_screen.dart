import 'package:flutter/material.dart';
import 'package:goal/models/models.dart';
import 'package:goal/theme/goal_theme.dart';
import 'package:goal/widgets/cards/match_card.dart';
import 'package:goal/widgets/buttons/goal_buttons.dart';

/// Écran d'accueil listant les matchs prédictifs
class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _showUpcoming = true;
  List<Match> _matches = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadMatches();
  }

  Future<void> _loadMatches() async {
    // Simulation du chargement
    await Future.delayed(const Duration(seconds: 1));
    setState(() {
      _matches = [
        Match(
          id: '1',
          homeTeam: 'Paris Saint-Germain',
          awayTeam: 'Marseille',
          homeTeamLogo: 'https://via.placeholder.com/48',
          awayTeamLogo: 'https://via.placeholder.com/48',
          startTime: DateTime.now().add(const Duration(days: 1)),
          league: 'Ligue 1',
          leagueBadge: 'https://via.placeholder.com/24',
          homeScore: null,
          awayScore: null,
          isLive: false,
          isCompleted: false,
          matchStatus: 'À venir',
          venue: 'Parc des Princes',
        ),
        Match(
          id: '2',
          homeTeam: 'Liverpool',
          awayTeam: 'Manchester City',
          homeTeamLogo: 'https://via.placeholder.com/48',
          awayTeamLogo: 'https://via.placeholder.com/48',
          startTime: DateTime.now().add(const Duration(days: 2)),
          league: 'Premier League',
          leagueBadge: 'https://via.placeholder.com/24',
          homeScore: null,
          awayScore: null,
          isLive: false,
          isCompleted: false,
          matchStatus: 'À venir',
          venue: 'Anfield',
        ),
        Match(
          id: '3',
          homeTeam: 'Real Madrid',
          awayTeam: 'Barcelona',
          homeTeamLogo: 'https://via.placeholder.com/48',
          awayTeamLogo: 'https://via.placeholder.com/48',
          startTime: DateTime.now().subtract(const Duration(days: 1)),
          league: 'La Liga',
          leagueBadge: 'https://via.placeholder.com/24',
          homeScore: 2,
          awayScore: 1,
          isLive: false,
          isCompleted: true,
          matchStatus: 'Terminé',
          venue: 'Santiago Bernabéu',
        ),
      ];
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('GOAL'),
        centerTitle: true,
        elevation: 0,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header Section
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(Spacing.lg),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          GoalTheme.primaryColor,
                          GoalTheme.primaryDark,
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Bienvenue!',
                          style:
                              Theme.of(context).textTheme.displaySmall?.copyWith(
                                    color: GoalTheme.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                        ),
                        const SizedBox(height: Spacing.sm),
                        Text(
                          'Prédisez les résultats des matchs',
                          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                color: GoalTheme.white.withOpacity(0.8),
                              ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: Spacing.lg),

                  // Toggle Buttons
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: Spacing.md),
                    child: Row(
                      children: [
                        Expanded(
                          child: GoalButton(
                            label: 'À venir',
                            onPressed: () {
                              setState(() {
                                _showUpcoming = true;
                              });
                            },
                            backgroundColor: _showUpcoming
                                ? GoalTheme.primaryColor
                                : GoalTheme.lightGrey,
                            foregroundColor: _showUpcoming
                                ? GoalTheme.white
                                : GoalTheme.textDark,
                          ),
                        ),
                        const SizedBox(width: Spacing.md),
                        Expanded(
                          child: GoalButton(
                            label: 'Résultats',
                            onPressed: () {
                              setState(() {
                                _showUpcoming = false;
                              });
                            },
                            backgroundColor: !_showUpcoming
                                ? GoalTheme.primaryColor
                                : GoalTheme.lightGrey,
                            foregroundColor: !_showUpcoming
                                ? GoalTheme.white
                                : GoalTheme.textDark,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: Spacing.lg),

                  // Matches List
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: _matches.length,
                    itemBuilder: (context, index) {
                      final match = _matches[index];
                      final shouldShow = _showUpcoming
                          ? !match.isCompleted
                          : match.isCompleted;

                      if (!shouldShow) return const SizedBox.shrink();

                      return MatchCard(
                        match: match,
                        onTap: () {
                          // Navigate to match detail
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                  'Détail de ${match.homeTeam} vs ${match.awayTeam}'),
                            ),
                          );
                        },
                      );
                    },
                  ),

                  const SizedBox(height: Spacing.lg),
                ],
              ),
            ),
    );
  }
}
