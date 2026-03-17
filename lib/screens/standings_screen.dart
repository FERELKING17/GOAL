import 'package:flutter/material.dart';
import 'package:goal/models/models.dart';
import 'package:goal/theme/goal_theme.dart';
import 'package:goal/widgets/cards/league_standing_card.dart';
import 'package:goal/widgets/inputs/goal_inputs.dart';

/// Écran affichant le classement des ligues
class StandingsScreen extends StatefulWidget {
  const StandingsScreen({Key? key}) : super(key: key);

  @override
  State<StandingsScreen> createState() => _StandingsScreenState();
}

class _StandingsScreenState extends State<StandingsScreen> {
  String _selectedLeague = 'Ligue 1';
  List<Team> _teams = [];
  bool _isLoading = true;
  TextEditingController _searchController = TextEditingController();

  final List<String> _leagues = [
    'Ligue 1',
    'Premier League',
    'La Liga',
    'Serie A',
    'Bundesliga'
  ];

  @override
  void initState() {
    super.initState();
    _loadTeams();
  }

  Future<void> _loadTeams() async {
    await Future.delayed(const Duration(seconds: 1));
    setState(() {
      _teams = [
        Team(
          id: '1',
          name: 'Paris Saint-Germain',
          logo: 'https://via.placeholder.com/32',
          country: 'France',
          gamesPlayed: 30,
          wins: 22,
          draws: 5,
          losses: 3,
          goalsFor: 72,
          goalsAgainst: 24,
          points: 71,
          position: 1,
        ),
        Team(
          id: '2',
          name: 'Marseille',
          logo: 'https://via.placeholder.com/32',
          country: 'France',
          gamesPlayed: 30,
          wins: 20,
          draws: 3,
          losses: 7,
          goalsFor: 65,
          goalsAgainst: 32,
          points: 63,
          position: 2,
        ),
        Team(
          id: '3',
          name: 'Monaco',
          logo: 'https://via.placeholder.com/32',
          country: 'France',
          gamesPlayed: 30,
          wins: 18,
          draws: 6,
          losses: 6,
          goalsFor: 58,
          goalsAgainst: 28,
          points: 60,
          position: 3,
        ),
      ];
      _isLoading = false;
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Classements'),
        centerTitle: true,
        elevation: 0,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Search Bar
                  Padding(
                    padding: const EdgeInsets.all(Spacing.md),
                    child: GoalSearchField(
                      controller: _searchController,
                      hintText: 'Rechercher une équipe...',
                      onChanged: (value) {
                        setState(() {});
                      },
                      onClear: () {
                        _searchController.clear();
                        setState(() {});
                      },
                    ),
                  ),

                  // League Tabs
                  SizedBox(
                    height: 50,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: Spacing.md),
                      itemCount: _leagues.length,
                      itemBuilder: (context, index) {
                        final league = _leagues[index];
                        final isSelected = league == _selectedLeague;

                        return Container(
                          margin: const EdgeInsets.only(right: Spacing.sm),
                          child: FilterChip(
                            label: Text(league),
                            selected: isSelected,
                            backgroundColor: GoalTheme.lightGrey,
                            selectedColor: GoalTheme.primaryColor,
                            labelStyle: Theme.of(context)
                                .textTheme
                                .titleSmall
                                ?.copyWith(
                                  color: isSelected
                                      ? GoalTheme.white
                                      : GoalTheme.textDark,
                                  fontWeight: FontWeight.w600,
                                ),
                            onSelected: (selected) {
                              setState(() {
                                _selectedLeague = league;
                              });
                            },
                          ),
                        );
                      },
                    ),
                  ),

                  const SizedBox(height: Spacing.lg),

                  // League Header Stats
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: Spacing.md),
                    child: Container(
                      padding: const EdgeInsets.all(Spacing.md),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            GoalTheme.primaryColor,
                            GoalTheme.primaryDark,
                          ],
                        ),
                        borderRadius: BorderRadius.circular(Radii.lg),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _selectedLeague,
                            style: Theme.of(context)
                                .textTheme
                                .headlineSmall
                                ?.copyWith(
                                  color: GoalTheme.white,
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                          const SizedBox(height: Spacing.md),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              _StatInfo(
                                label: 'Équipes',
                                value: '20',
                              ),
                              _StatInfo(
                                label: 'Journée',
                                value: '30/38',
                              ),
                              _StatInfo(
                                label: 'Mis à jour',
                                value: 'Aujourd\'hui',
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: Spacing.lg),

                  // Standings Table
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: Spacing.md),
                    child: Column(
                      children: [
                        // Table Header
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: Spacing.md,
                            vertical: Spacing.sm,
                          ),
                          child: Row(
                            children: [
                              const SizedBox(width: 32),
                              const SizedBox(width: Spacing.md),
                              const SizedBox(width: 32),
                              const SizedBox(width: Spacing.md),
                              Expanded(
                                flex: 2,
                                child: Text(
                                  'Equipe',
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodySmall
                                      ?.copyWith(
                                        fontWeight: FontWeight.bold,
                                        color: GoalTheme.textLight,
                                      ),
                                ),
                              ),
                              Expanded(
                                child: Center(
                                  child: Text(
                                    'W',
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodySmall
                                        ?.copyWith(
                                          fontWeight: FontWeight.bold,
                                          color: GoalTheme.textLight,
                                        ),
                                  ),
                                ),
                              ),
                              Expanded(
                                child: Center(
                                  child: Text(
                                    'D',
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodySmall
                                        ?.copyWith(
                                          fontWeight: FontWeight.bold,
                                          color: GoalTheme.textLight,
                                        ),
                                  ),
                                ),
                              ),
                              Expanded(
                                child: Center(
                                  child: Text(
                                    'L',
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodySmall
                                        ?.copyWith(
                                          fontWeight: FontWeight.bold,
                                          color: GoalTheme.textLight,
                                        ),
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: 50,
                                child: Center(
                                  child: Text(
                                    'Pts',
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodySmall
                                        ?.copyWith(
                                          fontWeight: FontWeight.bold,
                                          color: GoalTheme.textLight,
                                        ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Divider(),

                        // Teams List
                        ListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: _teams.length,
                          itemBuilder: (context, index) {
                            return LeagueStandingCard(
                              team: _teams[index],
                              onTap: () {
                                // Navigate to team detail
                              },
                            );
                          },
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: Spacing.lg),
                ],
              ),
            ),
    );
  }
}

class _StatInfo extends StatelessWidget {
  final String label;
  final String value;

  const _StatInfo({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: GoalTheme.white,
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: Spacing.xs),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: GoalTheme.white.withOpacity(0.7),
              ),
        ),
      ],
    );
  }
}
