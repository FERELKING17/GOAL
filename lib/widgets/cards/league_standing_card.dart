import 'package:flutter/material.dart';
import 'package:goal/models/models.dart';
import 'package:goal/theme/goal_theme.dart';

/// Carte affichant les informations d'une équipe dans le classement
class LeagueStandingCard extends StatelessWidget {
  final Team team;
  final VoidCallback? onTap;

  const LeagueStandingCard({
    Key? key,
    required this.team,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: Spacing.md,
          vertical: Spacing.sm,
        ),
        decoration: BoxDecoration(
          color: GoalTheme.cardBackground,
          borderRadius: BorderRadius.circular(Radii.md),
          border: Border(
            bottom: BorderSide(
              color: GoalTheme.lightGrey,
              width: 1,
            ),
          ),
        ),
        child: Row(
          children: [
            // Position
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: team.position <= 3
                    ? GoalTheme.accentGreen.withOpacity(0.1)
                    : GoalTheme.lightGrey,
                borderRadius: BorderRadius.circular(Radii.xs),
              ),
              child: Center(
                child: Text(
                  '${team.position}',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: team.position <= 3
                            ? GoalTheme.accentGreen
                            : GoalTheme.textDark,
                      ),
                ),
              ),
            ),
            const SizedBox(width: Spacing.md),

            // Team Logo
            SizedBox(
              width: 32,
              height: 32,
              child: Image.network(
                team.logo,
                errorBuilder: (_, __, ___) => Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: GoalTheme.lightGrey,
                    borderRadius: BorderRadius.circular(Radii.sm),
                  ),
                ),
              ),
            ),
            const SizedBox(width: Spacing.md),

            // Team Name
            Expanded(
              flex: 2,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    team.name,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    '${team.gamesPlayed} matches',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),

            // Stats
            Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _StatColumn(
                    label: 'W',
                    value: '${team.wins}',
                    color: GoalTheme.accentGreen,
                  ),
                  _StatColumn(
                    label: 'D',
                    value: '${team.draws}',
                    color: GoalTheme.mediumGrey,
                  ),
                  _StatColumn(
                    label: 'L',
                    value: '${team.losses}',
                    color: GoalTheme.accentRed,
                  ),
                ],
              ),
            ),

            // Points
            SizedBox(
              width: 50,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    '${team.points}',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: GoalTheme.primaryColor,
                        ),
                  ),
                  Text(
                    'Pts',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatColumn extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _StatColumn({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: Theme.of(context).textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: color,
              ),
        ),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }
}
