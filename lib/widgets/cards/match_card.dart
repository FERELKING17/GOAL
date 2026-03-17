import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:goal/models/models.dart';
import 'package:goal/theme/goal_theme.dart';

/// Carte affichant les informations d'un match
class MatchCard extends StatelessWidget {
  final Match match;
  final VoidCallback? onTap;
  final bool showPrediction;
  final String? userPrediction;

  const MatchCard({
    Key? key,
    required this.match,
    this.onTap,
    this.showPrediction = true,
    this.userPrediction,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        margin: const EdgeInsets.symmetric(horizontal: Spacing.md, vertical: Spacing.sm),
        child: Padding(
          padding: const EdgeInsets.all(Spacing.md),
          child: Column(
            children: [
              // League Header
              Row(
                children: [
                  if (match.leagueBadge.isNotEmpty)
                    SizedBox(
                      width: 24,
                      height: 24,
                      child: Image.network(
                        match.leagueBadge,
                        errorBuilder: (_, __, ___) =>
                            Container(
                              width: 24,
                              height: 24,
                              decoration: BoxDecoration(
                                color: GoalTheme.lightGrey,
                                borderRadius: BorderRadius.circular(Radii.xs),
                              ),
                            ),
                      ),
                    ),
                  const SizedBox(width: Spacing.sm),
                  Expanded(
                    child: Text(
                      match.league,
                      style: Theme.of(context).textTheme.bodySmall,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  if (match.isLive)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: Spacing.sm,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: GoalTheme.error,
                        borderRadius: BorderRadius.circular(Radii.sm),
                      ),
                      child: Text(
                        'LIVE',
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                              color: GoalTheme.white,
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: Spacing.md),

              // Match Time
              Text(
                DateFormat('dd MMM, HH:mm').format(match.startTime),
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: GoalTheme.textMedium,
                    ),
              ),
              const SizedBox(height: Spacing.md),

              // Teams Row
              Row(
                children: [
                  // Home Team
                  Expanded(
                    child: Column(
                      children: [
                        SizedBox(
                          width: 40,
                          height: 40,
                          child: Image.network(
                            match.homeTeamLogo,
                            errorBuilder: (_, __, ___) => Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                color: GoalTheme.lightGrey,
                                borderRadius: BorderRadius.circular(Radii.md),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: Spacing.sm),
                        Text(
                          match.homeTeam,
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.titleMedium,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),

                  // Score or VS
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: Spacing.md),
                    child: Column(
                      children: [
                        Text(
                          match.isCompleted || match.isLive
                              ? '${match.homeScore} - ${match.awayScore}'
                              : 'VS',
                          style: Theme.of(context)
                              .textTheme
                              .headlineSmall
                              ?.copyWith(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                        const SizedBox(height: Spacing.sm),
                        Text(
                          match.matchStatus,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),

                  // Away Team
                  Expanded(
                    child: Column(
                      children: [
                        SizedBox(
                          width: 40,
                          height: 40,
                          child: Image.network(
                            match.awayTeamLogo,
                            errorBuilder: (_, __, ___) => Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                color: GoalTheme.lightGrey,
                                borderRadius: BorderRadius.circular(Radii.md),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: Spacing.sm),
                        Text(
                          match.awayTeam,
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.titleMedium,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: Spacing.md),

              // Prediction Section
              if (showPrediction && userPrediction != null)
                Container(
                  padding: const EdgeInsets.all(Spacing.sm),
                  decoration: BoxDecoration(
                    color: GoalTheme.primaryLight.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(Radii.sm),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.trending_up,
                        size: 16,
                        color: GoalTheme.primaryColor,
                      ),
                      const SizedBox(width: Spacing.sm),
                      Text(
                        'Votre prédiction: $userPrediction',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: GoalTheme.primaryColor,
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
