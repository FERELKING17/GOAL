import 'package:flutter/material.dart';
import 'package:goal/models/models.dart';
import 'package:goal/theme/goal_theme.dart';
import 'package:goal/widgets/buttons/goal_buttons.dart';

/// Écran de profil utilisateur
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late User _user;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadUserProfile();
  }

  Future<void> _loadUserProfile() async {
    await Future.delayed(const Duration(seconds: 1));
    setState(() {
      _user = User(
        id: '1',
        email: 'user@example.com',
        displayName: 'Jean Dupont',
        photoUrl: 'https://via.placeholder.com/100',
        predictions: 45,
        correctPredictions: 28,
        joinedAt: DateTime.now().subtract(const Duration(days: 180)),
      );
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profil'),
        centerTitle: true,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Paramètres')),
              );
            },
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Profile Header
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
                        // Profile Picture
                        Container(
                          width: 100,
                          height: 100,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: GoalTheme.white,
                              width: 3,
                            ),
                            image: DecorationImage(
                              image: NetworkImage(_user.photoUrl ?? ''),
                              onError: (_, __) {
                                // Fallback avatar
                              },
                            ),
                            color: GoalTheme.lightGrey,
                          ),
                          child: _user.photoUrl == null
                              ? const Icon(
                                  Icons.person,
                                  size: 50,
                                  color: GoalTheme.textMedium,
                                )
                              : null,
                        ),
                        const SizedBox(height: Spacing.lg),

                        // User Info
                        Text(
                          _user.displayName ?? 'Utilisateur',
                          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                                color: GoalTheme.white,
                                fontWeight: FontWeight.bold,
                              ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: Spacing.sm),
                        Text(
                          _user.email,
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                color: GoalTheme.white.withOpacity(0.7),
                              ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: Spacing.lg),

                  // Stats Section
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: Spacing.lg),
                    child: Row(
                      children: [
                        Expanded(
                          child: _StatCard(
                            title: 'Prédictions',
                            value: _user.predictions.toString(),
                            icon: Icons.trending_up,
                          ),
                        ),
                        const SizedBox(width: Spacing.lg),
                        Expanded(
                          child: _StatCard(
                            title: 'Correctes',
                            value: _user.correctPredictions.toString(),
                            icon: Icons.check_circle,
                          ),
                        ),
                        const SizedBox(width: Spacing.lg),
                        Expanded(
                          child: _StatCard(
                            title: 'Précision',
                            value:
                                '${(_user.accuracy * 100).toStringAsFixed(0)}%',
                            icon: Icons.star,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: Spacing.lg),

                  // Accuracy Chart
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: Spacing.lg),
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.all(Spacing.lg),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Votre performance',
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            const SizedBox(height: Spacing.lg),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(Radii.md),
                              child: LinearProgressIndicator(
                                value: _user.accuracy,
                                minHeight: 24,
                                backgroundColor: GoalTheme.lightGrey,
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  _user.accuracy > 0.6
                                      ? GoalTheme.accentGreen
                                      : _user.accuracy > 0.4
                                          ? GoalTheme.warning
                                          : GoalTheme.error,
                                ),
                              ),
                            ),
                            const SizedBox(height: Spacing.md),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Correctes: ${_user.correctPredictions}',
                                  style: Theme.of(context).textTheme.bodySmall,
                                ),
                                Text(
                                  'Incorrectes: ${_user.predictions - _user.correctPredictions}',
                                  style: Theme.of(context).textTheme.bodySmall,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: Spacing.lg),

                  // Actions
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: Spacing.lg),
                    child: Column(
                      children: [
                        GoalButton(
                          label: 'Modifier le profil',
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                  content: Text('Modifier le profil')),
                            );
                          },
                        ),
                        const SizedBox(height: Spacing.md),
                        GoalSecondaryButton(
                          label: 'Se déconnecter',
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                  content: Text('Déconnecté')),
                            );
                          },
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: Spacing.lg),

                  // Footer
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: Spacing.lg),
                    child: Column(
                      children: [
                        Text(
                          'Membre depuis ${_formatDate(_user.joinedAt)}',
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                color: GoalTheme.textLight,
                              ),
                        ),
                        const SizedBox(height: Spacing.lg),
                      ],
                    ),
                  ),
                ],
              ),
            ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;

  const _StatCard({
    required this.title,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(Spacing.md),
        child: Column(
          children: [
            Icon(
              icon,
              color: GoalTheme.primaryColor,
              size: 28,
            ),
            const SizedBox(height: Spacing.md),
            Text(
              value,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: GoalTheme.primaryColor,
                  ),
            ),
            const SizedBox(height: Spacing.sm),
            Text(
              title,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: GoalTheme.textMedium,
                  ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
