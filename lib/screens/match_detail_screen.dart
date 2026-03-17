import 'package:flutter/material.dart';
import 'package:goal/models/models.dart';
import 'package:goal/theme/goal_theme.dart';
import 'package:goal/widgets/cards/match_card.dart';
import 'package:goal/widgets/buttons/goal_buttons.dart';
import 'package:goal/widgets/inputs/goal_inputs.dart';

/// Écran de détail d'un match
class MatchDetailScreen extends StatefulWidget {
  final String matchId;

  const MatchDetailScreen({
    Key? key,
    required this.matchId,
  }) : super(key: key);

  @override
  State<MatchDetailScreen> createState() => _MatchDetailScreenState();
}

class _MatchDetailScreenState extends State<MatchDetailScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  bool _isLoading = true;
  late Match _match;
  String? _userPrediction;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _loadMatchDetail();
  }

  Future<void> _loadMatchDetail() async {
    await Future.delayed(const Duration(seconds: 1));
    setState(() {
      _match = Match(
        id: widget.matchId,
        homeTeam: 'Paris Saint-Germain',
        awayTeam: 'Marseille',
        homeTeamLogo: 'https://via.placeholder.com/100',
        awayTeamLogo: 'https://via.placeholder.com/100',
        startTime: DateTime.now().add(const Duration(days: 2)),
        league: 'Ligue 1',
        leagueBadge: 'https://via.placeholder.com/48',
        homeScore: null,
        awayScore: null,
        isLive: false,
        isCompleted: false,
        matchStatus: 'À venir',
        venue: 'Parc des Princes',
      );
      _isLoading = false;
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Détail du Match'),
        centerTitle: true,
        elevation: 0,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Match Score Card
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
                      children: [
                        // League Info
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            if (_match.leagueBadge.isNotEmpty)
                              SizedBox(
                                width: 32,
                                height: 32,
                                child: Image.network(
                                  _match.leagueBadge,
                                  errorBuilder: (_, __, ___) =>
                                      Container(
                                        width: 32,
                                        height: 32,
                                        decoration: BoxDecoration(
                                          color: GoalTheme.white
                                              .withOpacity(0.2),
                                          borderRadius:
                                              BorderRadius.circular(Radii.sm),
                                        ),
                                      ),
                                ),
                              ),
                            const SizedBox(width: Spacing.md),
                            Column(
                              children: [
                                Text(
                                  _match.league,
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium
                                      ?.copyWith(
                                        color: GoalTheme.white,
                                        fontWeight: FontWeight.w600,
                                      ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: Spacing.lg),

                        // Teams
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Expanded(
                              child: Column(
                                children: [
                                  SizedBox(
                                    width: 60,
                                    height: 60,
                                    child: Image.network(
                                      _match.homeTeamLogo,
                                      errorBuilder: (_, __, ___) =>
                                          Container(
                                            width: 60,
                                            height: 60,
                                            decoration: BoxDecoration(
                                              color: GoalTheme.white
                                                  .withOpacity(0.1),
                                              borderRadius:
                                                  BorderRadius.circular(
                                                    Radii.md,
                                                  ),
                                            ),
                                          ),
                                    ),
                                  ),
                                  const SizedBox(height: Spacing.md),
                                  Text(
                                    _match.homeTeam,
                                    textAlign: TextAlign.center,
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleMedium
                                        ?.copyWith(
                                          color: GoalTheme.white,
                                          fontWeight: FontWeight.bold,
                                        ),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ],
                              ),
                            ),
                            Column(
                              children: [
                                Text(
                                  _match.isCompleted || _match.isLive
                                      ? '${_match.homeScore} - ${_match.awayScore}'
                                      : 'VS',
                                  style: Theme.of(context)
                                      .textTheme
                                      .displayMedium
                                      ?.copyWith(
                                        color: GoalTheme.white,
                                        fontWeight: FontWeight.bold,
                                      ),
                                ),
                                const SizedBox(height: Spacing.md),
                                Text(
                                  _match.matchStatus,
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium
                                      ?.copyWith(
                                        color: GoalTheme.white
                                            .withOpacity(0.7),
                                      ),
                                ),
                              ],
                            ),
                            Expanded(
                              child: Column(
                                children: [
                                  SizedBox(
                                    width: 60,
                                    height: 60,
                                    child: Image.network(
                                      _match.awayTeamLogo,
                                      errorBuilder: (_, __, ___) =>
                                          Container(
                                            width: 60,
                                            height: 60,
                                            decoration: BoxDecoration(
                                              color: GoalTheme.white
                                                  .withOpacity(0.1),
                                              borderRadius:
                                                  BorderRadius.circular(
                                                    Radii.md,
                                                  ),
                                            ),
                                          ),
                                    ),
                                  ),
                                  const SizedBox(height: Spacing.md),
                                  Text(
                                    _match.awayTeam,
                                    textAlign: TextAlign.center,
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleMedium
                                        ?.copyWith(
                                          color: GoalTheme.white,
                                          fontWeight: FontWeight.bold,
                                        ),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: Spacing.lg),

                  // Match Info
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: Spacing.md),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Informations',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: Spacing.md),
                        _InfoRow(
                          icon: Icons.access_time,
                          label: 'Date et heure',
                          value: _match.startTime.toString(),
                        ),
                        _InfoRow(
                          icon: Icons.location_on_outlined,
                          label: 'Lieu',
                          value: _match.venue,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: Spacing.lg),

                  // Tabs
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: Spacing.md),
                    child: TabBar(
                      controller: _tabController,
                      tabs: const [
                        Tab(text: 'Statistiques'),
                        Tab(text: 'Prédictions'),
                        Tab(text: 'Historique'),
                      ],
                    ),
                  ),

                  SizedBox(
                    height: 300,
                    child: TabBarView(
                      controller: _tabController,
                      children: [
                        // Statistics Tab
                        ListView(
                          padding: const EdgeInsets.all(Spacing.md),
                          children: const [
                            Card(
                              child: Padding(
                                padding: EdgeInsets.all(Spacing.md),
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                        'Possession: 55% - 45%'),
                                    SizedBox(height: Spacing.sm),
                                    Text(
                                        'Tirs cadrés: 8 - 5'),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),

                        // Predictions Tab
                        ListView(
                          padding: const EdgeInsets.all(Spacing.md),
                          children: [
                            Card(
                              child: Padding(
                                padding: const EdgeInsets.all(Spacing.md),
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Victoire PSG',
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleMedium,
                                    ),
                                    const SizedBox(height: Spacing.sm),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        const Text('65% des prédicteurs'),
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: Spacing.md,
                                            vertical: Spacing.sm,
                                          ),
                                          decoration: BoxDecoration(
                                            color: GoalTheme.accentGreen
                                                .withOpacity(0.2),
                                            borderRadius:
                                                BorderRadius.circular(
                                                  Radii.sm,
                                                ),
                                          ),
                                          child: Text(
                                            '65%',
                                            style: Theme.of(context)
                                                .textTheme
                                                .titleSmall
                                                ?.copyWith(
                                                  color:
                                                      GoalTheme.accentGreen,
                                                ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),

                        // History Tab
                        ListView(
                          padding: const EdgeInsets.all(Spacing.md),
                          children: const [
                            Card(
                              child: Padding(
                                padding: EdgeInsets.all(Spacing.md),
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                        'Match précédent: PSG 3 - 1 Marseille'),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: Spacing.lg),

                  // Prediction Section
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: Spacing.md),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Votre prédiction',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: Spacing.md),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            _PredictionButton(
                              label: 'Victoire PSG',
                              selected:
                                  _userPrediction == '1',
                              onPressed: () {
                                setState(() {
                                  _userPrediction = '1';
                                });
                              },
                            ),
                            _PredictionButton(
                              label: 'Match nul',
                              selected:
                                  _userPrediction == 'X',
                              onPressed: () {
                                setState(() {
                                  _userPrediction = 'X';
                                });
                              },
                            ),
                            _PredictionButton(
                              label: 'Victoire Marseille',
                              selected:
                                  _userPrediction == '2',
                              onPressed: () {
                                setState(() {
                                  _userPrediction = '2';
                                });
                              },
                            ),
                          ],
                        ),
                        const SizedBox(height: Spacing.lg),
                        GoalButton(
                          label: 'Confirmer la prédiction',
                          onPressed: _userPrediction != null
                              ? () {
                                  ScaffoldMessenger.of(context)
                                      .showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        'Prédiction sauvegardée: $_userPrediction',
                                      ),
                                    ),
                                  );
                                }
                              : null,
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

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: Spacing.md),
      child: Row(
        children: [
          Icon(icon, color: GoalTheme.primaryColor),
          const SizedBox(width: Spacing.md),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: Theme.of(context).textTheme.bodySmall,
              ),
              Text(
                value,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _PredictionButton extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onPressed;

  const _PredictionButton({
    required this.label,
    required this.selected,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onPressed,
        child: Container(
          padding: const EdgeInsets.all(Spacing.md),
          decoration: BoxDecoration(
            color: selected ? GoalTheme.primaryColor : GoalTheme.lightGrey,
            borderRadius: BorderRadius.circular(Radii.md),
            border: Border.all(
              color: selected ? GoalTheme.primaryColor : GoalTheme.lightGrey,
              width: 2,
            ),
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: selected ? GoalTheme.white : GoalTheme.textDark,
                  fontWeight: FontWeight.w600,
                ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ),
    );
  }
}
